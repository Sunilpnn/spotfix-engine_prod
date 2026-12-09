import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart' as picker;

class ImagePickerCard extends StatefulWidget {
  final ValueChanged<List<picker.XFile>> onImagesSelected;
  final int maxImages;

  const ImagePickerCard({
    super.key,
    required this.onImagesSelected,
    this.maxImages = 5,
  });

  @override
  State<ImagePickerCard> createState() => _ImagePickerCardState();
}

class _ImagePickerCardState extends State<ImagePickerCard> {
  final picker.ImagePicker _picker = picker.ImagePicker();
  final List<picker.XFile> _selectedImages = [];
  final Map<String, Uint8List> _bytesCache = {};

  bool _isPicking = false;
  String? _errorMessage;

  // Dark slate + soft indigo palette
  static const Color _background = Color(0xFF11151B);
  static const Color _surface = Color(0xFF181D24);
  static const Color _primary = Color(0xFF6366F1);
  static const Color _accent = Color(0xFFA5B4FC);

  static const Color _inkPrimary = Color(0xFFF8FAFC);
  static const Color _inkSecondary = Color(0xFFCBD5E1);
  static const Color _inkMuted = Color(0xFF64748B);

  String _imageKey(picker.XFile file) => '${file.path}::${file.name}';

  void _notifyParent() {
    widget.onImagesSelected(List<picker.XFile>.from(_selectedImages));
  }

  Future<void> _pickFromGallery() async {
    if (_isPicking) return;

    setState(() {
      _isPicking = true;
      _errorMessage = null;
    });

    try {
      final remaining = widget.maxImages - _selectedImages.length;
      if (remaining <= 0) {
        if (!mounted) return;
        setState(() {
          _errorMessage = 'Maximum ${widget.maxImages} images allowed.';
        });
        return;
      }

      // Omit imageQuality to preserve original image dimensions and byte size.
      final List<picker.XFile> picked = await _picker.pickMultiImage();
      if (picked.isEmpty) return;

      final toAdd = picked.take(remaining).toList();
      for (final file in toAdd) {
        final bytes = await file.readAsBytes();
        if (bytes.isEmpty) continue;
        _bytesCache[_imageKey(file)] = bytes;
        _selectedImages.add(file);
      }

      if (!mounted) return;
      setState(() {
        if (picked.length > remaining) {
          _errorMessage =
              'Only $remaining image(s) added (max ${widget.maxImages}).';
        }
      });
      _notifyParent();
    } catch (e) {
      debugPrint('Gallery pick error: $e');
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Unable to pick images from gallery.';
      });
    } finally {
      if (mounted) {
        setState(() => _isPicking = false);
      }
    }
  }

  Future<void> _pickFromCamera() async {
    if (_isPicking) return;

    setState(() {
      _isPicking = true;
      _errorMessage = null;
    });

    try {
      if (_selectedImages.length >= widget.maxImages) {
        if (!mounted) return;
        setState(() {
          _errorMessage = 'Maximum ${widget.maxImages} images allowed.';
        });
        return;
      }

      picker.XFile? photo;
      try {
        photo = await _picker.pickImage(
          source: picker.ImageSource.camera,
        );
      } catch (cameraError) {
        debugPrint('Camera unavailable, falling back to gallery: $cameraError');
        if (kIsWeb) {
          photo = await _picker.pickImage(
            source: picker.ImageSource.gallery,
          );
        } else {
          rethrow;
        }
      }

      if (photo == null) return;

      final bytes = await photo.readAsBytes();
      if (bytes.isEmpty || !mounted) return;

      _bytesCache[_imageKey(photo)] = bytes;
      setState(() {
        _selectedImages.add(photo!);
      });
      _notifyParent();
    } catch (e) {
      debugPrint('Camera pick error: $e');
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Unable to capture photo.';
      });
    } finally {
      if (mounted) {
        setState(() => _isPicking = false);
      }
    }
  }

  void _removeAt(int index) {
    if (index < 0 || index >= _selectedImages.length) return;
    final removed = _selectedImages.removeAt(index);
    _bytesCache.remove(_imageKey(removed));
    setState(() {
      _errorMessage = null;
    });
    _notifyParent();
  }

  void _clearAll() {
    _selectedImages.clear();
    _bytesCache.clear();
    setState(() {
      _errorMessage = null;
    });
    _notifyParent();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _inkPrimary.withValues(alpha: 0.14),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.attach_file_rounded,
                color: _accent,
                size: 18,
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Attachments',
                  style: TextStyle(
                    color: _inkPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (_selectedImages.isNotEmpty)
                TextButton(
                  onPressed: _clearAll,
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFF87171),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                  ),
                  child: const Text(
                    'Clear All',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _isPicking ? null : _pickFromCamera,
                  icon: const Icon(
                    Icons.photo_camera_outlined,
                    size: 18,
                  ),
                  label: const Text('Camera'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _isPicking ? null : _pickFromGallery,
                  icon: const Icon(
                    Icons.photo_library_outlined,
                    size: 18,
                  ),
                  label: const Text('Gallery'),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: _background,
                    foregroundColor: _inkPrimary,
                    side: BorderSide(
                      color: _accent.withValues(alpha: 0.35),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (_errorMessage != null) ...[
            const SizedBox(height: 10),
            Text(
              _errorMessage!,
              style: const TextStyle(
                color: Color(0xFFF87171),
                fontSize: 12,
              ),
            ),
          ],
          if (_selectedImages.isNotEmpty) ...[
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Selected Images',
                  style: TextStyle(
                    color: _inkSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${_selectedImages.length} images',
                  style: const TextStyle(
                    color: _inkMuted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: List.generate(_selectedImages.length, (index) {
                final file = _selectedImages[index];
                final bytes = _bytesCache[_imageKey(file)];

                return Stack(
                  children: [
                    Container(
                      width: 88,
                      height: 88,
                      decoration: BoxDecoration(
                        color: _background,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _inkPrimary.withValues(alpha: 0.14),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: bytes != null
                            ? Image.memory(
                                bytes,
                                fit: BoxFit.cover,
                              )
                            : const Center(
                                child: Icon(
                                  Icons.image_outlined,
                                  color: _inkMuted,
                                ),
                              ),
                      ),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: GestureDetector(
                        onTap: () => _removeAt(index),
                        child: Container(
                          width: 22,
                          height: 22,
                          decoration: const BoxDecoration(
                            color: Color(0xFFEF4444),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ],
        ],
      ),
    );
  }
}