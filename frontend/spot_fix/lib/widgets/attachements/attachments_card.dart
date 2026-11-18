import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AttachmentsCard extends StatefulWidget {
  final ValueChanged<List<XFile>> onSendAttachments;

  const AttachmentsCard({super.key, required this.onSendAttachments});

  @override
  State<AttachmentsCard> createState() => _AttachmentsCardState();
}

class _AttachmentsCardState extends State<AttachmentsCard> {
  final List<XFile> _files = [];
  final ImagePicker _picker = ImagePicker();
  bool _isCompressing = false;

  Future<void> _handleFilePick() async {
    if (_files.length >= 5) return;

    try {
      setState(() {
        _isCompressing = true;
      });

      // Calculate remaining slots up to the 5-file limit
      final remainingSlots = 5 - _files.length;

      // Pick multiple images from gallery
      final selectedFiles = await _picker.pickMultiImage();
      if (selectedFiles.isEmpty) return;

      final filesToProcess = selectedFiles.take(remainingSlots).toList();

      setState(() {
        _files.addAll(filesToProcess);
        widget.onSendAttachments(_files);
      });
    } catch (e) {
      if (kDebugMode) {
        print("Error picking images: $e");
      }
    } finally {
      setState(() {
        _isCompressing = false;
      });
    }
  }

  void _handleRemoveFile(int indexToRemove) {
    setState(() {
      _files.removeAt(indexToRemove);
      widget.onSendAttachments(_files);
    });
  }

  void _handleClearAll() {
    setState(() {
      _files.clear();
      widget.onSendAttachments([]);
    });
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Colors.deepPurple;
    final maxReached = _files.length >= 5;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Upload Box Button
          InkWell(
            onTap: maxReached || _isCompressing ? null : _handleFilePick,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              decoration: BoxDecoration(
                color: maxReached ? Colors.grey.shade100 : primaryColor.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: maxReached ? Colors.grey.shade300 : primaryColor.withOpacity(0.3),
                  style: BorderStyle.solid,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.image_outlined,
                    size: 36,
                    color: maxReached ? Colors.grey : primaryColor,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isCompressing
                        ? "Optimizing Photos..."
                        : maxReached
                            ? "Maximum 5 files reached"
                            : "Add Photos",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: maxReached ? Colors.grey.shade600 : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _files.isNotEmpty
                        ? "${_files.length} of 5 files selected"
                        : "Tap to choose from gallery",
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _isCompressing ? "Please wait..." : "JPG, PNG up to 10MB (Max 5)",
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),
          ),

          // File List Preview
          if (_files.isNotEmpty) ...[
            const SizedBox(height: 16),
            ..._files.asMap().entries.map((entry) {
              final index = entry.key;
              final file = entry.value;

              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.insert_drive_file_outlined, size: 20, color: Colors.grey),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        file.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, size: 18, color: Colors.redAccent),
                      onPressed: () => _handleRemoveFile(index),
                      tooltip: "Remove file",
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: _isCompressing ? null : _handleClearAll,
                icon: const Icon(Icons.delete_outline, size: 16, color: Colors.red),
                label: const Text("Clear All", style: TextStyle(color: Colors.red, fontSize: 13)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}