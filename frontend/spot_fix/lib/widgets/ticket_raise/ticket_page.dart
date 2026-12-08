import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart' as picker;
import 'package:geolocator/geolocator.dart';

import '../../widgets/speech_to_text/speech_to_text.dart';
import '../../widgets/image_picker/image_picker.dart';

class TicketPage extends StatefulWidget {
  const TicketPage({
    super.key,
    this.baseUrl,
    this.token,
  });

  final String? baseUrl;
  final String? token;

  @override
  State<TicketPage> createState() => _TicketPageState();
}

class _TicketAttachment {
  final String fileName;
  final Uint8List bytes;

  const _TicketAttachment({
    required this.fileName,
    required this.bytes,
  });

  int get fileSize => bytes.length;
}

class _TicketPageState extends State<TicketPage> {
  late final Dio _dio;

  final TextEditingController _descriptionController =
      TextEditingController();

  final TextEditingController _locationController =
      TextEditingController();

  final List<_TicketAttachment> _attachments = [];

  final List<_TicketAttachment> _imageAttachments = [];

  static const int _maxAttachments = 5;

  bool _isLoading = false;
  bool _isGettingLocation = false;
  bool _isSearchingLocation = false;
  bool _hasSearchedLocation = false;

  List<Map<String, dynamic>> _locationSearchResults = [];

  double? _latitude;
  double? _longitude;

  int? _locationId;

  List<_TicketAttachment> get _allAttachments => [
        ..._attachments,
        ..._imageAttachments,
      ];

  @override
  void initState() {
    super.initState();

    _dio = Dio(
      BaseOptions(
        baseUrl: widget.baseUrl ?? 'http://localhost:8081',
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          if (widget.token != null)
            'Authorization': 'Bearer ${widget.token}',
        },
      ),
    );
  }

  // =========================================================
  // SPEECH TO TEXT CALLBACK
  // =========================================================

  // Your custom SpeechToTextCard sends recognized or typed
  // text through this callback.

  void _onSpeechRecognized(String recognizedText) {
    _descriptionController.value = TextEditingValue(
      text: recognizedText,
      selection: TextSelection.collapsed(
        offset: recognizedText.length,
      ),
    );
  }

  // =========================================================
  // IMAGE PICKER CALLBACK
  // =========================================================

  Future<void> _onImagesSelected(
    List<picker.XFile> images,
  ) async {
    try {
      final remaining =
          _maxAttachments - _attachments.length;

      final selectedImages = <_TicketAttachment>[];

      final allowedImages = images.take(remaining).toList();

      for (final image in allowedImages) {
        final bytes = await image.readAsBytes();

        if (bytes.isEmpty) continue;

        selectedImages.add(
          _TicketAttachment(
            fileName: image.name,
            bytes: bytes,
          ),
        );
      }

      if (!mounted) return;

      setState(() {
        _imageAttachments
          ..clear()
          ..addAll(selectedImages);
      });

      if (images.length > remaining) {
        _showMessage(
          'Maximum $_maxAttachments attachments allowed. '
          'Only $remaining image(s) can be added.',
        );
      }
    } catch (error) {
      debugPrint('Image processing error: $error');

      _showMessage(
        'Unable to process selected images.',
      );
    }
  }

  // =========================================================
  // DOCUMENT PICKER
  // =========================================================

  Future<void> _selectAttachments() async {
    try {
      final remaining =
          _maxAttachments - _allAttachments.length;

      if (remaining <= 0) {
        _showMessage('Maximum 5 attachments allowed.');
        return;
      }

      final List<PlatformFile> result =
          await FilePicker.pickFiles(
        type: FileType.any,
      );

      if (result.isEmpty) return;

      final selectedFiles = <_TicketAttachment>[];

      for (final file in result) {
        final bytes = await file.readAsBytes();

        if (bytes.isEmpty) continue;

        selectedFiles.add(
          _TicketAttachment(
            fileName: file.name,
            bytes: bytes,
          ),
        );
      }

      if (selectedFiles.isEmpty) {
        _showMessage('Unable to read selected files.');
        return;
      }

      if (_allAttachments.length + selectedFiles.length >
          _maxAttachments) {
        _showMessage(
          'You can select only $remaining more attachment(s).',
        );
        return;
      }

      if (!mounted) return;

      setState(() {
        _attachments.addAll(selectedFiles);
      });

      _showMessage(
        '${selectedFiles.length} document(s) selected.',
      );
    } catch (error) {
      debugPrint('File selection error: $error');

      _showMessage('Unable to select attachments.');
    }
  }

  // =========================================================
  // REMOVE DOCUMENT
  // =========================================================

  void _removeAttachment(int index) {
    setState(() {
      _attachments.removeAt(index);
    });
  }

  // =========================================================
  // IMAGE FILE CHECK
  // =========================================================

  bool _isImageFile(String fileName) {
    final extension =
        fileName.split('.').last.toLowerCase();

    return [
      'jpg',
      'jpeg',
      'png',
      'gif',
      'webp',
      'bmp',
    ].contains(extension);
  }

  // =========================================================
  // LOCATION SEARCH
  // =========================================================

  Future<void> _searchLocation() async {
    final query = _locationController.text.trim();

    if (query.isEmpty) {
      _showMessage(
        'Please enter a place or address to search.',
      );
      return;
    }

    setState(() {
      _isSearchingLocation = true;
      _hasSearchedLocation = false;
      _locationSearchResults = [];
    });

    try {
      final searchDio = Dio(
        BaseOptions(
          baseUrl: 'https://nominatim.openstreetmap.org',
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
          headers: const {
            'Accept': 'application/json',
          },
        ),
      );

      final response = await searchDio.get(
        '/search',
        queryParameters: {
          'format': 'jsonv2',
          'q': '$query, Palakkad, Kerala, India',
          'countrycodes': 'in',
          'limit': 8,
          'addressdetails': 1,
          'accept-language': 'en',
        },
      );

      final results = (response.data as List)
          .whereType<Map>()
          .map(
            (item) => Map<String, dynamic>.from(item),
          )
          .toList();

      if (!mounted) return;

      setState(() {
        _locationSearchResults = results;
        _hasSearchedLocation = true;
      });

      if (results.isEmpty) {
        _showMessage(
          'No matching locations found. Try another search.',
        );
      }
    } catch (error) {
      debugPrint('Location search error: $error');

      if (mounted) {
        _showMessage(
          'Location search failed. Check your internet connection.',
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSearchingLocation = false;
        });
      }
    }
  }

  // =========================================================
  // SELECT SEARCHED LOCATION
  // =========================================================

  void _selectSearchedLocation(
    Map<String, dynamic> place,
  ) {
    final latitude = double.tryParse(
      place['lat']?.toString() ?? '',
    );

    final longitude = double.tryParse(
      place['lon']?.toString() ?? '',
    );

    final address =
        place['display_name']?.toString() ?? '';

    if (latitude == null ||
        longitude == null ||
        address.isEmpty) {
      _showMessage(
        'Unable to use this location.',
      );
      return;
    }

    setState(() {
      _locationController.text = address;

      _latitude = latitude;
      _longitude = longitude;

      _locationId = null;

      _locationSearchResults = [];
      _hasSearchedLocation = false;
    });

    FocusScope.of(context).unfocus();

    _showMessage('Location selected.');
  }

  // =========================================================
  // CURRENT LOCATION
  // =========================================================

  Future<void> _getCurrentLocation() async {
    try {
      setState(() {
        _isGettingLocation = true;
      });

      final serviceEnabled =
          await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        _showMessage(
          'Please enable location services.',
        );
        return;
      }

      LocationPermission permission =
          await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission =
            await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _showMessage('Location permission denied.');
        return;
      }

      final position =
          await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      if (!mounted) return;

      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;

        _locationController.text =
            '${position.latitude}, ${position.longitude}';

        _locationId = null;
      });

      _showMessage('Current location received.');
    } catch (error) {
      debugPrint('Location error: $error');

      _showMessage(
        'Unable to get current location.',
      );
    } finally {
      if (mounted) {
        setState(() {
          _isGettingLocation = false;
        });
      }
    }
  }

  // =========================================================
  // SAVE LOCATION
  // =========================================================

  Future<int?> _saveLocation() async {
    try {
      if (_locationId != null) {
        return _locationId;
      }

      final address =
          _locationController.text.trim();

      if (address.isEmpty) {
        _showMessage('Please enter a location.');
        return null;
      }

      final response = await _dio.post(
        '/api/locations',
        data: {
          'addressText': address,
          'latitude': _latitude,
          'longitude': _longitude,
          'ward': {
            'id': 1,
          },
        },
      );

      final id = _extractId(response.data);

      if (id == null) {
        debugPrint(
          'Location response: ${response.data}',
        );

        _showMessage(
          'Location was saved, but its ID was not returned.',
        );

        return null;
      }

      _locationId = id;

      return id;
    } catch (error) {
      debugPrint('Save location error: $error');

      _showMessage('Unable to save location.');

      return null;
    }
  }

  // =========================================================
  // EXTRACT ID
  // =========================================================

  int? _extractId(dynamic data) {
    if (data is Map) {
      final value = data['id'] ??
          data['ticketId'] ??
          data['locationId'];

      if (value != null) {
        return int.tryParse(value.toString());
      }

      if (data['data'] is Map) {
        return _extractId(data['data']);
      }
    }

    return null;
  }

  // =========================================================
  // VALIDATE TICKET
  // =========================================================

  bool _validateTicketContent() {
    final description =
        _descriptionController.text.trim();

    if (description.isEmpty) {
      _showMessage(
        'Please enter a ticket description.',
      );
      return false;
    }

    if (description.length < 10) {
      _showMessage(
        'Description must contain at least 10 characters.',
      );
      return false;
    }

    if (description.length > 2000) {
      _showMessage(
        'Description cannot exceed 2000 characters.',
      );
      return false;
    }

    return true;
  }

  // =========================================================
  // CREATE TICKET
  // =========================================================

  Future<int?> _createTicket(int locationId) async {
    try {
      final description =
          _descriptionController.text.trim();

      final response = await _dio.post(
        '/api/tickets',
        data: {
          'title': description.length > 50
              ? description.substring(0, 50)
              : description,
          'description': description,
          'location': {
            'id': locationId,
          },
          'status': 'OPEN',
          'priority': 'MEDIUM',
          'visibility': 'PUBLIC',
          'category': 'OTHER',
          'createdDate':
              DateTime.now().toUtc().toIso8601String(),
          'deleted': false,
          'reportedBy': {
            'id': 1,
          },
          'ward': {
            'id': 1,
          },
        },
      );

      final id = _extractId(response.data);

      if (id == null) {
        debugPrint(
          'Ticket response: ${response.data}',
        );

        _showMessage(
          'Ticket created, but ticket ID was not returned.',
        );
      }

      return id;
    } catch (error) {
      debugPrint('Create ticket error: $error');

      _showMessage('Unable to create ticket.');

      return null;
    }
  }

  // =========================================================
  // MIME TYPE
  // =========================================================

  String _getMimeType(String fileName) {
    final extension =
        fileName.split('.').last.toLowerCase();

    switch (extension) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';

      case 'png':
        return 'image/png';

      case 'gif':
        return 'image/gif';

      case 'webp':
        return 'image/webp';

      case 'bmp':
        return 'image/bmp';

      case 'pdf':
        return 'application/pdf';

      case 'txt':
        return 'text/plain';

      case 'doc':
        return 'application/msword';

      case 'docx':
        return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';

      default:
        return 'application/octet-stream';
    }
  }

  // =========================================================
  // UPLOAD ATTACHMENTS
  // =========================================================

  Future<bool> _uploadAttachments(int ticketId) async {
    bool allUploaded = true;

    for (final attachment in _allAttachments) {
      try {
        final mimeType =
            _getMimeType(attachment.fileName);

        final isImage =
            _isImageFile(attachment.fileName);

        final base64File =
            base64Encode(attachment.bytes);

        await _dio.post(
          '/api/attachments',
          data: {
            'attachmentType':
                isImage ? 'IMAGE' : 'DOCUMENT',
            'fileName': attachment.fileName,
            'file': base64File,
            'filePath': attachment.fileName,
            'fileType': mimeType,
            'fileSize': attachment.fileSize,
            'ticket': {
              'id': ticketId,
            },
            'uploadedBy': {
              'id': 1,
            },
            'uploadedDate':
                DateTime.now().toUtc().toIso8601String(),
          },
        );

        debugPrint(
          'Uploaded attachment: ${attachment.fileName}',
        );
      } catch (error) {
        allUploaded = false;

        debugPrint(
          'Attachment upload failed: '
          '${attachment.fileName} - $error',
        );
      }
    }

    return allUploaded;
  }

  // =========================================================
  // CREATE TICKET + ATTACHMENTS
  // =========================================================

  Future<void> _ticketAndAttachmentsCreation() async {
    if (_isLoading) return;

    if (!_validateTicketContent()) return;

    if (_locationController.text.trim().isEmpty) {
      _showMessage(
        'Please select or enter a location.',
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Step 1: Save location.

      final locationId = await _saveLocation();

      if (locationId == null) return;

      // Step 2: Create ticket.

      final ticketId =
          await _createTicket(locationId);

      if (ticketId == null) return;

      // Step 3: Upload attachments.

      bool attachmentsUploaded = true;

      if (_allAttachments.isNotEmpty) {
        attachmentsUploaded =
            await _uploadAttachments(ticketId);
      }

      if (!mounted) return;

      if (attachmentsUploaded) {
        _showMessage(
          'Ticket created successfully!',
        );
      } else {
        _showMessage(
          'Ticket created, but some attachments failed to upload.',
        );
      }

      // Step 4: Clear form.

      setState(() {
        _descriptionController.clear();
        _locationController.clear();

        _attachments.clear();
        _imageAttachments.clear();

        _latitude = null;
        _longitude = null;
        _locationId = null;

        _locationSearchResults = [];
        _hasSearchedLocation = false;
      });
    } catch (error) {
      debugPrint(
        'Ticket creation error: $error',
      );

      _showMessage(
        'Something went wrong while creating the ticket.',
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // =========================================================
  // MESSAGE
  // =========================================================

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  // =========================================================
  // DOCUMENT PREVIEW
  // =========================================================

  Widget _buildAttachmentPreview() {
    if (_attachments.isEmpty) {
      return const SizedBox.shrink();
    }

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: List.generate(
        _attachments.length,
        (index) {
          final attachment = _attachments[index];

          return Stack(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                ),
                child: ClipRRect(
                  borderRadius:
                      BorderRadius.circular(10),
                  child: Container(
                    color: Colors.grey.shade100,
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.insert_drive_file,
                          size: 35,
                          color: Colors.blueGrey,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          attachment.fileName,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Positioned(
                right: 0,
                top: 0,
                child: GestureDetector(
                  onTap: () =>
                      _removeAttachment(index),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(4),
                    child: const Icon(
                      Icons.close,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Raise a Ticket'),
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              // =============================================
              // DESCRIPTION - CUSTOM SPEECH WIDGET ONLY
              // =============================================

              const Text(
                'Describe your issue',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              SpeechToTextCard(
                onSendSpeech: _onSpeechRecognized,
              ),

              const SizedBox(height: 25),

              // =============================================
              // LOCATION
              // =============================================

              const Text(
                'Select Location',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: _locationController,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _searchLocation(),

                decoration: InputDecoration(
                  hintText:
                      'Search place, area or address',
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(12),
                  ),
                  prefixIcon:
                      const Icon(Icons.location_on),
                ),

                onChanged: (_) {
                  setState(() {
                    _locationId = null;
                    _latitude = null;
                    _longitude = null;

                    _locationSearchResults = [];
                    _hasSearchedLocation = false;
                  });
                },
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _isSearchingLocation
                      ? null
                      : _searchLocation,

                  icon: _isSearchingLocation
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child:
                              CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.search),

                  label: Text(
                    _isSearchingLocation
                        ? 'Searching...'
                        : 'Search Location',
                  ),
                ),
              ),

              if (_locationSearchResults.isNotEmpty)
                Container(
                  margin:
                      const EdgeInsets.only(top: 8),
                  constraints: const BoxConstraints(
                    maxHeight: 240,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade300,
                    ),
                    borderRadius:
                        BorderRadius.circular(10),
                  ),

                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount:
                        _locationSearchResults.length,

                    separatorBuilder: (_, __) =>
                        const Divider(height: 1),

                    itemBuilder: (context, index) {
                      final place =
                          _locationSearchResults[index];

                      return ListTile(
                        dense: true,
                        leading: const Icon(
                          Icons.place_outlined,
                        ),
                        title: Text(
                          place['display_name']
                                  ?.toString() ??
                              'Unknown place',
                          maxLines: 3,
                          overflow:
                              TextOverflow.ellipsis,
                        ),
                        onTap: () =>
                            _selectSearchedLocation(
                          place,
                        ),
                      );
                    },
                  ),
                ),

              if (_hasSearchedLocation &&
                  _locationSearchResults.isEmpty)
                Padding(
                  padding:
                      const EdgeInsets.only(top: 8),
                  child: Text(
                    'No results. Try a nearby area or a more specific place name.',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                    ),
                  ),
                ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _isGettingLocation
                      ? null
                      : _getCurrentLocation,

                  icon: _isGettingLocation
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child:
                              CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.my_location),

                  label: const Text(
                    'Use Current Location',
                  ),
                ),
              ),

              if (_latitude != null &&
                  _longitude != null)
                Padding(
                  padding:
                      const EdgeInsets.only(top: 8),
                  child: Text(
                    'Latitude: $_latitude\nLongitude: $_longitude',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ),

              const SizedBox(height: 25),

              // =============================================
              // ATTACHMENTS
              // =============================================

              const Text(
                'Attachments',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                'You can add up to $_maxAttachments files. '
                'Selected: ${_allAttachments.length}/$_maxAttachments',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 12),

              // CUSTOM IMAGE PICKER WIDGET

              ImagePickerCard(
                onImagesSelected: _onImagesSelected,
              ),

              const SizedBox(height: 15),

              // DOCUMENT PICKER

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed:
                      _allAttachments.length >=
                              _maxAttachments
                          ? null
                          : _selectAttachments,

                  icon: const Icon(Icons.attach_file),

                  label: const Text(
                    'Choose Documents',
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // DOCUMENT PREVIEW

              _buildAttachmentPreview(),

              const SizedBox(height: 30),

              // =============================================
              // SUBMIT TICKET
              // =============================================

              SizedBox(
                width: double.infinity,
                height: 52,

                child: ElevatedButton(
                  onPressed: _isLoading
                      ? null
                      : _ticketAndAttachmentsCreation,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                  ),

                  child: _isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child:
                              CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'Submit Ticket',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =========================================================
  // DISPOSE
  // =========================================================

  @override
  void dispose() {
    _descriptionController.dispose();
    _locationController.dispose();

    super.dispose();
  }
}