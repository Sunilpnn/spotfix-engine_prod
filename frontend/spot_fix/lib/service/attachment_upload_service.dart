import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class TicketAttachmentInput {
  final String fileName;
  final Uint8List bytes;
  final String mimeType;
  final bool isImage;

  const TicketAttachmentInput({
    required this.fileName,
    required this.bytes,
    required this.mimeType,
    required this.isImage,
  });
}

class AttachmentUploadResult {
  final int total;
  final int succeeded;
  final int failed;

  const AttachmentUploadResult({
    required this.total,
    required this.succeeded,
    required this.failed,
  });

  bool get allUploaded => failed == 0;
}

class AttachmentUploadService {
  final Dio _dio;

  AttachmentUploadService(this._dio);

  String _sanitizeFileName(String rawName) {
    final trimmed = rawName.trim();
    final effective = trimmed.isEmpty ? 'attachment' : trimmed;
    if (effective.length <= 255) {
      return effective;
    }
    return effective.substring(effective.length - 255);
  }

  String _sanitizeFilePath(String fileName) {
    if (fileName.length <= 500) {
      return fileName;
    }
    return fileName.substring(0, 500);
  }

  String _sanitizeFileType(String mimeType) {
    if (mimeType.length <= 50) {
      return mimeType;
    }
    return mimeType.substring(0, 50);
  }

  Future<AttachmentUploadResult> uploadTicketAttachments({
    required int ticketId,
    required List<TicketAttachmentInput> attachments,
    int uploadedByUserId = 1,
  }) async {
    if (attachments.isEmpty) {
      return const AttachmentUploadResult(total: 0, succeeded: 0, failed: 0);
    }

    int succeeded = 0;
    int failed = 0;

    for (final item in attachments) {
      final safeFileName = _sanitizeFileName(item.fileName);
      final safeFilePath = _sanitizeFilePath(safeFileName);
      final safeFileType = _sanitizeFileType(item.mimeType);

      try {
        final String base64File = base64Encode(item.bytes);

        debugPrint(
          'Uploading attachment "$safeFileName" '
          '(ticketId=$ticketId, bytes=${item.bytes.length}, '
          'base64Len=${base64File.length}, mime=${item.mimeType})',
        );

        final Map<String, dynamic> payload = {
          'attachmentType': item.isImage ? 'IMAGE' : 'DOCUMENT',
          'fileName': safeFileName,
          'filePath': safeFilePath,
          'fileType': safeFileType,
          'fileContentType': item.mimeType,
          'fileSize': item.bytes.length,
          'file': base64File,
          'deleted': false,
          'uploadedDate': DateTime.now().toUtc().toIso8601String(),
          'ticket': {'id': ticketId},
          'uploadedBy': {'id': uploadedByUserId},
        };

        await _dio.post('/api/attachments', data: payload);

        succeeded++;
        debugPrint('Uploaded attachment successfully: $safeFileName');
      } on DioException catch (e) {
        failed++;
        debugPrint(
          'Attachment upload failed for "$safeFileName": '
          'status=${e.response?.statusCode}, '
          'message=${e.message}, '
          'responseData=${e.response?.data}',
        );
      } catch (e, stackTrace) {
        failed++;
        debugPrint(
          'Unexpected error uploading "$safeFileName": $e\n$stackTrace',
        );
      }
    }

    return AttachmentUploadResult(
      total: attachments.length,
      succeeded: succeeded,
      failed: failed,
    );
  }
}