import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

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

  final ImagePicker _imagePicker = ImagePicker();

  final stt.SpeechToText _speech = stt.SpeechToText();

  final List<_TicketAttachment> _attachments = [];

  static const int _maxAttachments = 5;

  bool _isLoading = false;
  bool _isListening = false;
  bool _isGettingLocation = false;

  double? _latitude;
  double? _longitude;

  int? _locationId;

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

    _initializeSpeech();
  }

  // ---------------------------------------------------------
  // SPEECH TO TEXT
  // ---------------------------------------------------------

  Future<void> _initializeSpeech() async {
    try {
      await _speech.initialize(
        onStatus: (status) {
          debugPrint('Speech status: $status');

          if (status == 'done' || status == 'notListening') {
            if (mounted) {
              setState(() => _isListening = false);
            }
          }
        },
        onError: (error) {
          debugPrint('Speech error: $error');

          if (mounted) {
            setState(() => _isListening = false);
          }
        },
      );
    } catch (error) {
      debugPrint('Speech initialization error: $error');
    }
  }

  Future<void> _startListening() async {
    if (!_speech.isAvailable) {
      await _initializeSpeech();
    }

    if (!_speech.isAvailable) {
      _showMessage('Speech recognition is not available.');
      return;
    }

    setState(() => _isListening = true);

    await _speech.listen(
      onResult: (result) {
        if (!mounted) return;

        setState(() {
          _descriptionController.text = result.recognizedWords;
          _descriptionController.selection =
              TextSelection.fromPosition(
            TextPosition(
              offset: _descriptionController.text.length,
            ),
          );
        });
      },
    );
  }

  Future<void> _stopListening() async {
    await _speech.stop();

    if (mounted) {
      setState(() => _isListening = false);
    }
  }

  // ---------------------------------------------------------
  // FILE ATTACHMENT PICKER
  // Compatible with file_picker 13.4.1
  // ---------------------------------------------------------

  Future<void> _selectAttachments() async {
    try {
      final remaining = _maxAttachments - _attachments.length;

      if (remaining <= 0) {
        _showMessage('Maximum 5 attachments allowed.');
        return;
      }

      // IMPORTANT:
      // file_picker 13.4.1 uses FilePicker.pickFiles()
      // NOT FilePicker.platform.pickFiles()

     final List<PlatformFile> result = await FilePicker.pickFiles(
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

      if (_attachments.length + selectedFiles.length >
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
        '${selectedFiles.length} attachment(s) selected.',
      );
    } catch (error) {
      debugPrint('File selection error: $error');
      _showMessage('Unable to select attachments.');
    }
  }

  // ---------------------------------------------------------
  // CAMERA
  // ---------------------------------------------------------

  Future<void> _captureImage() async {
    try {
      if (_attachments.length >= _maxAttachments) {
        _showMessage('Maximum 5 attachments allowed.');
        return;
      }

      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );

      if (image == null) return;

      final Uint8List bytes = await image.readAsBytes();

      if (bytes.isEmpty) {
        _showMessage('Unable to read captured image.');
        return;
      }

      if (!mounted) return;

      setState(() {
        _attachments.add(
          _TicketAttachment(
            fileName: image.name,
            bytes: bytes,
          ),
        );
      });

      _showMessage('Image captured successfully.');
    } catch (error) {
      debugPrint('Camera error: $error');
      _showMessage('Unable to capture image.');
    }
  }

  // ---------------------------------------------------------
  // REMOVE ATTACHMENT
  // ---------------------------------------------------------

  void _removeAttachment(int index) {
    setState(() {
      _attachments.removeAt(index);
    });
  }

  // ---------------------------------------------------------
  // IMAGE FILE CHECK
  // ---------------------------------------------------------

  bool _isImageFile(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();

    return [
      'jpg',
      'jpeg',
      'png',
      'gif',
      'webp',
      'bmp',
    ].contains(extension);
  }

  // ---------------------------------------------------------
  // CURRENT LOCATION
  // ---------------------------------------------------------

  Future<void> _getCurrentLocation() async {
    try {
      setState(() => _isGettingLocation = true);

      bool serviceEnabled =
          await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        _showMessage('Please enable location services.');
        return;
      }

      LocationPermission permission =
          await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _showMessage('Location permission denied.');
        return;
      }

      final Position position =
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
      });

      _showMessage('Current location received.');
    } catch (error) {
      debugPrint('Location error: $error');
      _showMessage('Unable to get current location.');
    } finally {
      if (mounted) {
        setState(() => _isGettingLocation = false);
      }
    }
  }

  // ---------------------------------------------------------
  // SAVE LOCATION
  // ---------------------------------------------------------

  Future<int?> _saveLocation() async {
    try {
      if (_locationId != null) {
        return _locationId;
      }

      final address = _locationController.text.trim();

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

      final data = response.data;

      final int? id = _extractId(data);

      if (id == null) {
        debugPrint('Location response: $data');
        _showMessage('Location was saved, but its ID was not returned.');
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

  // ---------------------------------------------------------
  // EXTRACT ID FROM API RESPONSE
  // ---------------------------------------------------------

  int? _extractId(dynamic data) {
    if (data is Map) {
      final value = data['id'] ??
          data['ticketId'] ??
          data['locationId'];

      if (value != null) {
        return int.tryParse(value.toString());
      }

      // Handle nested response objects.
      if (data['data'] is Map) {
        return _extractId(data['data']);
      }
    }

    return null;
  }

  // ---------------------------------------------------------
  // VALIDATE TICKET
  // ---------------------------------------------------------

  bool _validateTicketContent() {
    final description = _descriptionController.text.trim();

    if (description.isEmpty) {
      _showMessage('Please enter a ticket description.');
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

  // ---------------------------------------------------------
  // CREATE TICKET
  // ---------------------------------------------------------

  Future<int?> _createTicket(int locationId) async {
    try {
      final description = _descriptionController.text.trim();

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
          'createdDate': DateTime.now().toUtc().toIso8601String(),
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
        debugPrint('Ticket response: ${response.data}');
        _showMessage('Ticket created, but ticket ID was not returned.');
      }

      return id;
    } catch (error) {
      debugPrint('Create ticket error: $error');
      _showMessage('Unable to create ticket.');
      return null;
    }
  }

  // ---------------------------------------------------------
  // MIME TYPE
  // ---------------------------------------------------------

  String _getMimeType(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();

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

  // ---------------------------------------------------------
  // UPLOAD ATTACHMENTS
  // ---------------------------------------------------------

  Future<bool> _uploadAttachments(int ticketId) async {
    bool allUploaded = true;

    for (final attachment in _attachments) {
      try {
        final mimeType = _getMimeType(attachment.fileName);

        final isImage = _isImageFile(attachment.fileName);

        final base64File = base64Encode(attachment.bytes);

        await _dio.post(
          '/api/attachments',
          data: {
            'attachmentType': isImage ? 'IMAGE' : 'DOCUMENT',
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
            'uploadedDate': DateTime.now().toUtc().toIso8601String(),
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

  // ---------------------------------------------------------
  // CREATE TICKET + ATTACHMENTS
  // ---------------------------------------------------------

  Future<void> _ticketAndAttachmentsCreation() async {
    if (_isLoading) return;

    if (!_validateTicketContent()) return;

    if (_locationController.text.trim().isEmpty) {
      _showMessage('Please select or enter a location.');
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Step 1: Save location.
      final locationId = await _saveLocation();

      if (locationId == null) return;

      // Step 2: Create ticket.
      final ticketId = await _createTicket(locationId);

      if (ticketId == null) return;

      // Step 3: Upload attachments if available.
      bool attachmentsUploaded = true;

      if (_attachments.isNotEmpty) {
        attachmentsUploaded =
            await _uploadAttachments(ticketId);
      }

      if (!mounted) return;

      if (attachmentsUploaded) {
        _showMessage('Ticket created successfully!');
      } else {
        _showMessage(
          'Ticket created, but some attachments failed to upload.',
        );
      }

      // Clear form after ticket creation.
      setState(() {
        _descriptionController.clear();
        _locationController.clear();

        _attachments.clear();

        _latitude = null;
        _longitude = null;
        _locationId = null;
      });
    } catch (error) {
      debugPrint('Ticket creation error: $error');
      _showMessage('Something went wrong while creating the ticket.');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  // ---------------------------------------------------------
  // MESSAGE
  // ---------------------------------------------------------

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

  // ---------------------------------------------------------
  // ATTACHMENT PREVIEW
  // ---------------------------------------------------------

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
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: _isImageFile(attachment.fileName)
                      ? Image.memory(
                          attachment.bytes,
                          fit: BoxFit.cover,
                          width: 100,
                          height: 100,
                        )
                      : Container(
                          color: Colors.grey.shade100,
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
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
                                style: const TextStyle(fontSize: 10),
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
                  onTap: () => _removeAttachment(index),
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

  // ---------------------------------------------------------
  // BUILD
  // ---------------------------------------------------------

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // DESCRIPTION
              const Text(
                'Describe your issue',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: _descriptionController,
                maxLines: 6,
                maxLength: 2000,
                decoration: InputDecoration(
                  hintText: 'Describe the issue in detail...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // SPEECH BUTTON
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _isListening
                      ? _stopListening
                      : _startListening,
                  icon: Icon(
                    _isListening ? Icons.stop : Icons.mic,
                  ),
                  label: Text(
                    _isListening
                        ? 'Stop recording'
                        : 'Speak your issue',
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // LOCATION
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
                decoration: InputDecoration(
                  hintText: 'Enter location or address',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.location_on),
                ),
                onChanged: (_) {
                  _locationId = null;
                },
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
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.my_location),
                  label: const Text('Use Current Location'),
                ),
              ),

              if (_latitude != null && _longitude != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    'Latitude: $_latitude\nLongitude: $_longitude',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ),

              const SizedBox(height: 25),

              // ATTACHMENTS
              const Text(
                'Attachments',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                'You can add up to $_maxAttachments files.',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _selectAttachments,
                      icon: const Icon(Icons.attach_file),
                      label: const Text('Choose Files'),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _captureImage,
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Camera'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              _buildAttachmentPreview(),

              const SizedBox(height: 30),

              // SUBMIT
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
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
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

  // ---------------------------------------------------------
  // DISPOSE
  // ---------------------------------------------------------

  @override
  void dispose() {
    _descriptionController.dispose();
    _locationController.dispose();
    _speech.stop();

    super.dispose();
  }
}