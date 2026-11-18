//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/attachment_dto.dart';

class AttachmentResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const AttachmentResourceApi(this._dio, this._serializers);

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
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? attachmentTypePeriodEquals,
    String? attachmentTypePeriodNotEquals,
    bool? attachmentTypePeriodSpecified,
    BuiltList<String>? attachmentTypePeriodIn,
    BuiltList<String>? attachmentTypePeriodNotIn,
    String? fileNamePeriodContains,
    String? fileNamePeriodDoesNotContain,
    String? fileNamePeriodEquals,
    String? fileNamePeriodNotEquals,
    bool? fileNamePeriodSpecified,
    BuiltList<String>? fileNamePeriodIn,
    BuiltList<String>? fileNamePeriodNotIn,
    String? filePathPeriodContains,
    String? filePathPeriodDoesNotContain,
    String? filePathPeriodEquals,
    String? filePathPeriodNotEquals,
    bool? filePathPeriodSpecified,
    BuiltList<String>? filePathPeriodIn,
    BuiltList<String>? filePathPeriodNotIn,
    String? fileTypePeriodContains,
    String? fileTypePeriodDoesNotContain,
    String? fileTypePeriodEquals,
    String? fileTypePeriodNotEquals,
    bool? fileTypePeriodSpecified,
    BuiltList<String>? fileTypePeriodIn,
    BuiltList<String>? fileTypePeriodNotIn,
    int? fileSizePeriodGreaterThan,
    int? fileSizePeriodLessThan,
    int? fileSizePeriodGreaterThanOrEqual,
    int? fileSizePeriodLessThanOrEqual,
    int? fileSizePeriodEquals,
    int? fileSizePeriodNotEquals,
    bool? fileSizePeriodSpecified,
    BuiltList<int>? fileSizePeriodIn,
    BuiltList<int>? fileSizePeriodNotIn,
    String? checksumPeriodContains,
    String? checksumPeriodDoesNotContain,
    String? checksumPeriodEquals,
    String? checksumPeriodNotEquals,
    bool? checksumPeriodSpecified,
    BuiltList<String>? checksumPeriodIn,
    BuiltList<String>? checksumPeriodNotIn,
    DateTime? uploadedDatePeriodGreaterThan,
    DateTime? uploadedDatePeriodLessThan,
    DateTime? uploadedDatePeriodGreaterThanOrEqual,
    DateTime? uploadedDatePeriodLessThanOrEqual,
    DateTime? uploadedDatePeriodEquals,
    DateTime? uploadedDatePeriodNotEquals,
    bool? uploadedDatePeriodSpecified,
    BuiltList<DateTime>? uploadedDatePeriodIn,
    BuiltList<DateTime>? uploadedDatePeriodNotIn,
    int? durationSecondsPeriodGreaterThan,
    int? durationSecondsPeriodLessThan,
    int? durationSecondsPeriodGreaterThanOrEqual,
    int? durationSecondsPeriodLessThanOrEqual,
    int? durationSecondsPeriodEquals,
    int? durationSecondsPeriodNotEquals,
    bool? durationSecondsPeriodSpecified,
    BuiltList<int>? durationSecondsPeriodIn,
    BuiltList<int>? durationSecondsPeriodNotIn,
    String? languagePeriodContains,
    String? languagePeriodDoesNotContain,
    String? languagePeriodEquals,
    String? languagePeriodNotEquals,
    bool? languagePeriodSpecified,
    BuiltList<String>? languagePeriodIn,
    BuiltList<String>? languagePeriodNotIn,
    bool? deletedPeriodEquals,
    bool? deletedPeriodNotEquals,
    bool? deletedPeriodSpecified,
    BuiltList<bool>? deletedPeriodIn,
    BuiltList<bool>? deletedPeriodNotIn,
    DateTime? updatedDatePeriodGreaterThan,
    DateTime? updatedDatePeriodLessThan,
    DateTime? updatedDatePeriodGreaterThanOrEqual,
    DateTime? updatedDatePeriodLessThanOrEqual,
    DateTime? updatedDatePeriodEquals,
    DateTime? updatedDatePeriodNotEquals,
    bool? updatedDatePeriodSpecified,
    BuiltList<DateTime>? updatedDatePeriodIn,
    BuiltList<DateTime>? updatedDatePeriodNotIn,
    DateTime? deletedDatePeriodGreaterThan,
    DateTime? deletedDatePeriodLessThan,
    DateTime? deletedDatePeriodGreaterThanOrEqual,
    DateTime? deletedDatePeriodLessThanOrEqual,
    DateTime? deletedDatePeriodEquals,
    DateTime? deletedDatePeriodNotEquals,
    bool? deletedDatePeriodSpecified,
    BuiltList<DateTime>? deletedDatePeriodIn,
    BuiltList<DateTime>? deletedDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    BuiltList<int>? ticketIdPeriodIn,
    BuiltList<int>? ticketIdPeriodNotIn,
    int? wardProposalIdPeriodGreaterThan,
    int? wardProposalIdPeriodLessThan,
    int? wardProposalIdPeriodGreaterThanOrEqual,
    int? wardProposalIdPeriodLessThanOrEqual,
    int? wardProposalIdPeriodEquals,
    int? wardProposalIdPeriodNotEquals,
    bool? wardProposalIdPeriodSpecified,
    BuiltList<int>? wardProposalIdPeriodIn,
    BuiltList<int>? wardProposalIdPeriodNotIn,
    int? milestoneAuditIdPeriodGreaterThan,
    int? milestoneAuditIdPeriodLessThan,
    int? milestoneAuditIdPeriodGreaterThanOrEqual,
    int? milestoneAuditIdPeriodLessThanOrEqual,
    int? milestoneAuditIdPeriodEquals,
    int? milestoneAuditIdPeriodNotEquals,
    bool? milestoneAuditIdPeriodSpecified,
    BuiltList<int>? milestoneAuditIdPeriodIn,
    BuiltList<int>? milestoneAuditIdPeriodNotIn,
    int? uploadedByIdPeriodGreaterThan,
    int? uploadedByIdPeriodLessThan,
    int? uploadedByIdPeriodGreaterThanOrEqual,
    int? uploadedByIdPeriodLessThanOrEqual,
    int? uploadedByIdPeriodEquals,
    int? uploadedByIdPeriodNotEquals,
    bool? uploadedByIdPeriodSpecified,
    BuiltList<int>? uploadedByIdPeriodIn,
    BuiltList<int>? uploadedByIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': encodeQueryParameter(_serializers, idPeriodGreaterThan, const FullType(int)),
      if (idPeriodLessThan != null) r'id.lessThan': encodeQueryParameter(_serializers, idPeriodLessThan, const FullType(int)),
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': encodeQueryParameter(_serializers, idPeriodGreaterThanOrEqual, const FullType(int)),
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': encodeQueryParameter(_serializers, idPeriodLessThanOrEqual, const FullType(int)),
      if (idPeriodEquals != null) r'id.equals': encodeQueryParameter(_serializers, idPeriodEquals, const FullType(int)),
      if (idPeriodNotEquals != null) r'id.notEquals': encodeQueryParameter(_serializers, idPeriodNotEquals, const FullType(int)),
      if (idPeriodSpecified != null) r'id.specified': encodeQueryParameter(_serializers, idPeriodSpecified, const FullType(bool)),
      if (idPeriodIn != null) r'id.in': encodeCollectionQueryParameter<int>(_serializers, idPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (idPeriodNotIn != null) r'id.notIn': encodeCollectionQueryParameter<int>(_serializers, idPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (attachmentTypePeriodEquals != null) r'attachmentType.equals': encodeQueryParameter(_serializers, attachmentTypePeriodEquals, const FullType(String)),
      if (attachmentTypePeriodNotEquals != null) r'attachmentType.notEquals': encodeQueryParameter(_serializers, attachmentTypePeriodNotEquals, const FullType(String)),
      if (attachmentTypePeriodSpecified != null) r'attachmentType.specified': encodeQueryParameter(_serializers, attachmentTypePeriodSpecified, const FullType(bool)),
      if (attachmentTypePeriodIn != null) r'attachmentType.in': encodeCollectionQueryParameter<String>(_serializers, attachmentTypePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (attachmentTypePeriodNotIn != null) r'attachmentType.notIn': encodeCollectionQueryParameter<String>(_serializers, attachmentTypePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (fileNamePeriodContains != null) r'fileName.contains': encodeQueryParameter(_serializers, fileNamePeriodContains, const FullType(String)),
      if (fileNamePeriodDoesNotContain != null) r'fileName.doesNotContain': encodeQueryParameter(_serializers, fileNamePeriodDoesNotContain, const FullType(String)),
      if (fileNamePeriodEquals != null) r'fileName.equals': encodeQueryParameter(_serializers, fileNamePeriodEquals, const FullType(String)),
      if (fileNamePeriodNotEquals != null) r'fileName.notEquals': encodeQueryParameter(_serializers, fileNamePeriodNotEquals, const FullType(String)),
      if (fileNamePeriodSpecified != null) r'fileName.specified': encodeQueryParameter(_serializers, fileNamePeriodSpecified, const FullType(bool)),
      if (fileNamePeriodIn != null) r'fileName.in': encodeCollectionQueryParameter<String>(_serializers, fileNamePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (fileNamePeriodNotIn != null) r'fileName.notIn': encodeCollectionQueryParameter<String>(_serializers, fileNamePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (filePathPeriodContains != null) r'filePath.contains': encodeQueryParameter(_serializers, filePathPeriodContains, const FullType(String)),
      if (filePathPeriodDoesNotContain != null) r'filePath.doesNotContain': encodeQueryParameter(_serializers, filePathPeriodDoesNotContain, const FullType(String)),
      if (filePathPeriodEquals != null) r'filePath.equals': encodeQueryParameter(_serializers, filePathPeriodEquals, const FullType(String)),
      if (filePathPeriodNotEquals != null) r'filePath.notEquals': encodeQueryParameter(_serializers, filePathPeriodNotEquals, const FullType(String)),
      if (filePathPeriodSpecified != null) r'filePath.specified': encodeQueryParameter(_serializers, filePathPeriodSpecified, const FullType(bool)),
      if (filePathPeriodIn != null) r'filePath.in': encodeCollectionQueryParameter<String>(_serializers, filePathPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (filePathPeriodNotIn != null) r'filePath.notIn': encodeCollectionQueryParameter<String>(_serializers, filePathPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (fileTypePeriodContains != null) r'fileType.contains': encodeQueryParameter(_serializers, fileTypePeriodContains, const FullType(String)),
      if (fileTypePeriodDoesNotContain != null) r'fileType.doesNotContain': encodeQueryParameter(_serializers, fileTypePeriodDoesNotContain, const FullType(String)),
      if (fileTypePeriodEquals != null) r'fileType.equals': encodeQueryParameter(_serializers, fileTypePeriodEquals, const FullType(String)),
      if (fileTypePeriodNotEquals != null) r'fileType.notEquals': encodeQueryParameter(_serializers, fileTypePeriodNotEquals, const FullType(String)),
      if (fileTypePeriodSpecified != null) r'fileType.specified': encodeQueryParameter(_serializers, fileTypePeriodSpecified, const FullType(bool)),
      if (fileTypePeriodIn != null) r'fileType.in': encodeCollectionQueryParameter<String>(_serializers, fileTypePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (fileTypePeriodNotIn != null) r'fileType.notIn': encodeCollectionQueryParameter<String>(_serializers, fileTypePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (fileSizePeriodGreaterThan != null) r'fileSize.greaterThan': encodeQueryParameter(_serializers, fileSizePeriodGreaterThan, const FullType(int)),
      if (fileSizePeriodLessThan != null) r'fileSize.lessThan': encodeQueryParameter(_serializers, fileSizePeriodLessThan, const FullType(int)),
      if (fileSizePeriodGreaterThanOrEqual != null) r'fileSize.greaterThanOrEqual': encodeQueryParameter(_serializers, fileSizePeriodGreaterThanOrEqual, const FullType(int)),
      if (fileSizePeriodLessThanOrEqual != null) r'fileSize.lessThanOrEqual': encodeQueryParameter(_serializers, fileSizePeriodLessThanOrEqual, const FullType(int)),
      if (fileSizePeriodEquals != null) r'fileSize.equals': encodeQueryParameter(_serializers, fileSizePeriodEquals, const FullType(int)),
      if (fileSizePeriodNotEquals != null) r'fileSize.notEquals': encodeQueryParameter(_serializers, fileSizePeriodNotEquals, const FullType(int)),
      if (fileSizePeriodSpecified != null) r'fileSize.specified': encodeQueryParameter(_serializers, fileSizePeriodSpecified, const FullType(bool)),
      if (fileSizePeriodIn != null) r'fileSize.in': encodeCollectionQueryParameter<int>(_serializers, fileSizePeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (fileSizePeriodNotIn != null) r'fileSize.notIn': encodeCollectionQueryParameter<int>(_serializers, fileSizePeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (checksumPeriodContains != null) r'checksum.contains': encodeQueryParameter(_serializers, checksumPeriodContains, const FullType(String)),
      if (checksumPeriodDoesNotContain != null) r'checksum.doesNotContain': encodeQueryParameter(_serializers, checksumPeriodDoesNotContain, const FullType(String)),
      if (checksumPeriodEquals != null) r'checksum.equals': encodeQueryParameter(_serializers, checksumPeriodEquals, const FullType(String)),
      if (checksumPeriodNotEquals != null) r'checksum.notEquals': encodeQueryParameter(_serializers, checksumPeriodNotEquals, const FullType(String)),
      if (checksumPeriodSpecified != null) r'checksum.specified': encodeQueryParameter(_serializers, checksumPeriodSpecified, const FullType(bool)),
      if (checksumPeriodIn != null) r'checksum.in': encodeCollectionQueryParameter<String>(_serializers, checksumPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (checksumPeriodNotIn != null) r'checksum.notIn': encodeCollectionQueryParameter<String>(_serializers, checksumPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (uploadedDatePeriodGreaterThan != null) r'uploadedDate.greaterThan': encodeQueryParameter(_serializers, uploadedDatePeriodGreaterThan, const FullType(DateTime)),
      if (uploadedDatePeriodLessThan != null) r'uploadedDate.lessThan': encodeQueryParameter(_serializers, uploadedDatePeriodLessThan, const FullType(DateTime)),
      if (uploadedDatePeriodGreaterThanOrEqual != null) r'uploadedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, uploadedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (uploadedDatePeriodLessThanOrEqual != null) r'uploadedDate.lessThanOrEqual': encodeQueryParameter(_serializers, uploadedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (uploadedDatePeriodEquals != null) r'uploadedDate.equals': encodeQueryParameter(_serializers, uploadedDatePeriodEquals, const FullType(DateTime)),
      if (uploadedDatePeriodNotEquals != null) r'uploadedDate.notEquals': encodeQueryParameter(_serializers, uploadedDatePeriodNotEquals, const FullType(DateTime)),
      if (uploadedDatePeriodSpecified != null) r'uploadedDate.specified': encodeQueryParameter(_serializers, uploadedDatePeriodSpecified, const FullType(bool)),
      if (uploadedDatePeriodIn != null) r'uploadedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, uploadedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (uploadedDatePeriodNotIn != null) r'uploadedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, uploadedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (durationSecondsPeriodGreaterThan != null) r'durationSeconds.greaterThan': encodeQueryParameter(_serializers, durationSecondsPeriodGreaterThan, const FullType(int)),
      if (durationSecondsPeriodLessThan != null) r'durationSeconds.lessThan': encodeQueryParameter(_serializers, durationSecondsPeriodLessThan, const FullType(int)),
      if (durationSecondsPeriodGreaterThanOrEqual != null) r'durationSeconds.greaterThanOrEqual': encodeQueryParameter(_serializers, durationSecondsPeriodGreaterThanOrEqual, const FullType(int)),
      if (durationSecondsPeriodLessThanOrEqual != null) r'durationSeconds.lessThanOrEqual': encodeQueryParameter(_serializers, durationSecondsPeriodLessThanOrEqual, const FullType(int)),
      if (durationSecondsPeriodEquals != null) r'durationSeconds.equals': encodeQueryParameter(_serializers, durationSecondsPeriodEquals, const FullType(int)),
      if (durationSecondsPeriodNotEquals != null) r'durationSeconds.notEquals': encodeQueryParameter(_serializers, durationSecondsPeriodNotEquals, const FullType(int)),
      if (durationSecondsPeriodSpecified != null) r'durationSeconds.specified': encodeQueryParameter(_serializers, durationSecondsPeriodSpecified, const FullType(bool)),
      if (durationSecondsPeriodIn != null) r'durationSeconds.in': encodeCollectionQueryParameter<int>(_serializers, durationSecondsPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (durationSecondsPeriodNotIn != null) r'durationSeconds.notIn': encodeCollectionQueryParameter<int>(_serializers, durationSecondsPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (languagePeriodContains != null) r'language.contains': encodeQueryParameter(_serializers, languagePeriodContains, const FullType(String)),
      if (languagePeriodDoesNotContain != null) r'language.doesNotContain': encodeQueryParameter(_serializers, languagePeriodDoesNotContain, const FullType(String)),
      if (languagePeriodEquals != null) r'language.equals': encodeQueryParameter(_serializers, languagePeriodEquals, const FullType(String)),
      if (languagePeriodNotEquals != null) r'language.notEquals': encodeQueryParameter(_serializers, languagePeriodNotEquals, const FullType(String)),
      if (languagePeriodSpecified != null) r'language.specified': encodeQueryParameter(_serializers, languagePeriodSpecified, const FullType(bool)),
      if (languagePeriodIn != null) r'language.in': encodeCollectionQueryParameter<String>(_serializers, languagePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (languagePeriodNotIn != null) r'language.notIn': encodeCollectionQueryParameter<String>(_serializers, languagePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (deletedPeriodEquals != null) r'deleted.equals': encodeQueryParameter(_serializers, deletedPeriodEquals, const FullType(bool)),
      if (deletedPeriodNotEquals != null) r'deleted.notEquals': encodeQueryParameter(_serializers, deletedPeriodNotEquals, const FullType(bool)),
      if (deletedPeriodSpecified != null) r'deleted.specified': encodeQueryParameter(_serializers, deletedPeriodSpecified, const FullType(bool)),
      if (deletedPeriodIn != null) r'deleted.in': encodeCollectionQueryParameter<bool>(_serializers, deletedPeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (deletedPeriodNotIn != null) r'deleted.notIn': encodeCollectionQueryParameter<bool>(_serializers, deletedPeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (updatedDatePeriodGreaterThan != null) r'updatedDate.greaterThan': encodeQueryParameter(_serializers, updatedDatePeriodGreaterThan, const FullType(DateTime)),
      if (updatedDatePeriodLessThan != null) r'updatedDate.lessThan': encodeQueryParameter(_serializers, updatedDatePeriodLessThan, const FullType(DateTime)),
      if (updatedDatePeriodGreaterThanOrEqual != null) r'updatedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, updatedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (updatedDatePeriodLessThanOrEqual != null) r'updatedDate.lessThanOrEqual': encodeQueryParameter(_serializers, updatedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (updatedDatePeriodEquals != null) r'updatedDate.equals': encodeQueryParameter(_serializers, updatedDatePeriodEquals, const FullType(DateTime)),
      if (updatedDatePeriodNotEquals != null) r'updatedDate.notEquals': encodeQueryParameter(_serializers, updatedDatePeriodNotEquals, const FullType(DateTime)),
      if (updatedDatePeriodSpecified != null) r'updatedDate.specified': encodeQueryParameter(_serializers, updatedDatePeriodSpecified, const FullType(bool)),
      if (updatedDatePeriodIn != null) r'updatedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, updatedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (updatedDatePeriodNotIn != null) r'updatedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, updatedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deletedDatePeriodGreaterThan != null) r'deletedDate.greaterThan': encodeQueryParameter(_serializers, deletedDatePeriodGreaterThan, const FullType(DateTime)),
      if (deletedDatePeriodLessThan != null) r'deletedDate.lessThan': encodeQueryParameter(_serializers, deletedDatePeriodLessThan, const FullType(DateTime)),
      if (deletedDatePeriodGreaterThanOrEqual != null) r'deletedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, deletedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (deletedDatePeriodLessThanOrEqual != null) r'deletedDate.lessThanOrEqual': encodeQueryParameter(_serializers, deletedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (deletedDatePeriodEquals != null) r'deletedDate.equals': encodeQueryParameter(_serializers, deletedDatePeriodEquals, const FullType(DateTime)),
      if (deletedDatePeriodNotEquals != null) r'deletedDate.notEquals': encodeQueryParameter(_serializers, deletedDatePeriodNotEquals, const FullType(DateTime)),
      if (deletedDatePeriodSpecified != null) r'deletedDate.specified': encodeQueryParameter(_serializers, deletedDatePeriodSpecified, const FullType(bool)),
      if (deletedDatePeriodIn != null) r'deletedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, deletedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deletedDatePeriodNotIn != null) r'deletedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, deletedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThan, const FullType(int)),
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': encodeQueryParameter(_serializers, ticketIdPeriodLessThan, const FullType(int)),
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodLessThanOrEqual, const FullType(int)),
      if (ticketIdPeriodEquals != null) r'ticketId.equals': encodeQueryParameter(_serializers, ticketIdPeriodEquals, const FullType(int)),
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': encodeQueryParameter(_serializers, ticketIdPeriodNotEquals, const FullType(int)),
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': encodeQueryParameter(_serializers, ticketIdPeriodSpecified, const FullType(bool)),
      if (ticketIdPeriodIn != null) r'ticketId.in': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardProposalIdPeriodGreaterThan != null) r'wardProposalId.greaterThan': encodeQueryParameter(_serializers, wardProposalIdPeriodGreaterThan, const FullType(int)),
      if (wardProposalIdPeriodLessThan != null) r'wardProposalId.lessThan': encodeQueryParameter(_serializers, wardProposalIdPeriodLessThan, const FullType(int)),
      if (wardProposalIdPeriodGreaterThanOrEqual != null) r'wardProposalId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardProposalIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardProposalIdPeriodLessThanOrEqual != null) r'wardProposalId.lessThanOrEqual': encodeQueryParameter(_serializers, wardProposalIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardProposalIdPeriodEquals != null) r'wardProposalId.equals': encodeQueryParameter(_serializers, wardProposalIdPeriodEquals, const FullType(int)),
      if (wardProposalIdPeriodNotEquals != null) r'wardProposalId.notEquals': encodeQueryParameter(_serializers, wardProposalIdPeriodNotEquals, const FullType(int)),
      if (wardProposalIdPeriodSpecified != null) r'wardProposalId.specified': encodeQueryParameter(_serializers, wardProposalIdPeriodSpecified, const FullType(bool)),
      if (wardProposalIdPeriodIn != null) r'wardProposalId.in': encodeCollectionQueryParameter<int>(_serializers, wardProposalIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardProposalIdPeriodNotIn != null) r'wardProposalId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardProposalIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (milestoneAuditIdPeriodGreaterThan != null) r'milestoneAuditId.greaterThan': encodeQueryParameter(_serializers, milestoneAuditIdPeriodGreaterThan, const FullType(int)),
      if (milestoneAuditIdPeriodLessThan != null) r'milestoneAuditId.lessThan': encodeQueryParameter(_serializers, milestoneAuditIdPeriodLessThan, const FullType(int)),
      if (milestoneAuditIdPeriodGreaterThanOrEqual != null) r'milestoneAuditId.greaterThanOrEqual': encodeQueryParameter(_serializers, milestoneAuditIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (milestoneAuditIdPeriodLessThanOrEqual != null) r'milestoneAuditId.lessThanOrEqual': encodeQueryParameter(_serializers, milestoneAuditIdPeriodLessThanOrEqual, const FullType(int)),
      if (milestoneAuditIdPeriodEquals != null) r'milestoneAuditId.equals': encodeQueryParameter(_serializers, milestoneAuditIdPeriodEquals, const FullType(int)),
      if (milestoneAuditIdPeriodNotEquals != null) r'milestoneAuditId.notEquals': encodeQueryParameter(_serializers, milestoneAuditIdPeriodNotEquals, const FullType(int)),
      if (milestoneAuditIdPeriodSpecified != null) r'milestoneAuditId.specified': encodeQueryParameter(_serializers, milestoneAuditIdPeriodSpecified, const FullType(bool)),
      if (milestoneAuditIdPeriodIn != null) r'milestoneAuditId.in': encodeCollectionQueryParameter<int>(_serializers, milestoneAuditIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (milestoneAuditIdPeriodNotIn != null) r'milestoneAuditId.notIn': encodeCollectionQueryParameter<int>(_serializers, milestoneAuditIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (uploadedByIdPeriodGreaterThan != null) r'uploadedById.greaterThan': encodeQueryParameter(_serializers, uploadedByIdPeriodGreaterThan, const FullType(int)),
      if (uploadedByIdPeriodLessThan != null) r'uploadedById.lessThan': encodeQueryParameter(_serializers, uploadedByIdPeriodLessThan, const FullType(int)),
      if (uploadedByIdPeriodGreaterThanOrEqual != null) r'uploadedById.greaterThanOrEqual': encodeQueryParameter(_serializers, uploadedByIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (uploadedByIdPeriodLessThanOrEqual != null) r'uploadedById.lessThanOrEqual': encodeQueryParameter(_serializers, uploadedByIdPeriodLessThanOrEqual, const FullType(int)),
      if (uploadedByIdPeriodEquals != null) r'uploadedById.equals': encodeQueryParameter(_serializers, uploadedByIdPeriodEquals, const FullType(int)),
      if (uploadedByIdPeriodNotEquals != null) r'uploadedById.notEquals': encodeQueryParameter(_serializers, uploadedByIdPeriodNotEquals, const FullType(int)),
      if (uploadedByIdPeriodSpecified != null) r'uploadedById.specified': encodeQueryParameter(_serializers, uploadedByIdPeriodSpecified, const FullType(bool)),
      if (uploadedByIdPeriodIn != null) r'uploadedById.in': encodeCollectionQueryParameter<int>(_serializers, uploadedByIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (uploadedByIdPeriodNotIn != null) r'uploadedById.notIn': encodeCollectionQueryParameter<int>(_serializers, uploadedByIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (distinct != null) r'distinct': encodeQueryParameter(_serializers, distinct, const FullType(bool)),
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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : rawResponse as int;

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
      const _type = FullType(AttachmentDTO);
      _bodyData = _serializers.serialize(attachmentDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AttachmentDTO),
      ) as AttachmentDTO;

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
    final _path = r'/api/attachments/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<AttachmentDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<AttachmentDTO>>> getAllAttachments({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? attachmentTypePeriodEquals,
    String? attachmentTypePeriodNotEquals,
    bool? attachmentTypePeriodSpecified,
    BuiltList<String>? attachmentTypePeriodIn,
    BuiltList<String>? attachmentTypePeriodNotIn,
    String? fileNamePeriodContains,
    String? fileNamePeriodDoesNotContain,
    String? fileNamePeriodEquals,
    String? fileNamePeriodNotEquals,
    bool? fileNamePeriodSpecified,
    BuiltList<String>? fileNamePeriodIn,
    BuiltList<String>? fileNamePeriodNotIn,
    String? filePathPeriodContains,
    String? filePathPeriodDoesNotContain,
    String? filePathPeriodEquals,
    String? filePathPeriodNotEquals,
    bool? filePathPeriodSpecified,
    BuiltList<String>? filePathPeriodIn,
    BuiltList<String>? filePathPeriodNotIn,
    String? fileTypePeriodContains,
    String? fileTypePeriodDoesNotContain,
    String? fileTypePeriodEquals,
    String? fileTypePeriodNotEquals,
    bool? fileTypePeriodSpecified,
    BuiltList<String>? fileTypePeriodIn,
    BuiltList<String>? fileTypePeriodNotIn,
    int? fileSizePeriodGreaterThan,
    int? fileSizePeriodLessThan,
    int? fileSizePeriodGreaterThanOrEqual,
    int? fileSizePeriodLessThanOrEqual,
    int? fileSizePeriodEquals,
    int? fileSizePeriodNotEquals,
    bool? fileSizePeriodSpecified,
    BuiltList<int>? fileSizePeriodIn,
    BuiltList<int>? fileSizePeriodNotIn,
    String? checksumPeriodContains,
    String? checksumPeriodDoesNotContain,
    String? checksumPeriodEquals,
    String? checksumPeriodNotEquals,
    bool? checksumPeriodSpecified,
    BuiltList<String>? checksumPeriodIn,
    BuiltList<String>? checksumPeriodNotIn,
    DateTime? uploadedDatePeriodGreaterThan,
    DateTime? uploadedDatePeriodLessThan,
    DateTime? uploadedDatePeriodGreaterThanOrEqual,
    DateTime? uploadedDatePeriodLessThanOrEqual,
    DateTime? uploadedDatePeriodEquals,
    DateTime? uploadedDatePeriodNotEquals,
    bool? uploadedDatePeriodSpecified,
    BuiltList<DateTime>? uploadedDatePeriodIn,
    BuiltList<DateTime>? uploadedDatePeriodNotIn,
    int? durationSecondsPeriodGreaterThan,
    int? durationSecondsPeriodLessThan,
    int? durationSecondsPeriodGreaterThanOrEqual,
    int? durationSecondsPeriodLessThanOrEqual,
    int? durationSecondsPeriodEquals,
    int? durationSecondsPeriodNotEquals,
    bool? durationSecondsPeriodSpecified,
    BuiltList<int>? durationSecondsPeriodIn,
    BuiltList<int>? durationSecondsPeriodNotIn,
    String? languagePeriodContains,
    String? languagePeriodDoesNotContain,
    String? languagePeriodEquals,
    String? languagePeriodNotEquals,
    bool? languagePeriodSpecified,
    BuiltList<String>? languagePeriodIn,
    BuiltList<String>? languagePeriodNotIn,
    bool? deletedPeriodEquals,
    bool? deletedPeriodNotEquals,
    bool? deletedPeriodSpecified,
    BuiltList<bool>? deletedPeriodIn,
    BuiltList<bool>? deletedPeriodNotIn,
    DateTime? updatedDatePeriodGreaterThan,
    DateTime? updatedDatePeriodLessThan,
    DateTime? updatedDatePeriodGreaterThanOrEqual,
    DateTime? updatedDatePeriodLessThanOrEqual,
    DateTime? updatedDatePeriodEquals,
    DateTime? updatedDatePeriodNotEquals,
    bool? updatedDatePeriodSpecified,
    BuiltList<DateTime>? updatedDatePeriodIn,
    BuiltList<DateTime>? updatedDatePeriodNotIn,
    DateTime? deletedDatePeriodGreaterThan,
    DateTime? deletedDatePeriodLessThan,
    DateTime? deletedDatePeriodGreaterThanOrEqual,
    DateTime? deletedDatePeriodLessThanOrEqual,
    DateTime? deletedDatePeriodEquals,
    DateTime? deletedDatePeriodNotEquals,
    bool? deletedDatePeriodSpecified,
    BuiltList<DateTime>? deletedDatePeriodIn,
    BuiltList<DateTime>? deletedDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    BuiltList<int>? ticketIdPeriodIn,
    BuiltList<int>? ticketIdPeriodNotIn,
    int? wardProposalIdPeriodGreaterThan,
    int? wardProposalIdPeriodLessThan,
    int? wardProposalIdPeriodGreaterThanOrEqual,
    int? wardProposalIdPeriodLessThanOrEqual,
    int? wardProposalIdPeriodEquals,
    int? wardProposalIdPeriodNotEquals,
    bool? wardProposalIdPeriodSpecified,
    BuiltList<int>? wardProposalIdPeriodIn,
    BuiltList<int>? wardProposalIdPeriodNotIn,
    int? milestoneAuditIdPeriodGreaterThan,
    int? milestoneAuditIdPeriodLessThan,
    int? milestoneAuditIdPeriodGreaterThanOrEqual,
    int? milestoneAuditIdPeriodLessThanOrEqual,
    int? milestoneAuditIdPeriodEquals,
    int? milestoneAuditIdPeriodNotEquals,
    bool? milestoneAuditIdPeriodSpecified,
    BuiltList<int>? milestoneAuditIdPeriodIn,
    BuiltList<int>? milestoneAuditIdPeriodNotIn,
    int? uploadedByIdPeriodGreaterThan,
    int? uploadedByIdPeriodLessThan,
    int? uploadedByIdPeriodGreaterThanOrEqual,
    int? uploadedByIdPeriodLessThanOrEqual,
    int? uploadedByIdPeriodEquals,
    int? uploadedByIdPeriodNotEquals,
    bool? uploadedByIdPeriodSpecified,
    BuiltList<int>? uploadedByIdPeriodIn,
    BuiltList<int>? uploadedByIdPeriodNotIn,
    bool? distinct,
    int? page = 0,
    int? size = 20,
    BuiltList<String>? sort,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': encodeQueryParameter(_serializers, idPeriodGreaterThan, const FullType(int)),
      if (idPeriodLessThan != null) r'id.lessThan': encodeQueryParameter(_serializers, idPeriodLessThan, const FullType(int)),
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': encodeQueryParameter(_serializers, idPeriodGreaterThanOrEqual, const FullType(int)),
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': encodeQueryParameter(_serializers, idPeriodLessThanOrEqual, const FullType(int)),
      if (idPeriodEquals != null) r'id.equals': encodeQueryParameter(_serializers, idPeriodEquals, const FullType(int)),
      if (idPeriodNotEquals != null) r'id.notEquals': encodeQueryParameter(_serializers, idPeriodNotEquals, const FullType(int)),
      if (idPeriodSpecified != null) r'id.specified': encodeQueryParameter(_serializers, idPeriodSpecified, const FullType(bool)),
      if (idPeriodIn != null) r'id.in': encodeCollectionQueryParameter<int>(_serializers, idPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (idPeriodNotIn != null) r'id.notIn': encodeCollectionQueryParameter<int>(_serializers, idPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (attachmentTypePeriodEquals != null) r'attachmentType.equals': encodeQueryParameter(_serializers, attachmentTypePeriodEquals, const FullType(String)),
      if (attachmentTypePeriodNotEquals != null) r'attachmentType.notEquals': encodeQueryParameter(_serializers, attachmentTypePeriodNotEquals, const FullType(String)),
      if (attachmentTypePeriodSpecified != null) r'attachmentType.specified': encodeQueryParameter(_serializers, attachmentTypePeriodSpecified, const FullType(bool)),
      if (attachmentTypePeriodIn != null) r'attachmentType.in': encodeCollectionQueryParameter<String>(_serializers, attachmentTypePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (attachmentTypePeriodNotIn != null) r'attachmentType.notIn': encodeCollectionQueryParameter<String>(_serializers, attachmentTypePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (fileNamePeriodContains != null) r'fileName.contains': encodeQueryParameter(_serializers, fileNamePeriodContains, const FullType(String)),
      if (fileNamePeriodDoesNotContain != null) r'fileName.doesNotContain': encodeQueryParameter(_serializers, fileNamePeriodDoesNotContain, const FullType(String)),
      if (fileNamePeriodEquals != null) r'fileName.equals': encodeQueryParameter(_serializers, fileNamePeriodEquals, const FullType(String)),
      if (fileNamePeriodNotEquals != null) r'fileName.notEquals': encodeQueryParameter(_serializers, fileNamePeriodNotEquals, const FullType(String)),
      if (fileNamePeriodSpecified != null) r'fileName.specified': encodeQueryParameter(_serializers, fileNamePeriodSpecified, const FullType(bool)),
      if (fileNamePeriodIn != null) r'fileName.in': encodeCollectionQueryParameter<String>(_serializers, fileNamePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (fileNamePeriodNotIn != null) r'fileName.notIn': encodeCollectionQueryParameter<String>(_serializers, fileNamePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (filePathPeriodContains != null) r'filePath.contains': encodeQueryParameter(_serializers, filePathPeriodContains, const FullType(String)),
      if (filePathPeriodDoesNotContain != null) r'filePath.doesNotContain': encodeQueryParameter(_serializers, filePathPeriodDoesNotContain, const FullType(String)),
      if (filePathPeriodEquals != null) r'filePath.equals': encodeQueryParameter(_serializers, filePathPeriodEquals, const FullType(String)),
      if (filePathPeriodNotEquals != null) r'filePath.notEquals': encodeQueryParameter(_serializers, filePathPeriodNotEquals, const FullType(String)),
      if (filePathPeriodSpecified != null) r'filePath.specified': encodeQueryParameter(_serializers, filePathPeriodSpecified, const FullType(bool)),
      if (filePathPeriodIn != null) r'filePath.in': encodeCollectionQueryParameter<String>(_serializers, filePathPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (filePathPeriodNotIn != null) r'filePath.notIn': encodeCollectionQueryParameter<String>(_serializers, filePathPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (fileTypePeriodContains != null) r'fileType.contains': encodeQueryParameter(_serializers, fileTypePeriodContains, const FullType(String)),
      if (fileTypePeriodDoesNotContain != null) r'fileType.doesNotContain': encodeQueryParameter(_serializers, fileTypePeriodDoesNotContain, const FullType(String)),
      if (fileTypePeriodEquals != null) r'fileType.equals': encodeQueryParameter(_serializers, fileTypePeriodEquals, const FullType(String)),
      if (fileTypePeriodNotEquals != null) r'fileType.notEquals': encodeQueryParameter(_serializers, fileTypePeriodNotEquals, const FullType(String)),
      if (fileTypePeriodSpecified != null) r'fileType.specified': encodeQueryParameter(_serializers, fileTypePeriodSpecified, const FullType(bool)),
      if (fileTypePeriodIn != null) r'fileType.in': encodeCollectionQueryParameter<String>(_serializers, fileTypePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (fileTypePeriodNotIn != null) r'fileType.notIn': encodeCollectionQueryParameter<String>(_serializers, fileTypePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (fileSizePeriodGreaterThan != null) r'fileSize.greaterThan': encodeQueryParameter(_serializers, fileSizePeriodGreaterThan, const FullType(int)),
      if (fileSizePeriodLessThan != null) r'fileSize.lessThan': encodeQueryParameter(_serializers, fileSizePeriodLessThan, const FullType(int)),
      if (fileSizePeriodGreaterThanOrEqual != null) r'fileSize.greaterThanOrEqual': encodeQueryParameter(_serializers, fileSizePeriodGreaterThanOrEqual, const FullType(int)),
      if (fileSizePeriodLessThanOrEqual != null) r'fileSize.lessThanOrEqual': encodeQueryParameter(_serializers, fileSizePeriodLessThanOrEqual, const FullType(int)),
      if (fileSizePeriodEquals != null) r'fileSize.equals': encodeQueryParameter(_serializers, fileSizePeriodEquals, const FullType(int)),
      if (fileSizePeriodNotEquals != null) r'fileSize.notEquals': encodeQueryParameter(_serializers, fileSizePeriodNotEquals, const FullType(int)),
      if (fileSizePeriodSpecified != null) r'fileSize.specified': encodeQueryParameter(_serializers, fileSizePeriodSpecified, const FullType(bool)),
      if (fileSizePeriodIn != null) r'fileSize.in': encodeCollectionQueryParameter<int>(_serializers, fileSizePeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (fileSizePeriodNotIn != null) r'fileSize.notIn': encodeCollectionQueryParameter<int>(_serializers, fileSizePeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (checksumPeriodContains != null) r'checksum.contains': encodeQueryParameter(_serializers, checksumPeriodContains, const FullType(String)),
      if (checksumPeriodDoesNotContain != null) r'checksum.doesNotContain': encodeQueryParameter(_serializers, checksumPeriodDoesNotContain, const FullType(String)),
      if (checksumPeriodEquals != null) r'checksum.equals': encodeQueryParameter(_serializers, checksumPeriodEquals, const FullType(String)),
      if (checksumPeriodNotEquals != null) r'checksum.notEquals': encodeQueryParameter(_serializers, checksumPeriodNotEquals, const FullType(String)),
      if (checksumPeriodSpecified != null) r'checksum.specified': encodeQueryParameter(_serializers, checksumPeriodSpecified, const FullType(bool)),
      if (checksumPeriodIn != null) r'checksum.in': encodeCollectionQueryParameter<String>(_serializers, checksumPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (checksumPeriodNotIn != null) r'checksum.notIn': encodeCollectionQueryParameter<String>(_serializers, checksumPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (uploadedDatePeriodGreaterThan != null) r'uploadedDate.greaterThan': encodeQueryParameter(_serializers, uploadedDatePeriodGreaterThan, const FullType(DateTime)),
      if (uploadedDatePeriodLessThan != null) r'uploadedDate.lessThan': encodeQueryParameter(_serializers, uploadedDatePeriodLessThan, const FullType(DateTime)),
      if (uploadedDatePeriodGreaterThanOrEqual != null) r'uploadedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, uploadedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (uploadedDatePeriodLessThanOrEqual != null) r'uploadedDate.lessThanOrEqual': encodeQueryParameter(_serializers, uploadedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (uploadedDatePeriodEquals != null) r'uploadedDate.equals': encodeQueryParameter(_serializers, uploadedDatePeriodEquals, const FullType(DateTime)),
      if (uploadedDatePeriodNotEquals != null) r'uploadedDate.notEquals': encodeQueryParameter(_serializers, uploadedDatePeriodNotEquals, const FullType(DateTime)),
      if (uploadedDatePeriodSpecified != null) r'uploadedDate.specified': encodeQueryParameter(_serializers, uploadedDatePeriodSpecified, const FullType(bool)),
      if (uploadedDatePeriodIn != null) r'uploadedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, uploadedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (uploadedDatePeriodNotIn != null) r'uploadedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, uploadedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (durationSecondsPeriodGreaterThan != null) r'durationSeconds.greaterThan': encodeQueryParameter(_serializers, durationSecondsPeriodGreaterThan, const FullType(int)),
      if (durationSecondsPeriodLessThan != null) r'durationSeconds.lessThan': encodeQueryParameter(_serializers, durationSecondsPeriodLessThan, const FullType(int)),
      if (durationSecondsPeriodGreaterThanOrEqual != null) r'durationSeconds.greaterThanOrEqual': encodeQueryParameter(_serializers, durationSecondsPeriodGreaterThanOrEqual, const FullType(int)),
      if (durationSecondsPeriodLessThanOrEqual != null) r'durationSeconds.lessThanOrEqual': encodeQueryParameter(_serializers, durationSecondsPeriodLessThanOrEqual, const FullType(int)),
      if (durationSecondsPeriodEquals != null) r'durationSeconds.equals': encodeQueryParameter(_serializers, durationSecondsPeriodEquals, const FullType(int)),
      if (durationSecondsPeriodNotEquals != null) r'durationSeconds.notEquals': encodeQueryParameter(_serializers, durationSecondsPeriodNotEquals, const FullType(int)),
      if (durationSecondsPeriodSpecified != null) r'durationSeconds.specified': encodeQueryParameter(_serializers, durationSecondsPeriodSpecified, const FullType(bool)),
      if (durationSecondsPeriodIn != null) r'durationSeconds.in': encodeCollectionQueryParameter<int>(_serializers, durationSecondsPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (durationSecondsPeriodNotIn != null) r'durationSeconds.notIn': encodeCollectionQueryParameter<int>(_serializers, durationSecondsPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (languagePeriodContains != null) r'language.contains': encodeQueryParameter(_serializers, languagePeriodContains, const FullType(String)),
      if (languagePeriodDoesNotContain != null) r'language.doesNotContain': encodeQueryParameter(_serializers, languagePeriodDoesNotContain, const FullType(String)),
      if (languagePeriodEquals != null) r'language.equals': encodeQueryParameter(_serializers, languagePeriodEquals, const FullType(String)),
      if (languagePeriodNotEquals != null) r'language.notEquals': encodeQueryParameter(_serializers, languagePeriodNotEquals, const FullType(String)),
      if (languagePeriodSpecified != null) r'language.specified': encodeQueryParameter(_serializers, languagePeriodSpecified, const FullType(bool)),
      if (languagePeriodIn != null) r'language.in': encodeCollectionQueryParameter<String>(_serializers, languagePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (languagePeriodNotIn != null) r'language.notIn': encodeCollectionQueryParameter<String>(_serializers, languagePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (deletedPeriodEquals != null) r'deleted.equals': encodeQueryParameter(_serializers, deletedPeriodEquals, const FullType(bool)),
      if (deletedPeriodNotEquals != null) r'deleted.notEquals': encodeQueryParameter(_serializers, deletedPeriodNotEquals, const FullType(bool)),
      if (deletedPeriodSpecified != null) r'deleted.specified': encodeQueryParameter(_serializers, deletedPeriodSpecified, const FullType(bool)),
      if (deletedPeriodIn != null) r'deleted.in': encodeCollectionQueryParameter<bool>(_serializers, deletedPeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (deletedPeriodNotIn != null) r'deleted.notIn': encodeCollectionQueryParameter<bool>(_serializers, deletedPeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (updatedDatePeriodGreaterThan != null) r'updatedDate.greaterThan': encodeQueryParameter(_serializers, updatedDatePeriodGreaterThan, const FullType(DateTime)),
      if (updatedDatePeriodLessThan != null) r'updatedDate.lessThan': encodeQueryParameter(_serializers, updatedDatePeriodLessThan, const FullType(DateTime)),
      if (updatedDatePeriodGreaterThanOrEqual != null) r'updatedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, updatedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (updatedDatePeriodLessThanOrEqual != null) r'updatedDate.lessThanOrEqual': encodeQueryParameter(_serializers, updatedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (updatedDatePeriodEquals != null) r'updatedDate.equals': encodeQueryParameter(_serializers, updatedDatePeriodEquals, const FullType(DateTime)),
      if (updatedDatePeriodNotEquals != null) r'updatedDate.notEquals': encodeQueryParameter(_serializers, updatedDatePeriodNotEquals, const FullType(DateTime)),
      if (updatedDatePeriodSpecified != null) r'updatedDate.specified': encodeQueryParameter(_serializers, updatedDatePeriodSpecified, const FullType(bool)),
      if (updatedDatePeriodIn != null) r'updatedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, updatedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (updatedDatePeriodNotIn != null) r'updatedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, updatedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deletedDatePeriodGreaterThan != null) r'deletedDate.greaterThan': encodeQueryParameter(_serializers, deletedDatePeriodGreaterThan, const FullType(DateTime)),
      if (deletedDatePeriodLessThan != null) r'deletedDate.lessThan': encodeQueryParameter(_serializers, deletedDatePeriodLessThan, const FullType(DateTime)),
      if (deletedDatePeriodGreaterThanOrEqual != null) r'deletedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, deletedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (deletedDatePeriodLessThanOrEqual != null) r'deletedDate.lessThanOrEqual': encodeQueryParameter(_serializers, deletedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (deletedDatePeriodEquals != null) r'deletedDate.equals': encodeQueryParameter(_serializers, deletedDatePeriodEquals, const FullType(DateTime)),
      if (deletedDatePeriodNotEquals != null) r'deletedDate.notEquals': encodeQueryParameter(_serializers, deletedDatePeriodNotEquals, const FullType(DateTime)),
      if (deletedDatePeriodSpecified != null) r'deletedDate.specified': encodeQueryParameter(_serializers, deletedDatePeriodSpecified, const FullType(bool)),
      if (deletedDatePeriodIn != null) r'deletedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, deletedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deletedDatePeriodNotIn != null) r'deletedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, deletedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThan, const FullType(int)),
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': encodeQueryParameter(_serializers, ticketIdPeriodLessThan, const FullType(int)),
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodLessThanOrEqual, const FullType(int)),
      if (ticketIdPeriodEquals != null) r'ticketId.equals': encodeQueryParameter(_serializers, ticketIdPeriodEquals, const FullType(int)),
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': encodeQueryParameter(_serializers, ticketIdPeriodNotEquals, const FullType(int)),
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': encodeQueryParameter(_serializers, ticketIdPeriodSpecified, const FullType(bool)),
      if (ticketIdPeriodIn != null) r'ticketId.in': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardProposalIdPeriodGreaterThan != null) r'wardProposalId.greaterThan': encodeQueryParameter(_serializers, wardProposalIdPeriodGreaterThan, const FullType(int)),
      if (wardProposalIdPeriodLessThan != null) r'wardProposalId.lessThan': encodeQueryParameter(_serializers, wardProposalIdPeriodLessThan, const FullType(int)),
      if (wardProposalIdPeriodGreaterThanOrEqual != null) r'wardProposalId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardProposalIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardProposalIdPeriodLessThanOrEqual != null) r'wardProposalId.lessThanOrEqual': encodeQueryParameter(_serializers, wardProposalIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardProposalIdPeriodEquals != null) r'wardProposalId.equals': encodeQueryParameter(_serializers, wardProposalIdPeriodEquals, const FullType(int)),
      if (wardProposalIdPeriodNotEquals != null) r'wardProposalId.notEquals': encodeQueryParameter(_serializers, wardProposalIdPeriodNotEquals, const FullType(int)),
      if (wardProposalIdPeriodSpecified != null) r'wardProposalId.specified': encodeQueryParameter(_serializers, wardProposalIdPeriodSpecified, const FullType(bool)),
      if (wardProposalIdPeriodIn != null) r'wardProposalId.in': encodeCollectionQueryParameter<int>(_serializers, wardProposalIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardProposalIdPeriodNotIn != null) r'wardProposalId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardProposalIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (milestoneAuditIdPeriodGreaterThan != null) r'milestoneAuditId.greaterThan': encodeQueryParameter(_serializers, milestoneAuditIdPeriodGreaterThan, const FullType(int)),
      if (milestoneAuditIdPeriodLessThan != null) r'milestoneAuditId.lessThan': encodeQueryParameter(_serializers, milestoneAuditIdPeriodLessThan, const FullType(int)),
      if (milestoneAuditIdPeriodGreaterThanOrEqual != null) r'milestoneAuditId.greaterThanOrEqual': encodeQueryParameter(_serializers, milestoneAuditIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (milestoneAuditIdPeriodLessThanOrEqual != null) r'milestoneAuditId.lessThanOrEqual': encodeQueryParameter(_serializers, milestoneAuditIdPeriodLessThanOrEqual, const FullType(int)),
      if (milestoneAuditIdPeriodEquals != null) r'milestoneAuditId.equals': encodeQueryParameter(_serializers, milestoneAuditIdPeriodEquals, const FullType(int)),
      if (milestoneAuditIdPeriodNotEquals != null) r'milestoneAuditId.notEquals': encodeQueryParameter(_serializers, milestoneAuditIdPeriodNotEquals, const FullType(int)),
      if (milestoneAuditIdPeriodSpecified != null) r'milestoneAuditId.specified': encodeQueryParameter(_serializers, milestoneAuditIdPeriodSpecified, const FullType(bool)),
      if (milestoneAuditIdPeriodIn != null) r'milestoneAuditId.in': encodeCollectionQueryParameter<int>(_serializers, milestoneAuditIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (milestoneAuditIdPeriodNotIn != null) r'milestoneAuditId.notIn': encodeCollectionQueryParameter<int>(_serializers, milestoneAuditIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (uploadedByIdPeriodGreaterThan != null) r'uploadedById.greaterThan': encodeQueryParameter(_serializers, uploadedByIdPeriodGreaterThan, const FullType(int)),
      if (uploadedByIdPeriodLessThan != null) r'uploadedById.lessThan': encodeQueryParameter(_serializers, uploadedByIdPeriodLessThan, const FullType(int)),
      if (uploadedByIdPeriodGreaterThanOrEqual != null) r'uploadedById.greaterThanOrEqual': encodeQueryParameter(_serializers, uploadedByIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (uploadedByIdPeriodLessThanOrEqual != null) r'uploadedById.lessThanOrEqual': encodeQueryParameter(_serializers, uploadedByIdPeriodLessThanOrEqual, const FullType(int)),
      if (uploadedByIdPeriodEquals != null) r'uploadedById.equals': encodeQueryParameter(_serializers, uploadedByIdPeriodEquals, const FullType(int)),
      if (uploadedByIdPeriodNotEquals != null) r'uploadedById.notEquals': encodeQueryParameter(_serializers, uploadedByIdPeriodNotEquals, const FullType(int)),
      if (uploadedByIdPeriodSpecified != null) r'uploadedById.specified': encodeQueryParameter(_serializers, uploadedByIdPeriodSpecified, const FullType(bool)),
      if (uploadedByIdPeriodIn != null) r'uploadedById.in': encodeCollectionQueryParameter<int>(_serializers, uploadedByIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (uploadedByIdPeriodNotIn != null) r'uploadedById.notIn': encodeCollectionQueryParameter<int>(_serializers, uploadedByIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (distinct != null) r'distinct': encodeQueryParameter(_serializers, distinct, const FullType(bool)),
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(int)),
      if (size != null) r'size': encodeQueryParameter(_serializers, size, const FullType(int)),
      if (sort != null) r'sort': encodeCollectionQueryParameter<String>(_serializers, sort, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<AttachmentDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(AttachmentDTO)]),
      ) as BuiltList<AttachmentDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<AttachmentDTO>>(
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
    final _path = r'/api/attachments/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AttachmentDTO),
      ) as AttachmentDTO;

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
    final _path = r'/api/attachments/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(AttachmentDTO);
      _bodyData = _serializers.serialize(attachmentDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AttachmentDTO),
      ) as AttachmentDTO;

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
    final _path = r'/api/attachments/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(AttachmentDTO);
      _bodyData = _serializers.serialize(attachmentDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(AttachmentDTO),
      ) as AttachmentDTO;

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
