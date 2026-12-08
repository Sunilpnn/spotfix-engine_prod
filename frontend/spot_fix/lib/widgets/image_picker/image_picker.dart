
import 'package:flutter/material.dart';
import 'dart:typed_data';
import 'package:camera/camera.dart' as cam;
import 'package:image_picker/image_picker.dart' as picker;

class ImagePickerCard extends StatefulWidget {
  final ValueChanged<List<picker.XFile>>? onImagesSelected;

  const ImagePickerCard({
    super.key,
    this.onImagesSelected,
  });

  @override
  State<ImagePickerCard> createState() =>
      _ImagePickerCardState();
}

class _ImagePickerCardState extends State<ImagePickerCard> {

  final picker.ImagePicker _picker = picker.ImagePicker();

  List<picker.XFile> _selectedImages = [];

  bool _isLoading = false;

  static const Color primaryColor = Colors.deepPurple;

  // --------------------------------------------------
  // OPEN LIVE CAMERA
  // --------------------------------------------------

  Future<void> _takePhoto() async {

    if (_isLoading) return;

    try {

      setState(() {
        _isLoading = true;
      });

      // Get available cameras
      final cameras = await cam.availableCameras();

      if (!mounted) return;

      if (cameras.isEmpty) {
        _showError('No camera found on this device.');
        return;
      }

      // Prefer back camera on mobile.
      // Laptop webcams generally have a single camera.
      cam.CameraDescription selectedCamera = cameras.first;

      for (final camera in cameras) {

        if (camera.lensDirection ==
            cam.CameraLensDirection.back) {

          selectedCamera = camera;
          break;
        }
      }

      setState(() {
        _isLoading = false;
      });

      // Open live camera dialog
      final cam.XFile? capturedImage =
          await showDialog<cam.XFile>(

        context: context,

        barrierDismissible: false,

        builder: (context) {

          return _LiveCameraDialog(
            camera: selectedCamera,
          );

        },
      );

      if (capturedImage == null) return;

      if (!mounted) return;

      // Convert captured image to image_picker XFile.
      final bytes = await capturedImage.readAsBytes();

      final picker.XFile image = picker.XFile.fromData(
        bytes,
        name: 'spotfix_${DateTime.now().millisecondsSinceEpoch}.jpg',
        mimeType: 'image/jpeg',
      );

      setState(() {
        _selectedImages.add(image);
      });

      _notifyImages();

    } catch (e) {

      debugPrint('Camera error: $e');

      _showError('Unable to open camera: $e');

    } finally {

      if (mounted) {

        setState(() {
          _isLoading = false;
        });

      }
    }
  }

  // --------------------------------------------------
  // GALLERY
  // --------------------------------------------------

  Future<void> _pickFromGallery() async {

    if (_isLoading) return;

    try {

      setState(() {
        _isLoading = true;
      });

      final List<picker.XFile> images =
          await _picker.pickMultiImage(
        imageQuality: 80,
        maxWidth: 1920,
        maxHeight: 1920,
      );

      if (!mounted || images.isEmpty) return;

      setState(() {
        _selectedImages.addAll(images);
      });

      _notifyImages();

    } catch (e) {

      debugPrint('Gallery error: $e');

      _showError('Unable to open gallery: $e');

    } finally {

      if (mounted) {

        setState(() {
          _isLoading = false;
        });

      }
    }
  }

  // --------------------------------------------------
  // IMAGE CALLBACK
  // --------------------------------------------------

  void _notifyImages() {

    widget.onImagesSelected?.call(
      List<picker.XFile>.from(_selectedImages),
    );

  }

  // --------------------------------------------------
  // REMOVE IMAGE
  // --------------------------------------------------

  void _removeImage(int index) {

    setState(() {
      _selectedImages.removeAt(index);
    });

    _notifyImages();
  }

  // --------------------------------------------------
  // CLEAR ALL
  // --------------------------------------------------

  void _clearImages() {

    setState(() {
      _selectedImages.clear();
    });

    _notifyImages();
  }

  // --------------------------------------------------
  // ERROR MESSAGE
  // --------------------------------------------------

  void _showError(String message) {

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  // --------------------------------------------------
  // IMAGE PREVIEW
  // --------------------------------------------------

 Widget _buildImagePreview(picker.XFile image) {
   return FutureBuilder<Uint8List>(
     future: image.readAsBytes().then(
       (bytes) => Uint8List.fromList(bytes),
     ),
     builder: (context, snapshot) {
       if (snapshot.connectionState == ConnectionState.waiting) {
         return const SizedBox(
           width: 100,
           height: 100,
           child: Center(
             child: CircularProgressIndicator(),
           ),
         );
       }

       if (snapshot.hasError || !snapshot.hasData) {
         return Container(
           width: 100,
           height: 100,
           color: Colors.grey.shade200,
           child: const Icon(
             Icons.broken_image,
             color: Colors.red,
           ),
         );
       }

       return Image.memory(
         snapshot.data!,
         width: 100,
         height: 100,
         fit: BoxFit.cover,
       );
     },
   );
 }
  // --------------------------------------------------
  // MAIN UI
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          // HEADER
          Row(

            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [

              const Row(
                children: [

                  Icon(
                    Icons.attach_file,
                    color: primaryColor,
                  ),

                  SizedBox(width: 8),

                  Text(
                    'Attachments',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              if (_selectedImages.isNotEmpty)

                TextButton(
                  onPressed: _clearImages,
                  child: const Text(
                    'Clear All',
                    style: TextStyle(
                      color: Colors.red,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 16),

          // CAMERA AND GALLERY
          Row(

            children: [

              Expanded(

                child: ElevatedButton.icon(

                  onPressed: _isLoading
                      ? null
                      : _takePhoto,

                  icon: const Icon(
                    Icons.camera_alt,
                  ),

                  label: const Text('Camera'),

                  style: ElevatedButton.styleFrom(

                    backgroundColor: primaryColor,

                    foregroundColor: Colors.white,

                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(

                child: OutlinedButton.icon(

                  onPressed: _isLoading
                      ? null
                      : _pickFromGallery,

                  icon: const Icon(
                    Icons.photo_library,
                  ),

                  label: const Text('Gallery'),

                  style: OutlinedButton.styleFrom(

                    foregroundColor: primaryColor,

                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),

          if (_isLoading) ...[

            const SizedBox(height: 12),

            const Center(
              child: CircularProgressIndicator(),
            ),
          ],

          const SizedBox(height: 16),

          // SELECTED IMAGES
          if (_selectedImages.isNotEmpty) ...[

            Row(

              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                const Text(
                  'Selected Images',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),

                Text(
                  '${_selectedImages.length} images',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Wrap(

              spacing: 10,

              runSpacing: 10,

              children: List.generate(

                _selectedImages.length,

                (index) {

                  final image = _selectedImages[index];

                  return Stack(

                    children: [

                      ClipRRect(

                        borderRadius: BorderRadius.circular(8),

                        child: _buildImagePreview(image),
                      ),

                      Positioned(

                        top: 4,

                        right: 4,

                        child: GestureDetector(

                          onTap: () => _removeImage(index),

                          child: Container(

                            padding: const EdgeInsets.all(4),

                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),

                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],

          if (_selectedImages.isEmpty && !_isLoading)

            Padding(

              padding: const EdgeInsets.symmetric(
                vertical: 12,
              ),

              child: Center(

                child: Text(
                  'No images selected',
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}


// ======================================================
// LIVE CAMERA DIALOG
// ======================================================

class _LiveCameraDialog extends StatefulWidget {

  final cam.CameraDescription camera;

  const _LiveCameraDialog({
    required this.camera,
  });

  @override
  State<_LiveCameraDialog> createState() =>
      _LiveCameraDialogState();
}


class _LiveCameraDialogState
    extends State<_LiveCameraDialog> {

  late cam.CameraController _controller;

  bool _isInitialized = false;

  bool _isCapturing = false;

  String? _error;

  @override
  void initState() {

    super.initState();

    _initializeCamera();
  }

  // Initialize live camera
  Future<void> _initializeCamera() async {

    try {

      _controller = cam.CameraController(

        widget.camera,

        cam.ResolutionPreset.high,

        enableAudio: false,

      );

      await _controller.initialize();

      if (!mounted) return;

      setState(() {
        _isInitialized = true;
      });

    } catch (e) {

      debugPrint('Camera initialization error: $e');

      if (!mounted) return;

      setState(() {
        _error = e.toString();
      });
    }
  }

  // Capture photo
  Future<void> _capturePhoto() async {

    if (!_isInitialized || _isCapturing) return;

    try {

      setState(() {
        _isCapturing = true;
      });

      final image = await _controller.takePicture();

      if (!mounted) return;

      // Return captured image to parent
      Navigator.of(context).pop(image);

    } catch (e) {

      debugPrint('Capture error: $e');

      if (!mounted) return;

      setState(() {
        _isCapturing = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to capture photo: $e'),
        ),
      );
    }
  }

  @override
  void dispose() {

    if (_isInitialized) {
      _controller.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Dialog(

      backgroundColor: Colors.black,

      insetPadding: const EdgeInsets.all(16),

      child: SizedBox(

        width: 600,

        height: 550,

        child: Column(

          children: [

            // CAMERA HEADER
            Padding(

              padding: const EdgeInsets.all(12),

              child: Row(

                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                children: [

                  const Text(
                    'Live Camera',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  IconButton(

                    onPressed: () {
                      Navigator.of(context).pop();
                    },

                    icon: const Icon(
                      Icons.close,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // CAMERA PREVIEW
            Expanded(

              child: Center(

                child: _error != null

                    ? Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          'Camera error:\n$_error',
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      )

                    : !_isInitialized

                        ? const CircularProgressIndicator(
                            color: Colors.white,
                          )

                        : ClipRRect(

                            borderRadius:
                                BorderRadius.circular(8),

                            child: AspectRatio(

                              aspectRatio:
                                  _controller.value.aspectRatio,

                              child: cam.CameraPreview(
                                _controller,
                              ),
                            ),
                          ),
              ),
            ),

            // CAPTURE BUTTON
            Padding(

              padding: const EdgeInsets.all(20),

              child: ElevatedButton.icon(

                onPressed: _isInitialized && !_isCapturing
                    ? _capturePhoto
                    : null,

                icon: _isCapturing

                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )

                    : const Icon(Icons.camera_alt),

                label: Text(
                  _isCapturing
                      ? 'Capturing...'
                      : 'Capture Photo',
                ),

                style: ElevatedButton.styleFrom(

                  backgroundColor: Colors.deepPurple,

                  foregroundColor: Colors.white,

                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
