
import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart' as picker;

import '../../services/attachment_upload_service.dart';
import '../../widgets/image_picker/image_picker.dart';
import '../../widgets/speech_to_text/speech_to_text.dart';


import 'package:openapi/openapi.dart';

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
  late final AttachmentUploadService _attachmentUploadService;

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

  // FIX 1: Correct generic List declaration.
  List<Map<String, dynamic>> _locationSearchResults = [];

  double? _latitude;
  double? _longitude;
  int? _locationId;

  List<_TicketAttachment> get _allAttachments => [
        ..._attachments,
        ..._imageAttachments,
      ];

//openapi base url
@override
void initState() {
  super.initState();

  // Use the generated OpenAPI base URL.
  // Allow an optional base URL override from the parent widget.
  final resolvedBaseUrl = widget.baseUrl ?? Openapi.basePath;

  debugPrint('[TICKET INIT] Generated Base URL: $resolvedBaseUrl');

  _dio = Dio(
    BaseOptions(
      baseUrl: resolvedBaseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        if (widget.token != null && widget.token!.isNotEmpty)
          'Authorization': 'Bearer ${widget.token}',
      },
    ),
  );

  _attachmentUploadService = AttachmentUploadService(_dio);
}

  // --------------------------------------------------
  // SPEECH TO TEXT
  // --------------------------------------------------

  void _onSpeechRecognized(String recognizedText) {
    _descriptionController.value = TextEditingValue(
      text: recognizedText,
      selection: TextSelection.collapsed(
        offset: recognizedText.length,
      ),
    );
  }

  // --------------------------------------------------
  // IMAGE PICKER
  // --------------------------------------------------

  Future<void> _onImagesSelected(
    List<picker.XFile> images,
  ) async {
    try {
      final remaining =
          _maxAttachments - _attachments.length;

      final available =
          remaining - _imageAttachments.length;

      if (available <= 0) {
        _showMessage(
          'Maximum $_maxAttachments attachments allowed.',
        );
        return;
      }

      final selectedImages = <_TicketAttachment>[];

      final allowedImages = images.take(available).toList();

      for (final image in allowedImages) {
        final Uint8List bytes = await image.readAsBytes();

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

      if (images.length > available) {
        _showMessage(
          'Maximum $_maxAttachments attachments allowed.',
        );
      }
    } catch (error, stackTrace) {
      debugPrint('[IMAGE PROCESSING ERROR] $error');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage(
        'Unable to process selected images.',
      );
    }
  }

  // --------------------------------------------------
  // FILE PICKER
  // --------------------------------------------------

  Future<void> _selectAttachments() async {
    try {
      final remaining =
          _maxAttachments - _allAttachments.length;

      if (remaining <= 0) {
        _showMessage(
          'Maximum $_maxAttachments attachments allowed.',
        );
        return;
      }

      final List<PlatformFile> result =
          await FilePicker.pickFiles(
        type: FileType.any,
      );

      if (result.isEmpty) return;

      if (result.length > remaining) {
        _showMessage(
          'You can select only $remaining more attachment(s).',
        );
        return;
      }

      final selectedFiles = <_TicketAttachment>[];

      for (final file in result) {
        final Uint8List bytes = await file.readAsBytes();

        if (bytes.isEmpty) continue;

        selectedFiles.add(
          _TicketAttachment(
            fileName: file.name,
            bytes: bytes,
          ),
        );
      }

      if (selectedFiles.isEmpty) {
        _showMessage(
          'Unable to read selected files.',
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
    } catch (error, stackTrace) {
      debugPrint('[FILE SELECTION ERROR] $error');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage(
        'Unable to select attachments.',
      );
    }
  }

  // --------------------------------------------------
  // REMOVE DOCUMENT ATTACHMENT
  // --------------------------------------------------

  void _removeAttachment(int index) {
    if (index < 0 || index >= _attachments.length) return;

    setState(() {
      _attachments.removeAt(index);
    });
  }

  // --------------------------------------------------
  // FILE TYPE
  // --------------------------------------------------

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

  // --------------------------------------------------
  // LOCATION SEARCH
  // --------------------------------------------------

  Future<void> _searchLocation() async {
    final query = _locationController.text.trim();

    if (query.isEmpty) {
      _showMessage(
        'Please enter a place or address to search.',
      );
      return;
    }

    if (_isSearchingLocation) return;

    setState(() {
      _isSearchingLocation = true;
      _hasSearchedLocation = false;
      _locationSearchResults = [];
    });

    final searchDio = Dio(
      BaseOptions(
        baseUrl: 'https://nominatim.openstreetmap.org',
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: const {
          'Accept': 'application/json',
          'User-Agent':
              'SpotFixFlutterApp/1.0 (com.example.spot_fix)',
        },
      ),
    );

    try {
      debugPrint(
        '========== TICKET LOCATION SEARCH START ==========',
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

      debugPrint('Search status: ${response.statusCode}');

      final responseData = response.data;

      if (responseData is! List) {
        throw const FormatException(
          'Invalid location search response.',
        );
      }

      // FIX 2: Correct generic List declaration.
      final List<Map<String, dynamic>> results =
          responseData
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

      debugPrint('Location results: ${results.length}');

      if (results.isEmpty) {
        _showMessage(
          'No matching locations found. Try another search.',
        );
      }
    } on DioException catch (e, stackTrace) {
      debugPrint(
        '========== MANUAL LOCATION API ERROR ==========',
      );
      debugPrint('Dio type: ${e.type}');
      debugPrint('Message: ${e.message}');
      debugPrint('URL: ${e.requestOptions.uri}');
      debugPrint('HTTP Status: ${e.response?.statusCode}');
      debugPrint('Response: ${e.response?.data}');
      debugPrintStack(stackTrace: stackTrace);

      if (mounted) {
        _showMessage(
          'Location API failed: ${e.message}',
        );
      }
    } catch (error, stackTrace) {
      debugPrint('[MANUAL LOCATION UNKNOWN ERROR]');
      debugPrint('Type: ${error.runtimeType}');
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);

      if (mounted) {
        _showMessage(
          'Location search failed. Check your internet connection.',
        );
      }
    } finally {
      searchDio.close();

      if (mounted) {
        setState(() {
          _isSearchingLocation = false;
        });
      }

      debugPrint(
        '========== TICKET LOCATION SEARCH END ==========',
      );
    }
  }

  // --------------------------------------------------
  // SELECT SEARCHED LOCATION
  // --------------------------------------------------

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

  // --------------------------------------------------
  // CURRENT GPS LOCATION
  // --------------------------------------------------

  Future<void> _getCurrentLocation() async {
    if (_isGettingLocation) return;

    debugPrint('');
    debugPrint('========== GPS DEBUG START ==========');

    try {
      setState(() {
        _isGettingLocation = true;
      });

      debugPrint('[GPS 1] Checking location service...');

      final serviceEnabled =
          await Geolocator.isLocationServiceEnabled();

      debugPrint('[GPS 1] Service enabled: $serviceEnabled');

      if (!serviceEnabled) {
        debugPrint('[GPS ERROR] Mobile GPS is disabled.');

        _showMessage(
          'Please enable GPS on your mobile.',
        );

        await Geolocator.openLocationSettings();
        return;
      }

      debugPrint('[GPS 2] Checking permission...');

      LocationPermission permission =
          await Geolocator.checkPermission();

      debugPrint('[GPS 2] Permission: $permission');

      if (permission == LocationPermission.denied) {
        debugPrint('[GPS 3] Requesting location permission...');

        permission =
            await Geolocator.requestPermission();

        debugPrint('[GPS 3] Permission result: $permission');
      }

      if (permission == LocationPermission.deniedForever) {
        debugPrint('[GPS ERROR] Permission permanently denied.');

        _showMessage(
          'Location permission permanently denied. Enable it in App Settings.',
        );

        await Geolocator.openAppSettings();
        return;
      }

      if (permission == LocationPermission.denied) {
        debugPrint('[GPS ERROR] User denied location permission.');

        _showMessage(
          'Location permission denied.',
        );

        return;
      }

      debugPrint('[GPS 4] Requesting current position...');

      final position =
          await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 25),
        ),
      );

      debugPrint('[GPS SUCCESS] Position received.');
      debugPrint('Latitude: ${position.latitude}');
      debugPrint('Longitude: ${position.longitude}');
      debugPrint('Accuracy: ${position.accuracy} meters');
      debugPrint('Timestamp: ${position.timestamp}');

      if (!mounted) return;

      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;

        _locationController.text =
            '${position.latitude}, ${position.longitude}';

        _locationId = null;

        _locationSearchResults = [];
        _hasSearchedLocation = false;
      });

      _showMessage(
        'Current location received.',
      );

      debugPrint('========== GPS DEBUG SUCCESS ==========');
    } on TimeoutException catch (e, stackTrace) {
      debugPrint('[GPS TIMEOUT] $e');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage(
        'GPS timed out. Check your GPS signal and try again.',
      );
    } on LocationServiceDisabledException catch (e, stackTrace) {
      debugPrint('[GPS SERVICE ERROR] $e');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage('Location service is disabled.');
    } on PermissionDeniedException catch (e, stackTrace) {
      debugPrint('[GPS PERMISSION ERROR] $e');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage('Location permission was denied.');
    } on PlatformException catch (e, stackTrace) {
      debugPrint('[ANDROID PLATFORM ERROR]');
      debugPrint('Code: ${e.code}');
      debugPrint('Message: ${e.message}');
      debugPrint('Details: ${e.details}');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage('Android location error: ${e.code}');
    } catch (error, stackTrace) {
      debugPrint('[GPS UNKNOWN ERROR]');
      debugPrint('Type: ${error.runtimeType}');
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage(
        'Unable to get current location.',
      );
    } finally {
      if (mounted) {
        setState(() {
          _isGettingLocation = false;
        });
      }

      debugPrint('========== GPS DEBUG END ==========');
    }
  }

  // --------------------------------------------------
  // SAVE LOCATION
  // --------------------------------------------------

  Future<int?> _saveLocation() async {
    debugPrint('========== SAVE LOCATION START ==========');

    try {
      if (_locationId != null) {
        debugPrint(
          '[SAVE LOCATION] Reusing cached _locationId: $_locationId',
        );

        return _locationId;
      }

      final address =
          _locationController.text.trim();

      if (address.isEmpty) {
        debugPrint('[SAVE LOCATION ERROR] Address is empty.');

        _showMessage(
          'Please enter a location.',
        );

        return null;
      }

      final payload = {
        'addressText': address,
        'latitude': _latitude,
        'longitude': _longitude,
        'ward': {
          'id': 1,
        },
      };

      debugPrint(
        '[SAVE LOCATION] POST ${_dio.options.baseUrl}/api/locations',
      );

      debugPrint('[SAVE LOCATION] Payload: $payload');

      final response = await _dio.post(
        '/api/locations',
        data: payload,
      );

      debugPrint('[SAVE LOCATION] Status: ${response.statusCode}');
      debugPrint('[SAVE LOCATION] Response: ${response.data}');

      final id = _extractId(response.data);

      if (id == null) {
        debugPrint(
          '[SAVE LOCATION ERROR] ID not found: ${response.data}',
        );

        _showMessage(
          'Location was saved, but its ID was not returned.',
        );

        return null;
      }

      _locationId = id;

      debugPrint(
        '[SAVE LOCATION SUCCESS] Saved _locationId: $_locationId',
      );

      return id;
    } on DioException catch (e, stackTrace) {
      debugPrint('[SAVE LOCATION DIO ERROR]');
      debugPrint('Type: ${e.type}');
      debugPrint('Message: ${e.message}');
      debugPrint('URL: ${e.requestOptions.uri}');
      debugPrint('HTTP Status: ${e.response?.statusCode}');
      debugPrint('Response: ${e.response?.data}');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage(
        'Unable to save location: ${e.message}',
      );

      return null;
    } catch (error, stackTrace) {
      debugPrint('[SAVE LOCATION UNKNOWN ERROR]');
      debugPrint('Type: ${error.runtimeType}');
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage(
        'Unable to save location.',
      );

      return null;
    } finally {
      debugPrint('========== SAVE LOCATION END ==========');
    }
  }

  // --------------------------------------------------
  // EXTRACT ID
  // --------------------------------------------------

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

  // --------------------------------------------------
  // VALIDATE DESCRIPTION
  // --------------------------------------------------

  bool _validateTicketContent() {
    final description =
        _descriptionController.text.trim();

    debugPrint(
      '[VALIDATE] Description length: ${description.length}',
    );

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

  // --------------------------------------------------
  // CREATE TICKET
  // --------------------------------------------------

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

      debugPrint('[CREATE TICKET] Status: ${response.statusCode}');
      debugPrint('[CREATE TICKET] Response: ${response.data}');

      final id = _extractId(response.data);

      if (id == null) {
        debugPrint(
          '[CREATE TICKET ERROR] Ticket ID missing.',
        );

        _showMessage(
          'Ticket created, but ticket ID was not returned.',
        );
      }

      return id;
    } on DioException catch (e, stackTrace) {
      debugPrint('[CREATE TICKET DIO ERROR]');
      debugPrint('Type: ${e.type}');
      debugPrint('Message: ${e.message}');
      debugPrint('URL: ${e.requestOptions.uri}');
      debugPrint('HTTP Status: ${e.response?.statusCode}');
      debugPrint('Response: ${e.response?.data}');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage(
        'Unable to create ticket: ${e.message}',
      );

      return null;
    } catch (error, stackTrace) {
      debugPrint('[CREATE TICKET UNKNOWN ERROR] $error');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage(
        'Unable to create ticket.',
      );

      return null;
    }
  }

  // --------------------------------------------------
  // UPLOAD ATTACHMENTS
  // --------------------------------------------------

  Future<bool> _uploadAttachments(int ticketId) async {
    final inputs = _allAttachments
        .map(
          (attachment) => TicketAttachmentInput(
            fileName: attachment.fileName,
            bytes: attachment.bytes,
            mimeType: _getMimeType(
              attachment.fileName,
            ),
            isImage: _isImageFile(
              attachment.fileName,
            ),
          ),
        )
        .toList();

    final result =
        await _attachmentUploadService.uploadTicketAttachments(
      ticketId: ticketId,
      attachments: inputs,
      uploadedByUserId: 1,
    );

    return result.allUploaded;
  }

  // --------------------------------------------------
  // CREATE TICKET AND UPLOAD FILES
  // --------------------------------------------------

  Future<void> _ticketAndAttachmentsCreation() async {
    debugPrint('========== SUBMIT TICKET START ==========');

    debugPrint(
      '[SUBMIT] lat=$_latitude, lng=$_longitude, '
      'locationId=$_locationId, '
      'address="${_locationController.text.trim()}"',
    );

    if (_isLoading) return;

    if (!_validateTicketContent()) return;

    if (_locationController.text.trim().isEmpty) {
      debugPrint('[SUBMIT BLOCKED] Location text is empty.');

      _showMessage(
        'Please select or enter a location.',
      );

      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // STEP 1: SAVE LOCATION

      debugPrint('[SUBMIT STEP 1] Saving location...');

      final locationId = await _saveLocation();

      if (locationId == null) return;

      debugPrint('[SUBMIT STEP 1 SUCCESS] Location ID: $locationId');

      // STEP 2: CREATE TICKET

      debugPrint('[SUBMIT STEP 2] Creating ticket...');

      final ticketId = await _createTicket(locationId);

      if (ticketId == null) return;

      debugPrint('[SUBMIT STEP 2 SUCCESS] Ticket ID: $ticketId');

      // STEP 3: UPLOAD ATTACHMENTS

      bool attachmentsUploaded = true;

      if (_allAttachments.isNotEmpty) {
        debugPrint('[SUBMIT STEP 3] Uploading attachments...');

        attachmentsUploaded =
            await _uploadAttachments(ticketId);

        debugPrint(
          '[SUBMIT STEP 3] Upload success: $attachmentsUploaded',
        );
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

      // STEP 4: CLEAR FORM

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
    } catch (error, stackTrace) {
      debugPrint('[TICKET CREATION UNKNOWN ERROR] $error');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage(
        'Something went wrong while creating the ticket.',
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }

      debugPrint('========== SUBMIT TICKET END ==========');
    }
  }

  // --------------------------------------------------
  // SNACKBAR
  // --------------------------------------------------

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

  // --------------------------------------------------
  // DOCUMENT ATTACHMENT PREVIEW
  // --------------------------------------------------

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
                  child: Container(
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

  // --------------------------------------------------
  // UI
  // --------------------------------------------------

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
                  hintText: 'Search place, area or address',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.location_on),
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
                          child: CircularProgressIndicator(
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
                  margin: const EdgeInsets.only(top: 8),
                  constraints: const BoxConstraints(
                    maxHeight: 240,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade300,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: _locationSearchResults.length,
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
                          place['display_name']?.toString() ??
                              'Unknown place',
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () =>
                            _selectSearchedLocation(place),
                      );
                    },
                  ),
                ),

              if (_hasSearchedLocation &&
                  _locationSearchResults.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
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
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.my_location),
                  label: const Text(
                    'Use Current Location',
                  ),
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

              ImagePickerCard(
                onImagesSelected: _onImagesSelected,
                maxImages: _maxAttachments,
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _allAttachments.length >=
                          _maxAttachments
                      ? null
                      : _selectAttachments,
                  icon: const Icon(Icons.attach_file),
                  label: const Text('Choose Documents'),
                ),
              ),

              const SizedBox(height: 15),

              _buildAttachmentPreview(),

              const SizedBox(height: 30),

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

  // --------------------------------------------------
  // DISPOSE
  // --------------------------------------------------

  @override
  void dispose() {
    _descriptionController.dispose();
    _locationController.dispose();

    _dio.close();

    super.dispose();
  }
}
