//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/attachment_dto.dart';

class AttachmentResourceApi {

  final Dio _dio;

  const AttachmentResourceApi(this._dio);

  /// countAttachments
  /// 
  ///
  /// Parameters:
  /// * [idPeriodGreaterThan] 
  /// * [idPeriodLessThan] 
  /// * [idPeriodGreaterThanOrEqual] 
  /// * [idPeriodLessThanOrEqual] 
  /// * [idPeriodEquals] 
  /// * [idPeriodNotEquals] 
  /// * [idPeriodSpecified] 
  /// * [idPeriodIn] 
  /// * [idPeriodNotIn] 
  /// * [attachmentTypePeriodEquals] 
  /// * [attachmentTypePeriodNotEquals] 
  /// * [attachmentTypePeriodSpecified] 
  /// * [attachmentTypePeriodIn] 
  /// * [attachmentTypePeriodNotIn] 
  /// * [fileNamePeriodContains] 
  /// * [fileNamePeriodDoesNotContain] 
  /// * [fileNamePeriodEquals] 
  /// * [fileNamePeriodNotEquals] 
  /// * [fileNamePeriodSpecified] 
  /// * [fileNamePeriodIn] 
  /// * [fileNamePeriodNotIn] 
  /// * [filePathPeriodContains] 
  /// * [filePathPeriodDoesNotContain] 
  /// * [filePathPeriodEquals] 
  /// * [filePathPeriodNotEquals] 
  /// * [filePathPeriodSpecified] 
  /// * [filePathPeriodIn] 
  /// * [filePathPeriodNotIn] 
  /// * [fileTypePeriodContains] 
  /// * [fileTypePeriodDoesNotContain] 
  /// * [fileTypePeriodEquals] 
  /// * [fileTypePeriodNotEquals] 
  /// * [fileTypePeriodSpecified] 
  /// * [fileTypePeriodIn] 
  /// * [fileTypePeriodNotIn] 
  /// * [fileSizePeriodGreaterThan] 
  /// * [fileSizePeriodLessThan] 
  /// * [fileSizePeriodGreaterThanOrEqual] 
  /// * [fileSizePeriodLessThanOrEqual] 
  /// * [fileSizePeriodEquals] 
  /// * [fileSizePeriodNotEquals] 
  /// * [fileSizePeriodSpecified] 
  /// * [fileSizePeriodIn] 
  /// * [fileSizePeriodNotIn] 
  /// * [checksumPeriodContains] 
  /// * [checksumPeriodDoesNotContain] 
  /// * [checksumPeriodEquals] 
  /// * [checksumPeriodNotEquals] 
  /// * [checksumPeriodSpecified] 
  /// * [checksumPeriodIn] 
  /// * [checksumPeriodNotIn] 
  /// * [uploadedDatePeriodGreaterThan] 
  /// * [uploadedDatePeriodLessThan] 
  /// * [uploadedDatePeriodGreaterThanOrEqual] 
  /// * [uploadedDatePeriodLessThanOrEqual] 
  /// * [uploadedDatePeriodEquals] 
  /// * [uploadedDatePeriodNotEquals] 
  /// * [uploadedDatePeriodSpecified] 
  /// * [uploadedDatePeriodIn] 
  /// * [uploadedDatePeriodNotIn] 
  /// * [durationSecondsPeriodGreaterThan] 
  /// * [durationSecondsPeriodLessThan] 
  /// * [durationSecondsPeriodGreaterThanOrEqual] 
  /// * [durationSecondsPeriodLessThanOrEqual] 
  /// * [durationSecondsPeriodEquals] 
  /// * [durationSecondsPeriodNotEquals] 
  /// * [durationSecondsPeriodSpecified] 
  /// * [durationSecondsPeriodIn] 
  /// * [durationSecondsPeriodNotIn] 
  /// * [languagePeriodContains] 
  /// * [languagePeriodDoesNotContain] 
  /// * [languagePeriodEquals] 
  /// * [languagePeriodNotEquals] 
  /// * [languagePeriodSpecified] 
  /// * [languagePeriodIn] 
  /// * [languagePeriodNotIn] 
  /// * [deletedPeriodEquals] 
  /// * [deletedPeriodNotEquals] 
  /// * [deletedPeriodSpecified] 
  /// * [deletedPeriodIn] 
  /// * [deletedPeriodNotIn] 
  /// * [updatedDatePeriodGreaterThan] 
  /// * [updatedDatePeriodLessThan] 
  /// * [updatedDatePeriodGreaterThanOrEqual] 
  /// * [updatedDatePeriodLessThanOrEqual] 
  /// * [updatedDatePeriodEquals] 
  /// * [updatedDatePeriodNotEquals] 
  /// * [updatedDatePeriodSpecified] 
  /// * [updatedDatePeriodIn] 
  /// * [updatedDatePeriodNotIn] 
  /// * [deletedDatePeriodGreaterThan] 
  /// * [deletedDatePeriodLessThan] 
  /// * [deletedDatePeriodGreaterThanOrEqual] 
  /// * [deletedDatePeriodLessThanOrEqual] 
  /// * [deletedDatePeriodEquals] 
  /// * [deletedDatePeriodNotEquals] 
  /// * [deletedDatePeriodSpecified] 
  /// * [deletedDatePeriodIn] 
  /// * [deletedDatePeriodNotIn] 
  /// * [ticketIdPeriodGreaterThan] 
  /// * [ticketIdPeriodLessThan] 
  /// * [ticketIdPeriodGreaterThanOrEqual] 
  /// * [ticketIdPeriodLessThanOrEqual] 
  /// * [ticketIdPeriodEquals] 
  /// * [ticketIdPeriodNotEquals] 
  /// * [ticketIdPeriodSpecified] 
  /// * [ticketIdPeriodIn] 
  /// * [ticketIdPeriodNotIn] 
  /// * [wardProposalIdPeriodGreaterThan] 
  /// * [wardProposalIdPeriodLessThan] 
  /// * [wardProposalIdPeriodGreaterThanOrEqual] 
  /// * [wardProposalIdPeriodLessThanOrEqual] 
  /// * [wardProposalIdPeriodEquals] 
  /// * [wardProposalIdPeriodNotEquals] 
  /// * [wardProposalIdPeriodSpecified] 
  /// * [wardProposalIdPeriodIn] 
  /// * [wardProposalIdPeriodNotIn] 
  /// * [milestoneAuditIdPeriodGreaterThan] 
  /// * [milestoneAuditIdPeriodLessThan] 
  /// * [milestoneAuditIdPeriodGreaterThanOrEqual] 
  /// * [milestoneAuditIdPeriodLessThanOrEqual] 
  /// * [milestoneAuditIdPeriodEquals] 
  /// * [milestoneAuditIdPeriodNotEquals] 
  /// * [milestoneAuditIdPeriodSpecified] 
  /// * [milestoneAuditIdPeriodIn] 
  /// * [milestoneAuditIdPeriodNotIn] 
  /// * [uploadedByIdPeriodGreaterThan] 
  /// * [uploadedByIdPeriodLessThan] 
  /// * [uploadedByIdPeriodGreaterThanOrEqual] 
  /// * [uploadedByIdPeriodLessThanOrEqual] 
  /// * [uploadedByIdPeriodEquals] 
  /// * [uploadedByIdPeriodNotEquals] 
  /// * [uploadedByIdPeriodSpecified] 
  /// * [uploadedByIdPeriodIn] 
  /// * [uploadedByIdPeriodNotIn] 
  /// * [distinct] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [int] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<int>> countAttachments({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? attachmentTypePeriodEquals,
    String? attachmentTypePeriodNotEquals,
    bool? attachmentTypePeriodSpecified,
    List<String>? attachmentTypePeriodIn,
    List<String>? attachmentTypePeriodNotIn,
    String? fileNamePeriodContains,
    String? fileNamePeriodDoesNotContain,
    String? fileNamePeriodEquals,
    String? fileNamePeriodNotEquals,
    bool? fileNamePeriodSpecified,
    List<String>? fileNamePeriodIn,
    List<String>? fileNamePeriodNotIn,
    String? filePathPeriodContains,
    String? filePathPeriodDoesNotContain,
    String? filePathPeriodEquals,
    String? filePathPeriodNotEquals,
    bool? filePathPeriodSpecified,
    List<String>? filePathPeriodIn,
    List<String>? filePathPeriodNotIn,
    String? fileTypePeriodContains,
    String? fileTypePeriodDoesNotContain,
    String? fileTypePeriodEquals,
    String? fileTypePeriodNotEquals,
    bool? fileTypePeriodSpecified,
    List<String>? fileTypePeriodIn,
    List<String>? fileTypePeriodNotIn,
    int? fileSizePeriodGreaterThan,
    int? fileSizePeriodLessThan,
    int? fileSizePeriodGreaterThanOrEqual,
    int? fileSizePeriodLessThanOrEqual,
    int? fileSizePeriodEquals,
    int? fileSizePeriodNotEquals,
    bool? fileSizePeriodSpecified,
    List<int>? fileSizePeriodIn,
    List<int>? fileSizePeriodNotIn,
    String? checksumPeriodContains,
    String? checksumPeriodDoesNotContain,
    String? checksumPeriodEquals,
    String? checksumPeriodNotEquals,
    bool? checksumPeriodSpecified,
    List<String>? checksumPeriodIn,
    List<String>? checksumPeriodNotIn,
    DateTime? uploadedDatePeriodGreaterThan,
    DateTime? uploadedDatePeriodLessThan,
    DateTime? uploadedDatePeriodGreaterThanOrEqual,
    DateTime? uploadedDatePeriodLessThanOrEqual,
    DateTime? uploadedDatePeriodEquals,
    DateTime? uploadedDatePeriodNotEquals,
    bool? uploadedDatePeriodSpecified,
    List<DateTime>? uploadedDatePeriodIn,
    List<DateTime>? uploadedDatePeriodNotIn,
    int? durationSecondsPeriodGreaterThan,
    int? durationSecondsPeriodLessThan,
    int? durationSecondsPeriodGreaterThanOrEqual,
    int? durationSecondsPeriodLessThanOrEqual,
    int? durationSecondsPeriodEquals,
    int? durationSecondsPeriodNotEquals,
    bool? durationSecondsPeriodSpecified,
    List<int>? durationSecondsPeriodIn,
    List<int>? durationSecondsPeriodNotIn,
    String? languagePeriodContains,
    String? languagePeriodDoesNotContain,
    String? languagePeriodEquals,
    String? languagePeriodNotEquals,
    bool? languagePeriodSpecified,
    List<String>? languagePeriodIn,
    List<String>? languagePeriodNotIn,
    bool? deletedPeriodEquals,
    bool? deletedPeriodNotEquals,
    bool? deletedPeriodSpecified,
    List<bool>? deletedPeriodIn,
    List<bool>? deletedPeriodNotIn,
    DateTime? updatedDatePeriodGreaterThan,
    DateTime? updatedDatePeriodLessThan,
    DateTime? updatedDatePeriodGreaterThanOrEqual,
    DateTime? updatedDatePeriodLessThanOrEqual,
    DateTime? updatedDatePeriodEquals,
    DateTime? updatedDatePeriodNotEquals,
    bool? updatedDatePeriodSpecified,
    List<DateTime>? updatedDatePeriodIn,
    List<DateTime>? updatedDatePeriodNotIn,
    DateTime? deletedDatePeriodGreaterThan,
    DateTime? deletedDatePeriodLessThan,
    DateTime? deletedDatePeriodGreaterThanOrEqual,
    DateTime? deletedDatePeriodLessThanOrEqual,
    DateTime? deletedDatePeriodEquals,
    DateTime? deletedDatePeriodNotEquals,
    bool? deletedDatePeriodSpecified,
    List<DateTime>? deletedDatePeriodIn,
    List<DateTime>? deletedDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    List<int>? ticketIdPeriodIn,
    List<int>? ticketIdPeriodNotIn,
    int? wardProposalIdPeriodGreaterThan,
    int? wardProposalIdPeriodLessThan,
    int? wardProposalIdPeriodGreaterThanOrEqual,
    int? wardProposalIdPeriodLessThanOrEqual,
    int? wardProposalIdPeriodEquals,
    int? wardProposalIdPeriodNotEquals,
    bool? wardProposalIdPeriodSpecified,
    List<int>? wardProposalIdPeriodIn,
    List<int>? wardProposalIdPeriodNotIn,
    int? milestoneAuditIdPeriodGreaterThan,
    int? milestoneAuditIdPeriodLessThan,
    int? milestoneAuditIdPeriodGreaterThanOrEqual,
    int? milestoneAuditIdPeriodLessThanOrEqual,
    int? milestoneAuditIdPeriodEquals,
    int? milestoneAuditIdPeriodNotEquals,
    bool? milestoneAuditIdPeriodSpecified,
    List<int>? milestoneAuditIdPeriodIn,
    List<int>? milestoneAuditIdPeriodNotIn,
    int? uploadedByIdPeriodGreaterThan,
    int? uploadedByIdPeriodLessThan,
    int? uploadedByIdPeriodGreaterThanOrEqual,
    int? uploadedByIdPeriodLessThanOrEqual,
    int? uploadedByIdPeriodEquals,
    int? uploadedByIdPeriodNotEquals,
    bool? uploadedByIdPeriodSpecified,
    List<int>? uploadedByIdPeriodIn,
    List<int>? uploadedByIdPeriodNotIn,
    bool? distinct,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/attachments/count';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (attachmentTypePeriodEquals != null) r'attachmentType.equals': attachmentTypePeriodEquals,
      if (attachmentTypePeriodNotEquals != null) r'attachmentType.notEquals': attachmentTypePeriodNotEquals,
      if (attachmentTypePeriodSpecified != null) r'attachmentType.specified': attachmentTypePeriodSpecified,
      if (attachmentTypePeriodIn != null) r'attachmentType.in': attachmentTypePeriodIn,
      if (attachmentTypePeriodNotIn != null) r'attachmentType.notIn': attachmentTypePeriodNotIn,
      if (fileNamePeriodContains != null) r'fileName.contains': fileNamePeriodContains,
      if (fileNamePeriodDoesNotContain != null) r'fileName.doesNotContain': fileNamePeriodDoesNotContain,
      if (fileNamePeriodEquals != null) r'fileName.equals': fileNamePeriodEquals,
      if (fileNamePeriodNotEquals != null) r'fileName.notEquals': fileNamePeriodNotEquals,
      if (fileNamePeriodSpecified != null) r'fileName.specified': fileNamePeriodSpecified,
      if (fileNamePeriodIn != null) r'fileName.in': fileNamePeriodIn,
      if (fileNamePeriodNotIn != null) r'fileName.notIn': fileNamePeriodNotIn,
      if (filePathPeriodContains != null) r'filePath.contains': filePathPeriodContains,
      if (filePathPeriodDoesNotContain != null) r'filePath.doesNotContain': filePathPeriodDoesNotContain,
      if (filePathPeriodEquals != null) r'filePath.equals': filePathPeriodEquals,
      if (filePathPeriodNotEquals != null) r'filePath.notEquals': filePathPeriodNotEquals,
      if (filePathPeriodSpecified != null) r'filePath.specified': filePathPeriodSpecified,
      if (filePathPeriodIn != null) r'filePath.in': filePathPeriodIn,
      if (filePathPeriodNotIn != null) r'filePath.notIn': filePathPeriodNotIn,
      if (fileTypePeriodContains != null) r'fileType.contains': fileTypePeriodContains,
      if (fileTypePeriodDoesNotContain != null) r'fileType.doesNotContain': fileTypePeriodDoesNotContain,
      if (fileTypePeriodEquals != null) r'fileType.equals': fileTypePeriodEquals,
      if (fileTypePeriodNotEquals != null) r'fileType.notEquals': fileTypePeriodNotEquals,
      if (fileTypePeriodSpecified != null) r'fileType.specified': fileTypePeriodSpecified,
      if (fileTypePeriodIn != null) r'fileType.in': fileTypePeriodIn,
      if (fileTypePeriodNotIn != null) r'fileType.notIn': fileTypePeriodNotIn,
      if (fileSizePeriodGreaterThan != null) r'fileSize.greaterThan': fileSizePeriodGreaterThan,
      if (fileSizePeriodLessThan != null) r'fileSize.lessThan': fileSizePeriodLessThan,
      if (fileSizePeriodGreaterThanOrEqual != null) r'fileSize.greaterThanOrEqual': fileSizePeriodGreaterThanOrEqual,
      if (fileSizePeriodLessThanOrEqual != null) r'fileSize.lessThanOrEqual': fileSizePeriodLessThanOrEqual,
      if (fileSizePeriodEquals != null) r'fileSize.equals': fileSizePeriodEquals,
      if (fileSizePeriodNotEquals != null) r'fileSize.notEquals': fileSizePeriodNotEquals,
      if (fileSizePeriodSpecified != null) r'fileSize.specified': fileSizePeriodSpecified,
      if (fileSizePeriodIn != null) r'fileSize.in': fileSizePeriodIn,
      if (fileSizePeriodNotIn != null) r'fileSize.notIn': fileSizePeriodNotIn,
      if (checksumPeriodContains != null) r'checksum.contains': checksumPeriodContains,
      if (checksumPeriodDoesNotContain != null) r'checksum.doesNotContain': checksumPeriodDoesNotContain,
      if (checksumPeriodEquals != null) r'checksum.equals': checksumPeriodEquals,
      if (checksumPeriodNotEquals != null) r'checksum.notEquals': checksumPeriodNotEquals,
      if (checksumPeriodSpecified != null) r'checksum.specified': checksumPeriodSpecified,
      if (checksumPeriodIn != null) r'checksum.in': checksumPeriodIn,
      if (checksumPeriodNotIn != null) r'checksum.notIn': checksumPeriodNotIn,
      if (uploadedDatePeriodGreaterThan != null) r'uploadedDate.greaterThan': uploadedDatePeriodGreaterThan,
      if (uploadedDatePeriodLessThan != null) r'uploadedDate.lessThan': uploadedDatePeriodLessThan,
      if (uploadedDatePeriodGreaterThanOrEqual != null) r'uploadedDate.greaterThanOrEqual': uploadedDatePeriodGreaterThanOrEqual,
      if (uploadedDatePeriodLessThanOrEqual != null) r'uploadedDate.lessThanOrEqual': uploadedDatePeriodLessThanOrEqual,
      if (uploadedDatePeriodEquals != null) r'uploadedDate.equals': uploadedDatePeriodEquals,
      if (uploadedDatePeriodNotEquals != null) r'uploadedDate.notEquals': uploadedDatePeriodNotEquals,
      if (uploadedDatePeriodSpecified != null) r'uploadedDate.specified': uploadedDatePeriodSpecified,
      if (uploadedDatePeriodIn != null) r'uploadedDate.in': uploadedDatePeriodIn,
      if (uploadedDatePeriodNotIn != null) r'uploadedDate.notIn': uploadedDatePeriodNotIn,
      if (durationSecondsPeriodGreaterThan != null) r'durationSeconds.greaterThan': durationSecondsPeriodGreaterThan,
      if (durationSecondsPeriodLessThan != null) r'durationSeconds.lessThan': durationSecondsPeriodLessThan,
      if (durationSecondsPeriodGreaterThanOrEqual != null) r'durationSeconds.greaterThanOrEqual': durationSecondsPeriodGreaterThanOrEqual,
      if (durationSecondsPeriodLessThanOrEqual != null) r'durationSeconds.lessThanOrEqual': durationSecondsPeriodLessThanOrEqual,
      if (durationSecondsPeriodEquals != null) r'durationSeconds.equals': durationSecondsPeriodEquals,
      if (durationSecondsPeriodNotEquals != null) r'durationSeconds.notEquals': durationSecondsPeriodNotEquals,
      if (durationSecondsPeriodSpecified != null) r'durationSeconds.specified': durationSecondsPeriodSpecified,
      if (durationSecondsPeriodIn != null) r'durationSeconds.in': durationSecondsPeriodIn,
      if (durationSecondsPeriodNotIn != null) r'durationSeconds.notIn': durationSecondsPeriodNotIn,
      if (languagePeriodContains != null) r'language.contains': languagePeriodContains,
      if (languagePeriodDoesNotContain != null) r'language.doesNotContain': languagePeriodDoesNotContain,
      if (languagePeriodEquals != null) r'language.equals': languagePeriodEquals,
      if (languagePeriodNotEquals != null) r'language.notEquals': languagePeriodNotEquals,
      if (languagePeriodSpecified != null) r'language.specified': languagePeriodSpecified,
      if (languagePeriodIn != null) r'language.in': languagePeriodIn,
      if (languagePeriodNotIn != null) r'language.notIn': languagePeriodNotIn,
      if (deletedPeriodEquals != null) r'deleted.equals': deletedPeriodEquals,
      if (deletedPeriodNotEquals != null) r'deleted.notEquals': deletedPeriodNotEquals,
      if (deletedPeriodSpecified != null) r'deleted.specified': deletedPeriodSpecified,
      if (deletedPeriodIn != null) r'deleted.in': deletedPeriodIn,
      if (deletedPeriodNotIn != null) r'deleted.notIn': deletedPeriodNotIn,
      if (updatedDatePeriodGreaterThan != null) r'updatedDate.greaterThan': updatedDatePeriodGreaterThan,
      if (updatedDatePeriodLessThan != null) r'updatedDate.lessThan': updatedDatePeriodLessThan,
      if (updatedDatePeriodGreaterThanOrEqual != null) r'updatedDate.greaterThanOrEqual': updatedDatePeriodGreaterThanOrEqual,
      if (updatedDatePeriodLessThanOrEqual != null) r'updatedDate.lessThanOrEqual': updatedDatePeriodLessThanOrEqual,
      if (updatedDatePeriodEquals != null) r'updatedDate.equals': updatedDatePeriodEquals,
      if (updatedDatePeriodNotEquals != null) r'updatedDate.notEquals': updatedDatePeriodNotEquals,
      if (updatedDatePeriodSpecified != null) r'updatedDate.specified': updatedDatePeriodSpecified,
      if (updatedDatePeriodIn != null) r'updatedDate.in': updatedDatePeriodIn,
      if (updatedDatePeriodNotIn != null) r'updatedDate.notIn': updatedDatePeriodNotIn,
      if (deletedDatePeriodGreaterThan != null) r'deletedDate.greaterThan': deletedDatePeriodGreaterThan,
      if (deletedDatePeriodLessThan != null) r'deletedDate.lessThan': deletedDatePeriodLessThan,
      if (deletedDatePeriodGreaterThanOrEqual != null) r'deletedDate.greaterThanOrEqual': deletedDatePeriodGreaterThanOrEqual,
      if (deletedDatePeriodLessThanOrEqual != null) r'deletedDate.lessThanOrEqual': deletedDatePeriodLessThanOrEqual,
      if (deletedDatePeriodEquals != null) r'deletedDate.equals': deletedDatePeriodEquals,
      if (deletedDatePeriodNotEquals != null) r'deletedDate.notEquals': deletedDatePeriodNotEquals,
      if (deletedDatePeriodSpecified != null) r'deletedDate.specified': deletedDatePeriodSpecified,
      if (deletedDatePeriodIn != null) r'deletedDate.in': deletedDatePeriodIn,
      if (deletedDatePeriodNotIn != null) r'deletedDate.notIn': deletedDatePeriodNotIn,
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': ticketIdPeriodGreaterThan,
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': ticketIdPeriodLessThan,
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': ticketIdPeriodGreaterThanOrEqual,
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': ticketIdPeriodLessThanOrEqual,
      if (ticketIdPeriodEquals != null) r'ticketId.equals': ticketIdPeriodEquals,
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': ticketIdPeriodNotEquals,
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': ticketIdPeriodSpecified,
      if (ticketIdPeriodIn != null) r'ticketId.in': ticketIdPeriodIn,
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': ticketIdPeriodNotIn,
      if (wardProposalIdPeriodGreaterThan != null) r'wardProposalId.greaterThan': wardProposalIdPeriodGreaterThan,
      if (wardProposalIdPeriodLessThan != null) r'wardProposalId.lessThan': wardProposalIdPeriodLessThan,
      if (wardProposalIdPeriodGreaterThanOrEqual != null) r'wardProposalId.greaterThanOrEqual': wardProposalIdPeriodGreaterThanOrEqual,
      if (wardProposalIdPeriodLessThanOrEqual != null) r'wardProposalId.lessThanOrEqual': wardProposalIdPeriodLessThanOrEqual,
      if (wardProposalIdPeriodEquals != null) r'wardProposalId.equals': wardProposalIdPeriodEquals,
      if (wardProposalIdPeriodNotEquals != null) r'wardProposalId.notEquals': wardProposalIdPeriodNotEquals,
      if (wardProposalIdPeriodSpecified != null) r'wardProposalId.specified': wardProposalIdPeriodSpecified,
      if (wardProposalIdPeriodIn != null) r'wardProposalId.in': wardProposalIdPeriodIn,
      if (wardProposalIdPeriodNotIn != null) r'wardProposalId.notIn': wardProposalIdPeriodNotIn,
      if (milestoneAuditIdPeriodGreaterThan != null) r'milestoneAuditId.greaterThan': milestoneAuditIdPeriodGreaterThan,
      if (milestoneAuditIdPeriodLessThan != null) r'milestoneAuditId.lessThan': milestoneAuditIdPeriodLessThan,
      if (milestoneAuditIdPeriodGreaterThanOrEqual != null) r'milestoneAuditId.greaterThanOrEqual': milestoneAuditIdPeriodGreaterThanOrEqual,
      if (milestoneAuditIdPeriodLessThanOrEqual != null) r'milestoneAuditId.lessThanOrEqual': milestoneAuditIdPeriodLessThanOrEqual,
      if (milestoneAuditIdPeriodEquals != null) r'milestoneAuditId.equals': milestoneAuditIdPeriodEquals,
      if (milestoneAuditIdPeriodNotEquals != null) r'milestoneAuditId.notEquals': milestoneAuditIdPeriodNotEquals,
      if (milestoneAuditIdPeriodSpecified != null) r'milestoneAuditId.specified': milestoneAuditIdPeriodSpecified,
      if (milestoneAuditIdPeriodIn != null) r'milestoneAuditId.in': milestoneAuditIdPeriodIn,
      if (milestoneAuditIdPeriodNotIn != null) r'milestoneAuditId.notIn': milestoneAuditIdPeriodNotIn,
      if (uploadedByIdPeriodGreaterThan != null) r'uploadedById.greaterThan': uploadedByIdPeriodGreaterThan,
      if (uploadedByIdPeriodLessThan != null) r'uploadedById.lessThan': uploadedByIdPeriodLessThan,
      if (uploadedByIdPeriodGreaterThanOrEqual != null) r'uploadedById.greaterThanOrEqual': uploadedByIdPeriodGreaterThanOrEqual,
      if (uploadedByIdPeriodLessThanOrEqual != null) r'uploadedById.lessThanOrEqual': uploadedByIdPeriodLessThanOrEqual,
      if (uploadedByIdPeriodEquals != null) r'uploadedById.equals': uploadedByIdPeriodEquals,
      if (uploadedByIdPeriodNotEquals != null) r'uploadedById.notEquals': uploadedByIdPeriodNotEquals,
      if (uploadedByIdPeriodSpecified != null) r'uploadedById.specified': uploadedByIdPeriodSpecified,
      if (uploadedByIdPeriodIn != null) r'uploadedById.in': uploadedByIdPeriodIn,
      if (uploadedByIdPeriodNotIn != null) r'uploadedById.notIn': uploadedByIdPeriodNotIn,
      if (distinct != null) r'distinct': distinct,
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    int? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<int, int>(rawData, 'int', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<int>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// createAttachment
  /// 
  ///
  /// Parameters:
  /// * [attachmentDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AttachmentDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AttachmentDTO>> createAttachment({ 
    required AttachmentDTO attachmentDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/attachments';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(attachmentDTO);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AttachmentDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<AttachmentDTO, AttachmentDTO>(rawData, 'AttachmentDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AttachmentDTO>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// deleteAttachment
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> deleteAttachment({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/attachments/{id}'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'DELETE',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return _response;
  }

  /// getAllAttachments
  /// 
  ///
  /// Parameters:
  /// * [idPeriodGreaterThan] 
  /// * [idPeriodLessThan] 
  /// * [idPeriodGreaterThanOrEqual] 
  /// * [idPeriodLessThanOrEqual] 
  /// * [idPeriodEquals] 
  /// * [idPeriodNotEquals] 
  /// * [idPeriodSpecified] 
  /// * [idPeriodIn] 
  /// * [idPeriodNotIn] 
  /// * [attachmentTypePeriodEquals] 
  /// * [attachmentTypePeriodNotEquals] 
  /// * [attachmentTypePeriodSpecified] 
  /// * [attachmentTypePeriodIn] 
  /// * [attachmentTypePeriodNotIn] 
  /// * [fileNamePeriodContains] 
  /// * [fileNamePeriodDoesNotContain] 
  /// * [fileNamePeriodEquals] 
  /// * [fileNamePeriodNotEquals] 
  /// * [fileNamePeriodSpecified] 
  /// * [fileNamePeriodIn] 
  /// * [fileNamePeriodNotIn] 
  /// * [filePathPeriodContains] 
  /// * [filePathPeriodDoesNotContain] 
  /// * [filePathPeriodEquals] 
  /// * [filePathPeriodNotEquals] 
  /// * [filePathPeriodSpecified] 
  /// * [filePathPeriodIn] 
  /// * [filePathPeriodNotIn] 
  /// * [fileTypePeriodContains] 
  /// * [fileTypePeriodDoesNotContain] 
  /// * [fileTypePeriodEquals] 
  /// * [fileTypePeriodNotEquals] 
  /// * [fileTypePeriodSpecified] 
  /// * [fileTypePeriodIn] 
  /// * [fileTypePeriodNotIn] 
  /// * [fileSizePeriodGreaterThan] 
  /// * [fileSizePeriodLessThan] 
  /// * [fileSizePeriodGreaterThanOrEqual] 
  /// * [fileSizePeriodLessThanOrEqual] 
  /// * [fileSizePeriodEquals] 
  /// * [fileSizePeriodNotEquals] 
  /// * [fileSizePeriodSpecified] 
  /// * [fileSizePeriodIn] 
  /// * [fileSizePeriodNotIn] 
  /// * [checksumPeriodContains] 
  /// * [checksumPeriodDoesNotContain] 
  /// * [checksumPeriodEquals] 
  /// * [checksumPeriodNotEquals] 
  /// * [checksumPeriodSpecified] 
  /// * [checksumPeriodIn] 
  /// * [checksumPeriodNotIn] 
  /// * [uploadedDatePeriodGreaterThan] 
  /// * [uploadedDatePeriodLessThan] 
  /// * [uploadedDatePeriodGreaterThanOrEqual] 
  /// * [uploadedDatePeriodLessThanOrEqual] 
  /// * [uploadedDatePeriodEquals] 
  /// * [uploadedDatePeriodNotEquals] 
  /// * [uploadedDatePeriodSpecified] 
  /// * [uploadedDatePeriodIn] 
  /// * [uploadedDatePeriodNotIn] 
  /// * [durationSecondsPeriodGreaterThan] 
  /// * [durationSecondsPeriodLessThan] 
  /// * [durationSecondsPeriodGreaterThanOrEqual] 
  /// * [durationSecondsPeriodLessThanOrEqual] 
  /// * [durationSecondsPeriodEquals] 
  /// * [durationSecondsPeriodNotEquals] 
  /// * [durationSecondsPeriodSpecified] 
  /// * [durationSecondsPeriodIn] 
  /// * [durationSecondsPeriodNotIn] 
  /// * [languagePeriodContains] 
  /// * [languagePeriodDoesNotContain] 
  /// * [languagePeriodEquals] 
  /// * [languagePeriodNotEquals] 
  /// * [languagePeriodSpecified] 
  /// * [languagePeriodIn] 
  /// * [languagePeriodNotIn] 
  /// * [deletedPeriodEquals] 
  /// * [deletedPeriodNotEquals] 
  /// * [deletedPeriodSpecified] 
  /// * [deletedPeriodIn] 
  /// * [deletedPeriodNotIn] 
  /// * [updatedDatePeriodGreaterThan] 
  /// * [updatedDatePeriodLessThan] 
  /// * [updatedDatePeriodGreaterThanOrEqual] 
  /// * [updatedDatePeriodLessThanOrEqual] 
  /// * [updatedDatePeriodEquals] 
  /// * [updatedDatePeriodNotEquals] 
  /// * [updatedDatePeriodSpecified] 
  /// * [updatedDatePeriodIn] 
  /// * [updatedDatePeriodNotIn] 
  /// * [deletedDatePeriodGreaterThan] 
  /// * [deletedDatePeriodLessThan] 
  /// * [deletedDatePeriodGreaterThanOrEqual] 
  /// * [deletedDatePeriodLessThanOrEqual] 
  /// * [deletedDatePeriodEquals] 
  /// * [deletedDatePeriodNotEquals] 
  /// * [deletedDatePeriodSpecified] 
  /// * [deletedDatePeriodIn] 
  /// * [deletedDatePeriodNotIn] 
  /// * [ticketIdPeriodGreaterThan] 
  /// * [ticketIdPeriodLessThan] 
  /// * [ticketIdPeriodGreaterThanOrEqual] 
  /// * [ticketIdPeriodLessThanOrEqual] 
  /// * [ticketIdPeriodEquals] 
  /// * [ticketIdPeriodNotEquals] 
  /// * [ticketIdPeriodSpecified] 
  /// * [ticketIdPeriodIn] 
  /// * [ticketIdPeriodNotIn] 
  /// * [wardProposalIdPeriodGreaterThan] 
  /// * [wardProposalIdPeriodLessThan] 
  /// * [wardProposalIdPeriodGreaterThanOrEqual] 
  /// * [wardProposalIdPeriodLessThanOrEqual] 
  /// * [wardProposalIdPeriodEquals] 
  /// * [wardProposalIdPeriodNotEquals] 
  /// * [wardProposalIdPeriodSpecified] 
  /// * [wardProposalIdPeriodIn] 
  /// * [wardProposalIdPeriodNotIn] 
  /// * [milestoneAuditIdPeriodGreaterThan] 
  /// * [milestoneAuditIdPeriodLessThan] 
  /// * [milestoneAuditIdPeriodGreaterThanOrEqual] 
  /// * [milestoneAuditIdPeriodLessThanOrEqual] 
  /// * [milestoneAuditIdPeriodEquals] 
  /// * [milestoneAuditIdPeriodNotEquals] 
  /// * [milestoneAuditIdPeriodSpecified] 
  /// * [milestoneAuditIdPeriodIn] 
  /// * [milestoneAuditIdPeriodNotIn] 
  /// * [uploadedByIdPeriodGreaterThan] 
  /// * [uploadedByIdPeriodLessThan] 
  /// * [uploadedByIdPeriodGreaterThanOrEqual] 
  /// * [uploadedByIdPeriodLessThanOrEqual] 
  /// * [uploadedByIdPeriodEquals] 
  /// * [uploadedByIdPeriodNotEquals] 
  /// * [uploadedByIdPeriodSpecified] 
  /// * [uploadedByIdPeriodIn] 
  /// * [uploadedByIdPeriodNotIn] 
  /// * [distinct] 
  /// * [page] - Zero-based page index (0..N)
  /// * [size] - The size of the page to be returned
  /// * [sort] - Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [List<AttachmentDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<AttachmentDTO>>> getAllAttachments({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? attachmentTypePeriodEquals,
    String? attachmentTypePeriodNotEquals,
    bool? attachmentTypePeriodSpecified,
    List<String>? attachmentTypePeriodIn,
    List<String>? attachmentTypePeriodNotIn,
    String? fileNamePeriodContains,
    String? fileNamePeriodDoesNotContain,
    String? fileNamePeriodEquals,
    String? fileNamePeriodNotEquals,
    bool? fileNamePeriodSpecified,
    List<String>? fileNamePeriodIn,
    List<String>? fileNamePeriodNotIn,
    String? filePathPeriodContains,
    String? filePathPeriodDoesNotContain,
    String? filePathPeriodEquals,
    String? filePathPeriodNotEquals,
    bool? filePathPeriodSpecified,
    List<String>? filePathPeriodIn,
    List<String>? filePathPeriodNotIn,
    String? fileTypePeriodContains,
    String? fileTypePeriodDoesNotContain,
    String? fileTypePeriodEquals,
    String? fileTypePeriodNotEquals,
    bool? fileTypePeriodSpecified,
    List<String>? fileTypePeriodIn,
    List<String>? fileTypePeriodNotIn,
    int? fileSizePeriodGreaterThan,
    int? fileSizePeriodLessThan,
    int? fileSizePeriodGreaterThanOrEqual,
    int? fileSizePeriodLessThanOrEqual,
    int? fileSizePeriodEquals,
    int? fileSizePeriodNotEquals,
    bool? fileSizePeriodSpecified,
    List<int>? fileSizePeriodIn,
    List<int>? fileSizePeriodNotIn,
    String? checksumPeriodContains,
    String? checksumPeriodDoesNotContain,
    String? checksumPeriodEquals,
    String? checksumPeriodNotEquals,
    bool? checksumPeriodSpecified,
    List<String>? checksumPeriodIn,
    List<String>? checksumPeriodNotIn,
    DateTime? uploadedDatePeriodGreaterThan,
    DateTime? uploadedDatePeriodLessThan,
    DateTime? uploadedDatePeriodGreaterThanOrEqual,
    DateTime? uploadedDatePeriodLessThanOrEqual,
    DateTime? uploadedDatePeriodEquals,
    DateTime? uploadedDatePeriodNotEquals,
    bool? uploadedDatePeriodSpecified,
    List<DateTime>? uploadedDatePeriodIn,
    List<DateTime>? uploadedDatePeriodNotIn,
    int? durationSecondsPeriodGreaterThan,
    int? durationSecondsPeriodLessThan,
    int? durationSecondsPeriodGreaterThanOrEqual,
    int? durationSecondsPeriodLessThanOrEqual,
    int? durationSecondsPeriodEquals,
    int? durationSecondsPeriodNotEquals,
    bool? durationSecondsPeriodSpecified,
    List<int>? durationSecondsPeriodIn,
    List<int>? durationSecondsPeriodNotIn,
    String? languagePeriodContains,
    String? languagePeriodDoesNotContain,
    String? languagePeriodEquals,
    String? languagePeriodNotEquals,
    bool? languagePeriodSpecified,
    List<String>? languagePeriodIn,
    List<String>? languagePeriodNotIn,
    bool? deletedPeriodEquals,
    bool? deletedPeriodNotEquals,
    bool? deletedPeriodSpecified,
    List<bool>? deletedPeriodIn,
    List<bool>? deletedPeriodNotIn,
    DateTime? updatedDatePeriodGreaterThan,
    DateTime? updatedDatePeriodLessThan,
    DateTime? updatedDatePeriodGreaterThanOrEqual,
    DateTime? updatedDatePeriodLessThanOrEqual,
    DateTime? updatedDatePeriodEquals,
    DateTime? updatedDatePeriodNotEquals,
    bool? updatedDatePeriodSpecified,
    List<DateTime>? updatedDatePeriodIn,
    List<DateTime>? updatedDatePeriodNotIn,
    DateTime? deletedDatePeriodGreaterThan,
    DateTime? deletedDatePeriodLessThan,
    DateTime? deletedDatePeriodGreaterThanOrEqual,
    DateTime? deletedDatePeriodLessThanOrEqual,
    DateTime? deletedDatePeriodEquals,
    DateTime? deletedDatePeriodNotEquals,
    bool? deletedDatePeriodSpecified,
    List<DateTime>? deletedDatePeriodIn,
    List<DateTime>? deletedDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    List<int>? ticketIdPeriodIn,
    List<int>? ticketIdPeriodNotIn,
    int? wardProposalIdPeriodGreaterThan,
    int? wardProposalIdPeriodLessThan,
    int? wardProposalIdPeriodGreaterThanOrEqual,
    int? wardProposalIdPeriodLessThanOrEqual,
    int? wardProposalIdPeriodEquals,
    int? wardProposalIdPeriodNotEquals,
    bool? wardProposalIdPeriodSpecified,
    List<int>? wardProposalIdPeriodIn,
    List<int>? wardProposalIdPeriodNotIn,
    int? milestoneAuditIdPeriodGreaterThan,
    int? milestoneAuditIdPeriodLessThan,
    int? milestoneAuditIdPeriodGreaterThanOrEqual,
    int? milestoneAuditIdPeriodLessThanOrEqual,
    int? milestoneAuditIdPeriodEquals,
    int? milestoneAuditIdPeriodNotEquals,
    bool? milestoneAuditIdPeriodSpecified,
    List<int>? milestoneAuditIdPeriodIn,
    List<int>? milestoneAuditIdPeriodNotIn,
    int? uploadedByIdPeriodGreaterThan,
    int? uploadedByIdPeriodLessThan,
    int? uploadedByIdPeriodGreaterThanOrEqual,
    int? uploadedByIdPeriodLessThanOrEqual,
    int? uploadedByIdPeriodEquals,
    int? uploadedByIdPeriodNotEquals,
    bool? uploadedByIdPeriodSpecified,
    List<int>? uploadedByIdPeriodIn,
    List<int>? uploadedByIdPeriodNotIn,
    bool? distinct,
    int? page = 0,
    int? size = 20,
    List<String>? sort,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/attachments';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (attachmentTypePeriodEquals != null) r'attachmentType.equals': attachmentTypePeriodEquals,
      if (attachmentTypePeriodNotEquals != null) r'attachmentType.notEquals': attachmentTypePeriodNotEquals,
      if (attachmentTypePeriodSpecified != null) r'attachmentType.specified': attachmentTypePeriodSpecified,
      if (attachmentTypePeriodIn != null) r'attachmentType.in': attachmentTypePeriodIn,
      if (attachmentTypePeriodNotIn != null) r'attachmentType.notIn': attachmentTypePeriodNotIn,
      if (fileNamePeriodContains != null) r'fileName.contains': fileNamePeriodContains,
      if (fileNamePeriodDoesNotContain != null) r'fileName.doesNotContain': fileNamePeriodDoesNotContain,
      if (fileNamePeriodEquals != null) r'fileName.equals': fileNamePeriodEquals,
      if (fileNamePeriodNotEquals != null) r'fileName.notEquals': fileNamePeriodNotEquals,
      if (fileNamePeriodSpecified != null) r'fileName.specified': fileNamePeriodSpecified,
      if (fileNamePeriodIn != null) r'fileName.in': fileNamePeriodIn,
      if (fileNamePeriodNotIn != null) r'fileName.notIn': fileNamePeriodNotIn,
      if (filePathPeriodContains != null) r'filePath.contains': filePathPeriodContains,
      if (filePathPeriodDoesNotContain != null) r'filePath.doesNotContain': filePathPeriodDoesNotContain,
      if (filePathPeriodEquals != null) r'filePath.equals': filePathPeriodEquals,
      if (filePathPeriodNotEquals != null) r'filePath.notEquals': filePathPeriodNotEquals,
      if (filePathPeriodSpecified != null) r'filePath.specified': filePathPeriodSpecified,
      if (filePathPeriodIn != null) r'filePath.in': filePathPeriodIn,
      if (filePathPeriodNotIn != null) r'filePath.notIn': filePathPeriodNotIn,
      if (fileTypePeriodContains != null) r'fileType.contains': fileTypePeriodContains,
      if (fileTypePeriodDoesNotContain != null) r'fileType.doesNotContain': fileTypePeriodDoesNotContain,
      if (fileTypePeriodEquals != null) r'fileType.equals': fileTypePeriodEquals,
      if (fileTypePeriodNotEquals != null) r'fileType.notEquals': fileTypePeriodNotEquals,
      if (fileTypePeriodSpecified != null) r'fileType.specified': fileTypePeriodSpecified,
      if (fileTypePeriodIn != null) r'fileType.in': fileTypePeriodIn,
      if (fileTypePeriodNotIn != null) r'fileType.notIn': fileTypePeriodNotIn,
      if (fileSizePeriodGreaterThan != null) r'fileSize.greaterThan': fileSizePeriodGreaterThan,
      if (fileSizePeriodLessThan != null) r'fileSize.lessThan': fileSizePeriodLessThan,
      if (fileSizePeriodGreaterThanOrEqual != null) r'fileSize.greaterThanOrEqual': fileSizePeriodGreaterThanOrEqual,
      if (fileSizePeriodLessThanOrEqual != null) r'fileSize.lessThanOrEqual': fileSizePeriodLessThanOrEqual,
      if (fileSizePeriodEquals != null) r'fileSize.equals': fileSizePeriodEquals,
      if (fileSizePeriodNotEquals != null) r'fileSize.notEquals': fileSizePeriodNotEquals,
      if (fileSizePeriodSpecified != null) r'fileSize.specified': fileSizePeriodSpecified,
      if (fileSizePeriodIn != null) r'fileSize.in': fileSizePeriodIn,
      if (fileSizePeriodNotIn != null) r'fileSize.notIn': fileSizePeriodNotIn,
      if (checksumPeriodContains != null) r'checksum.contains': checksumPeriodContains,
      if (checksumPeriodDoesNotContain != null) r'checksum.doesNotContain': checksumPeriodDoesNotContain,
      if (checksumPeriodEquals != null) r'checksum.equals': checksumPeriodEquals,
      if (checksumPeriodNotEquals != null) r'checksum.notEquals': checksumPeriodNotEquals,
      if (checksumPeriodSpecified != null) r'checksum.specified': checksumPeriodSpecified,
      if (checksumPeriodIn != null) r'checksum.in': checksumPeriodIn,
      if (checksumPeriodNotIn != null) r'checksum.notIn': checksumPeriodNotIn,
      if (uploadedDatePeriodGreaterThan != null) r'uploadedDate.greaterThan': uploadedDatePeriodGreaterThan,
      if (uploadedDatePeriodLessThan != null) r'uploadedDate.lessThan': uploadedDatePeriodLessThan,
      if (uploadedDatePeriodGreaterThanOrEqual != null) r'uploadedDate.greaterThanOrEqual': uploadedDatePeriodGreaterThanOrEqual,
      if (uploadedDatePeriodLessThanOrEqual != null) r'uploadedDate.lessThanOrEqual': uploadedDatePeriodLessThanOrEqual,
      if (uploadedDatePeriodEquals != null) r'uploadedDate.equals': uploadedDatePeriodEquals,
      if (uploadedDatePeriodNotEquals != null) r'uploadedDate.notEquals': uploadedDatePeriodNotEquals,
      if (uploadedDatePeriodSpecified != null) r'uploadedDate.specified': uploadedDatePeriodSpecified,
      if (uploadedDatePeriodIn != null) r'uploadedDate.in': uploadedDatePeriodIn,
      if (uploadedDatePeriodNotIn != null) r'uploadedDate.notIn': uploadedDatePeriodNotIn,
      if (durationSecondsPeriodGreaterThan != null) r'durationSeconds.greaterThan': durationSecondsPeriodGreaterThan,
      if (durationSecondsPeriodLessThan != null) r'durationSeconds.lessThan': durationSecondsPeriodLessThan,
      if (durationSecondsPeriodGreaterThanOrEqual != null) r'durationSeconds.greaterThanOrEqual': durationSecondsPeriodGreaterThanOrEqual,
      if (durationSecondsPeriodLessThanOrEqual != null) r'durationSeconds.lessThanOrEqual': durationSecondsPeriodLessThanOrEqual,
      if (durationSecondsPeriodEquals != null) r'durationSeconds.equals': durationSecondsPeriodEquals,
      if (durationSecondsPeriodNotEquals != null) r'durationSeconds.notEquals': durationSecondsPeriodNotEquals,
      if (durationSecondsPeriodSpecified != null) r'durationSeconds.specified': durationSecondsPeriodSpecified,
      if (durationSecondsPeriodIn != null) r'durationSeconds.in': durationSecondsPeriodIn,
      if (durationSecondsPeriodNotIn != null) r'durationSeconds.notIn': durationSecondsPeriodNotIn,
      if (languagePeriodContains != null) r'language.contains': languagePeriodContains,
      if (languagePeriodDoesNotContain != null) r'language.doesNotContain': languagePeriodDoesNotContain,
      if (languagePeriodEquals != null) r'language.equals': languagePeriodEquals,
      if (languagePeriodNotEquals != null) r'language.notEquals': languagePeriodNotEquals,
      if (languagePeriodSpecified != null) r'language.specified': languagePeriodSpecified,
      if (languagePeriodIn != null) r'language.in': languagePeriodIn,
      if (languagePeriodNotIn != null) r'language.notIn': languagePeriodNotIn,
      if (deletedPeriodEquals != null) r'deleted.equals': deletedPeriodEquals,
      if (deletedPeriodNotEquals != null) r'deleted.notEquals': deletedPeriodNotEquals,
      if (deletedPeriodSpecified != null) r'deleted.specified': deletedPeriodSpecified,
      if (deletedPeriodIn != null) r'deleted.in': deletedPeriodIn,
      if (deletedPeriodNotIn != null) r'deleted.notIn': deletedPeriodNotIn,
      if (updatedDatePeriodGreaterThan != null) r'updatedDate.greaterThan': updatedDatePeriodGreaterThan,
      if (updatedDatePeriodLessThan != null) r'updatedDate.lessThan': updatedDatePeriodLessThan,
      if (updatedDatePeriodGreaterThanOrEqual != null) r'updatedDate.greaterThanOrEqual': updatedDatePeriodGreaterThanOrEqual,
      if (updatedDatePeriodLessThanOrEqual != null) r'updatedDate.lessThanOrEqual': updatedDatePeriodLessThanOrEqual,
      if (updatedDatePeriodEquals != null) r'updatedDate.equals': updatedDatePeriodEquals,
      if (updatedDatePeriodNotEquals != null) r'updatedDate.notEquals': updatedDatePeriodNotEquals,
      if (updatedDatePeriodSpecified != null) r'updatedDate.specified': updatedDatePeriodSpecified,
      if (updatedDatePeriodIn != null) r'updatedDate.in': updatedDatePeriodIn,
      if (updatedDatePeriodNotIn != null) r'updatedDate.notIn': updatedDatePeriodNotIn,
      if (deletedDatePeriodGreaterThan != null) r'deletedDate.greaterThan': deletedDatePeriodGreaterThan,
      if (deletedDatePeriodLessThan != null) r'deletedDate.lessThan': deletedDatePeriodLessThan,
      if (deletedDatePeriodGreaterThanOrEqual != null) r'deletedDate.greaterThanOrEqual': deletedDatePeriodGreaterThanOrEqual,
      if (deletedDatePeriodLessThanOrEqual != null) r'deletedDate.lessThanOrEqual': deletedDatePeriodLessThanOrEqual,
      if (deletedDatePeriodEquals != null) r'deletedDate.equals': deletedDatePeriodEquals,
      if (deletedDatePeriodNotEquals != null) r'deletedDate.notEquals': deletedDatePeriodNotEquals,
      if (deletedDatePeriodSpecified != null) r'deletedDate.specified': deletedDatePeriodSpecified,
      if (deletedDatePeriodIn != null) r'deletedDate.in': deletedDatePeriodIn,
      if (deletedDatePeriodNotIn != null) r'deletedDate.notIn': deletedDatePeriodNotIn,
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': ticketIdPeriodGreaterThan,
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': ticketIdPeriodLessThan,
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': ticketIdPeriodGreaterThanOrEqual,
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': ticketIdPeriodLessThanOrEqual,
      if (ticketIdPeriodEquals != null) r'ticketId.equals': ticketIdPeriodEquals,
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': ticketIdPeriodNotEquals,
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': ticketIdPeriodSpecified,
      if (ticketIdPeriodIn != null) r'ticketId.in': ticketIdPeriodIn,
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': ticketIdPeriodNotIn,
      if (wardProposalIdPeriodGreaterThan != null) r'wardProposalId.greaterThan': wardProposalIdPeriodGreaterThan,
      if (wardProposalIdPeriodLessThan != null) r'wardProposalId.lessThan': wardProposalIdPeriodLessThan,
      if (wardProposalIdPeriodGreaterThanOrEqual != null) r'wardProposalId.greaterThanOrEqual': wardProposalIdPeriodGreaterThanOrEqual,
      if (wardProposalIdPeriodLessThanOrEqual != null) r'wardProposalId.lessThanOrEqual': wardProposalIdPeriodLessThanOrEqual,
      if (wardProposalIdPeriodEquals != null) r'wardProposalId.equals': wardProposalIdPeriodEquals,
      if (wardProposalIdPeriodNotEquals != null) r'wardProposalId.notEquals': wardProposalIdPeriodNotEquals,
      if (wardProposalIdPeriodSpecified != null) r'wardProposalId.specified': wardProposalIdPeriodSpecified,
      if (wardProposalIdPeriodIn != null) r'wardProposalId.in': wardProposalIdPeriodIn,
      if (wardProposalIdPeriodNotIn != null) r'wardProposalId.notIn': wardProposalIdPeriodNotIn,
      if (milestoneAuditIdPeriodGreaterThan != null) r'milestoneAuditId.greaterThan': milestoneAuditIdPeriodGreaterThan,
      if (milestoneAuditIdPeriodLessThan != null) r'milestoneAuditId.lessThan': milestoneAuditIdPeriodLessThan,
      if (milestoneAuditIdPeriodGreaterThanOrEqual != null) r'milestoneAuditId.greaterThanOrEqual': milestoneAuditIdPeriodGreaterThanOrEqual,
      if (milestoneAuditIdPeriodLessThanOrEqual != null) r'milestoneAuditId.lessThanOrEqual': milestoneAuditIdPeriodLessThanOrEqual,
      if (milestoneAuditIdPeriodEquals != null) r'milestoneAuditId.equals': milestoneAuditIdPeriodEquals,
      if (milestoneAuditIdPeriodNotEquals != null) r'milestoneAuditId.notEquals': milestoneAuditIdPeriodNotEquals,
      if (milestoneAuditIdPeriodSpecified != null) r'milestoneAuditId.specified': milestoneAuditIdPeriodSpecified,
      if (milestoneAuditIdPeriodIn != null) r'milestoneAuditId.in': milestoneAuditIdPeriodIn,
      if (milestoneAuditIdPeriodNotIn != null) r'milestoneAuditId.notIn': milestoneAuditIdPeriodNotIn,
      if (uploadedByIdPeriodGreaterThan != null) r'uploadedById.greaterThan': uploadedByIdPeriodGreaterThan,
      if (uploadedByIdPeriodLessThan != null) r'uploadedById.lessThan': uploadedByIdPeriodLessThan,
      if (uploadedByIdPeriodGreaterThanOrEqual != null) r'uploadedById.greaterThanOrEqual': uploadedByIdPeriodGreaterThanOrEqual,
      if (uploadedByIdPeriodLessThanOrEqual != null) r'uploadedById.lessThanOrEqual': uploadedByIdPeriodLessThanOrEqual,
      if (uploadedByIdPeriodEquals != null) r'uploadedById.equals': uploadedByIdPeriodEquals,
      if (uploadedByIdPeriodNotEquals != null) r'uploadedById.notEquals': uploadedByIdPeriodNotEquals,
      if (uploadedByIdPeriodSpecified != null) r'uploadedById.specified': uploadedByIdPeriodSpecified,
      if (uploadedByIdPeriodIn != null) r'uploadedById.in': uploadedByIdPeriodIn,
      if (uploadedByIdPeriodNotIn != null) r'uploadedById.notIn': uploadedByIdPeriodNotIn,
      if (distinct != null) r'distinct': distinct,
      if (page != null) r'page': page,
      if (size != null) r'size': size,
      if (sort != null) r'sort': sort,
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    List<AttachmentDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<AttachmentDTO>, AttachmentDTO>(rawData, 'List<AttachmentDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<AttachmentDTO>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// getAttachment
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AttachmentDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AttachmentDTO>> getAttachment({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/attachments/{id}'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AttachmentDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<AttachmentDTO, AttachmentDTO>(rawData, 'AttachmentDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AttachmentDTO>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// partialUpdateAttachment
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [attachmentDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AttachmentDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AttachmentDTO>> partialUpdateAttachment({ 
    required int id,
    required AttachmentDTO attachmentDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/attachments/{id}'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(attachmentDTO);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AttachmentDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<AttachmentDTO, AttachmentDTO>(rawData, 'AttachmentDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AttachmentDTO>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// updateAttachment
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [attachmentDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AttachmentDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AttachmentDTO>> updateAttachment({ 
    required int id,
    required AttachmentDTO attachmentDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/attachments/{id}'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'PUT',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(attachmentDTO);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AttachmentDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<AttachmentDTO, AttachmentDTO>(rawData, 'AttachmentDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AttachmentDTO>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

}
