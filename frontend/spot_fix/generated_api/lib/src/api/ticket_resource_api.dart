//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/ticket_dto.dart';

class TicketResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const TicketResourceApi(this._dio, this._serializers);

  /// countTickets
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
  /// * [titlePeriodContains] 
  /// * [titlePeriodDoesNotContain] 
  /// * [titlePeriodEquals] 
  /// * [titlePeriodNotEquals] 
  /// * [titlePeriodSpecified] 
  /// * [titlePeriodIn] 
  /// * [titlePeriodNotIn] 
  /// * [descriptionPeriodContains] 
  /// * [descriptionPeriodDoesNotContain] 
  /// * [descriptionPeriodEquals] 
  /// * [descriptionPeriodNotEquals] 
  /// * [descriptionPeriodSpecified] 
  /// * [descriptionPeriodIn] 
  /// * [descriptionPeriodNotIn] 
  /// * [wardNamePeriodContains] 
  /// * [wardNamePeriodDoesNotContain] 
  /// * [wardNamePeriodEquals] 
  /// * [wardNamePeriodNotEquals] 
  /// * [wardNamePeriodSpecified] 
  /// * [wardNamePeriodIn] 
  /// * [wardNamePeriodNotIn] 
  /// * [statusPeriodEquals] 
  /// * [statusPeriodNotEquals] 
  /// * [statusPeriodSpecified] 
  /// * [statusPeriodIn] 
  /// * [statusPeriodNotIn] 
  /// * [priorityPeriodEquals] 
  /// * [priorityPeriodNotEquals] 
  /// * [priorityPeriodSpecified] 
  /// * [priorityPeriodIn] 
  /// * [priorityPeriodNotIn] 
  /// * [visibilityPeriodEquals] 
  /// * [visibilityPeriodNotEquals] 
  /// * [visibilityPeriodSpecified] 
  /// * [visibilityPeriodIn] 
  /// * [visibilityPeriodNotIn] 
  /// * [categoryPeriodEquals] 
  /// * [categoryPeriodNotEquals] 
  /// * [categoryPeriodSpecified] 
  /// * [categoryPeriodIn] 
  /// * [categoryPeriodNotIn] 
  /// * [createdDatePeriodGreaterThan] 
  /// * [createdDatePeriodLessThan] 
  /// * [createdDatePeriodGreaterThanOrEqual] 
  /// * [createdDatePeriodLessThanOrEqual] 
  /// * [createdDatePeriodEquals] 
  /// * [createdDatePeriodNotEquals] 
  /// * [createdDatePeriodSpecified] 
  /// * [createdDatePeriodIn] 
  /// * [createdDatePeriodNotIn] 
  /// * [updatedDatePeriodGreaterThan] 
  /// * [updatedDatePeriodLessThan] 
  /// * [updatedDatePeriodGreaterThanOrEqual] 
  /// * [updatedDatePeriodLessThanOrEqual] 
  /// * [updatedDatePeriodEquals] 
  /// * [updatedDatePeriodNotEquals] 
  /// * [updatedDatePeriodSpecified] 
  /// * [updatedDatePeriodIn] 
  /// * [updatedDatePeriodNotIn] 
  /// * [expectedResolutionDatePeriodGreaterThan] 
  /// * [expectedResolutionDatePeriodLessThan] 
  /// * [expectedResolutionDatePeriodGreaterThanOrEqual] 
  /// * [expectedResolutionDatePeriodLessThanOrEqual] 
  /// * [expectedResolutionDatePeriodEquals] 
  /// * [expectedResolutionDatePeriodNotEquals] 
  /// * [expectedResolutionDatePeriodSpecified] 
  /// * [expectedResolutionDatePeriodIn] 
  /// * [expectedResolutionDatePeriodNotIn] 
  /// * [resolvedDatePeriodGreaterThan] 
  /// * [resolvedDatePeriodLessThan] 
  /// * [resolvedDatePeriodGreaterThanOrEqual] 
  /// * [resolvedDatePeriodLessThanOrEqual] 
  /// * [resolvedDatePeriodEquals] 
  /// * [resolvedDatePeriodNotEquals] 
  /// * [resolvedDatePeriodSpecified] 
  /// * [resolvedDatePeriodIn] 
  /// * [resolvedDatePeriodNotIn] 
  /// * [aiDuplicatePeriodEquals] 
  /// * [aiDuplicatePeriodNotEquals] 
  /// * [aiDuplicatePeriodSpecified] 
  /// * [aiDuplicatePeriodIn] 
  /// * [aiDuplicatePeriodNotIn] 
  /// * [duplicateScorePeriodGreaterThan] 
  /// * [duplicateScorePeriodLessThan] 
  /// * [duplicateScorePeriodGreaterThanOrEqual] 
  /// * [duplicateScorePeriodLessThanOrEqual] 
  /// * [duplicateScorePeriodEquals] 
  /// * [duplicateScorePeriodNotEquals] 
  /// * [duplicateScorePeriodSpecified] 
  /// * [duplicateScorePeriodIn] 
  /// * [duplicateScorePeriodNotIn] 
  /// * [aiConfidencePeriodGreaterThan] 
  /// * [aiConfidencePeriodLessThan] 
  /// * [aiConfidencePeriodGreaterThanOrEqual] 
  /// * [aiConfidencePeriodLessThanOrEqual] 
  /// * [aiConfidencePeriodEquals] 
  /// * [aiConfidencePeriodNotEquals] 
  /// * [aiConfidencePeriodSpecified] 
  /// * [aiConfidencePeriodIn] 
  /// * [aiConfidencePeriodNotIn] 
  /// * [deletedPeriodEquals] 
  /// * [deletedPeriodNotEquals] 
  /// * [deletedPeriodSpecified] 
  /// * [deletedPeriodIn] 
  /// * [deletedPeriodNotIn] 
  /// * [deletedDatePeriodGreaterThan] 
  /// * [deletedDatePeriodLessThan] 
  /// * [deletedDatePeriodGreaterThanOrEqual] 
  /// * [deletedDatePeriodLessThanOrEqual] 
  /// * [deletedDatePeriodEquals] 
  /// * [deletedDatePeriodNotEquals] 
  /// * [deletedDatePeriodSpecified] 
  /// * [deletedDatePeriodIn] 
  /// * [deletedDatePeriodNotIn] 
  /// * [reportedByIdPeriodGreaterThan] 
  /// * [reportedByIdPeriodLessThan] 
  /// * [reportedByIdPeriodGreaterThanOrEqual] 
  /// * [reportedByIdPeriodLessThanOrEqual] 
  /// * [reportedByIdPeriodEquals] 
  /// * [reportedByIdPeriodNotEquals] 
  /// * [reportedByIdPeriodSpecified] 
  /// * [reportedByIdPeriodIn] 
  /// * [reportedByIdPeriodNotIn] 
  /// * [locationIdPeriodGreaterThan] 
  /// * [locationIdPeriodLessThan] 
  /// * [locationIdPeriodGreaterThanOrEqual] 
  /// * [locationIdPeriodLessThanOrEqual] 
  /// * [locationIdPeriodEquals] 
  /// * [locationIdPeriodNotEquals] 
  /// * [locationIdPeriodSpecified] 
  /// * [locationIdPeriodIn] 
  /// * [locationIdPeriodNotIn] 
  /// * [wardIdPeriodGreaterThan] 
  /// * [wardIdPeriodLessThan] 
  /// * [wardIdPeriodGreaterThanOrEqual] 
  /// * [wardIdPeriodLessThanOrEqual] 
  /// * [wardIdPeriodEquals] 
  /// * [wardIdPeriodNotEquals] 
  /// * [wardIdPeriodSpecified] 
  /// * [wardIdPeriodIn] 
  /// * [wardIdPeriodNotIn] 
  /// * [assignedDepartmentIdPeriodGreaterThan] 
  /// * [assignedDepartmentIdPeriodLessThan] 
  /// * [assignedDepartmentIdPeriodGreaterThanOrEqual] 
  /// * [assignedDepartmentIdPeriodLessThanOrEqual] 
  /// * [assignedDepartmentIdPeriodEquals] 
  /// * [assignedDepartmentIdPeriodNotEquals] 
  /// * [assignedDepartmentIdPeriodSpecified] 
  /// * [assignedDepartmentIdPeriodIn] 
  /// * [assignedDepartmentIdPeriodNotIn] 
  /// * [duplicateTicketIdPeriodGreaterThan] 
  /// * [duplicateTicketIdPeriodLessThan] 
  /// * [duplicateTicketIdPeriodGreaterThanOrEqual] 
  /// * [duplicateTicketIdPeriodLessThanOrEqual] 
  /// * [duplicateTicketIdPeriodEquals] 
  /// * [duplicateTicketIdPeriodNotEquals] 
  /// * [duplicateTicketIdPeriodSpecified] 
  /// * [duplicateTicketIdPeriodIn] 
  /// * [duplicateTicketIdPeriodNotIn] 
  /// * [latitude] 
  /// * [longitude] 
  /// * [radiusKm] 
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
  Future<Response<int>> countTickets({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? titlePeriodContains,
    String? titlePeriodDoesNotContain,
    String? titlePeriodEquals,
    String? titlePeriodNotEquals,
    bool? titlePeriodSpecified,
    BuiltList<String>? titlePeriodIn,
    BuiltList<String>? titlePeriodNotIn,
    String? descriptionPeriodContains,
    String? descriptionPeriodDoesNotContain,
    String? descriptionPeriodEquals,
    String? descriptionPeriodNotEquals,
    bool? descriptionPeriodSpecified,
    BuiltList<String>? descriptionPeriodIn,
    BuiltList<String>? descriptionPeriodNotIn,
    String? wardNamePeriodContains,
    String? wardNamePeriodDoesNotContain,
    String? wardNamePeriodEquals,
    String? wardNamePeriodNotEquals,
    bool? wardNamePeriodSpecified,
    BuiltList<String>? wardNamePeriodIn,
    BuiltList<String>? wardNamePeriodNotIn,
    String? statusPeriodEquals,
    String? statusPeriodNotEquals,
    bool? statusPeriodSpecified,
    BuiltList<String>? statusPeriodIn,
    BuiltList<String>? statusPeriodNotIn,
    String? priorityPeriodEquals,
    String? priorityPeriodNotEquals,
    bool? priorityPeriodSpecified,
    BuiltList<String>? priorityPeriodIn,
    BuiltList<String>? priorityPeriodNotIn,
    String? visibilityPeriodEquals,
    String? visibilityPeriodNotEquals,
    bool? visibilityPeriodSpecified,
    BuiltList<String>? visibilityPeriodIn,
    BuiltList<String>? visibilityPeriodNotIn,
    String? categoryPeriodEquals,
    String? categoryPeriodNotEquals,
    bool? categoryPeriodSpecified,
    BuiltList<String>? categoryPeriodIn,
    BuiltList<String>? categoryPeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    BuiltList<DateTime>? createdDatePeriodIn,
    BuiltList<DateTime>? createdDatePeriodNotIn,
    DateTime? updatedDatePeriodGreaterThan,
    DateTime? updatedDatePeriodLessThan,
    DateTime? updatedDatePeriodGreaterThanOrEqual,
    DateTime? updatedDatePeriodLessThanOrEqual,
    DateTime? updatedDatePeriodEquals,
    DateTime? updatedDatePeriodNotEquals,
    bool? updatedDatePeriodSpecified,
    BuiltList<DateTime>? updatedDatePeriodIn,
    BuiltList<DateTime>? updatedDatePeriodNotIn,
    DateTime? expectedResolutionDatePeriodGreaterThan,
    DateTime? expectedResolutionDatePeriodLessThan,
    DateTime? expectedResolutionDatePeriodGreaterThanOrEqual,
    DateTime? expectedResolutionDatePeriodLessThanOrEqual,
    DateTime? expectedResolutionDatePeriodEquals,
    DateTime? expectedResolutionDatePeriodNotEquals,
    bool? expectedResolutionDatePeriodSpecified,
    BuiltList<DateTime>? expectedResolutionDatePeriodIn,
    BuiltList<DateTime>? expectedResolutionDatePeriodNotIn,
    DateTime? resolvedDatePeriodGreaterThan,
    DateTime? resolvedDatePeriodLessThan,
    DateTime? resolvedDatePeriodGreaterThanOrEqual,
    DateTime? resolvedDatePeriodLessThanOrEqual,
    DateTime? resolvedDatePeriodEquals,
    DateTime? resolvedDatePeriodNotEquals,
    bool? resolvedDatePeriodSpecified,
    BuiltList<DateTime>? resolvedDatePeriodIn,
    BuiltList<DateTime>? resolvedDatePeriodNotIn,
    bool? aiDuplicatePeriodEquals,
    bool? aiDuplicatePeriodNotEquals,
    bool? aiDuplicatePeriodSpecified,
    BuiltList<bool>? aiDuplicatePeriodIn,
    BuiltList<bool>? aiDuplicatePeriodNotIn,
    double? duplicateScorePeriodGreaterThan,
    double? duplicateScorePeriodLessThan,
    double? duplicateScorePeriodGreaterThanOrEqual,
    double? duplicateScorePeriodLessThanOrEqual,
    double? duplicateScorePeriodEquals,
    double? duplicateScorePeriodNotEquals,
    bool? duplicateScorePeriodSpecified,
    BuiltList<double>? duplicateScorePeriodIn,
    BuiltList<double>? duplicateScorePeriodNotIn,
    double? aiConfidencePeriodGreaterThan,
    double? aiConfidencePeriodLessThan,
    double? aiConfidencePeriodGreaterThanOrEqual,
    double? aiConfidencePeriodLessThanOrEqual,
    double? aiConfidencePeriodEquals,
    double? aiConfidencePeriodNotEquals,
    bool? aiConfidencePeriodSpecified,
    BuiltList<double>? aiConfidencePeriodIn,
    BuiltList<double>? aiConfidencePeriodNotIn,
    bool? deletedPeriodEquals,
    bool? deletedPeriodNotEquals,
    bool? deletedPeriodSpecified,
    BuiltList<bool>? deletedPeriodIn,
    BuiltList<bool>? deletedPeriodNotIn,
    DateTime? deletedDatePeriodGreaterThan,
    DateTime? deletedDatePeriodLessThan,
    DateTime? deletedDatePeriodGreaterThanOrEqual,
    DateTime? deletedDatePeriodLessThanOrEqual,
    DateTime? deletedDatePeriodEquals,
    DateTime? deletedDatePeriodNotEquals,
    bool? deletedDatePeriodSpecified,
    BuiltList<DateTime>? deletedDatePeriodIn,
    BuiltList<DateTime>? deletedDatePeriodNotIn,
    int? reportedByIdPeriodGreaterThan,
    int? reportedByIdPeriodLessThan,
    int? reportedByIdPeriodGreaterThanOrEqual,
    int? reportedByIdPeriodLessThanOrEqual,
    int? reportedByIdPeriodEquals,
    int? reportedByIdPeriodNotEquals,
    bool? reportedByIdPeriodSpecified,
    BuiltList<int>? reportedByIdPeriodIn,
    BuiltList<int>? reportedByIdPeriodNotIn,
    int? locationIdPeriodGreaterThan,
    int? locationIdPeriodLessThan,
    int? locationIdPeriodGreaterThanOrEqual,
    int? locationIdPeriodLessThanOrEqual,
    int? locationIdPeriodEquals,
    int? locationIdPeriodNotEquals,
    bool? locationIdPeriodSpecified,
    BuiltList<int>? locationIdPeriodIn,
    BuiltList<int>? locationIdPeriodNotIn,
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    BuiltList<int>? wardIdPeriodIn,
    BuiltList<int>? wardIdPeriodNotIn,
    int? assignedDepartmentIdPeriodGreaterThan,
    int? assignedDepartmentIdPeriodLessThan,
    int? assignedDepartmentIdPeriodGreaterThanOrEqual,
    int? assignedDepartmentIdPeriodLessThanOrEqual,
    int? assignedDepartmentIdPeriodEquals,
    int? assignedDepartmentIdPeriodNotEquals,
    bool? assignedDepartmentIdPeriodSpecified,
    BuiltList<int>? assignedDepartmentIdPeriodIn,
    BuiltList<int>? assignedDepartmentIdPeriodNotIn,
    int? duplicateTicketIdPeriodGreaterThan,
    int? duplicateTicketIdPeriodLessThan,
    int? duplicateTicketIdPeriodGreaterThanOrEqual,
    int? duplicateTicketIdPeriodLessThanOrEqual,
    int? duplicateTicketIdPeriodEquals,
    int? duplicateTicketIdPeriodNotEquals,
    bool? duplicateTicketIdPeriodSpecified,
    BuiltList<int>? duplicateTicketIdPeriodIn,
    BuiltList<int>? duplicateTicketIdPeriodNotIn,
    double? latitude,
    double? longitude,
    double? radiusKm,
    bool? distinct,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/tickets/count';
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
      if (titlePeriodContains != null) r'title.contains': encodeQueryParameter(_serializers, titlePeriodContains, const FullType(String)),
      if (titlePeriodDoesNotContain != null) r'title.doesNotContain': encodeQueryParameter(_serializers, titlePeriodDoesNotContain, const FullType(String)),
      if (titlePeriodEquals != null) r'title.equals': encodeQueryParameter(_serializers, titlePeriodEquals, const FullType(String)),
      if (titlePeriodNotEquals != null) r'title.notEquals': encodeQueryParameter(_serializers, titlePeriodNotEquals, const FullType(String)),
      if (titlePeriodSpecified != null) r'title.specified': encodeQueryParameter(_serializers, titlePeriodSpecified, const FullType(bool)),
      if (titlePeriodIn != null) r'title.in': encodeCollectionQueryParameter<String>(_serializers, titlePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (titlePeriodNotIn != null) r'title.notIn': encodeCollectionQueryParameter<String>(_serializers, titlePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (descriptionPeriodContains != null) r'description.contains': encodeQueryParameter(_serializers, descriptionPeriodContains, const FullType(String)),
      if (descriptionPeriodDoesNotContain != null) r'description.doesNotContain': encodeQueryParameter(_serializers, descriptionPeriodDoesNotContain, const FullType(String)),
      if (descriptionPeriodEquals != null) r'description.equals': encodeQueryParameter(_serializers, descriptionPeriodEquals, const FullType(String)),
      if (descriptionPeriodNotEquals != null) r'description.notEquals': encodeQueryParameter(_serializers, descriptionPeriodNotEquals, const FullType(String)),
      if (descriptionPeriodSpecified != null) r'description.specified': encodeQueryParameter(_serializers, descriptionPeriodSpecified, const FullType(bool)),
      if (descriptionPeriodIn != null) r'description.in': encodeCollectionQueryParameter<String>(_serializers, descriptionPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (descriptionPeriodNotIn != null) r'description.notIn': encodeCollectionQueryParameter<String>(_serializers, descriptionPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (wardNamePeriodContains != null) r'wardName.contains': encodeQueryParameter(_serializers, wardNamePeriodContains, const FullType(String)),
      if (wardNamePeriodDoesNotContain != null) r'wardName.doesNotContain': encodeQueryParameter(_serializers, wardNamePeriodDoesNotContain, const FullType(String)),
      if (wardNamePeriodEquals != null) r'wardName.equals': encodeQueryParameter(_serializers, wardNamePeriodEquals, const FullType(String)),
      if (wardNamePeriodNotEquals != null) r'wardName.notEquals': encodeQueryParameter(_serializers, wardNamePeriodNotEquals, const FullType(String)),
      if (wardNamePeriodSpecified != null) r'wardName.specified': encodeQueryParameter(_serializers, wardNamePeriodSpecified, const FullType(bool)),
      if (wardNamePeriodIn != null) r'wardName.in': encodeCollectionQueryParameter<String>(_serializers, wardNamePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (wardNamePeriodNotIn != null) r'wardName.notIn': encodeCollectionQueryParameter<String>(_serializers, wardNamePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (statusPeriodEquals != null) r'status.equals': encodeQueryParameter(_serializers, statusPeriodEquals, const FullType(String)),
      if (statusPeriodNotEquals != null) r'status.notEquals': encodeQueryParameter(_serializers, statusPeriodNotEquals, const FullType(String)),
      if (statusPeriodSpecified != null) r'status.specified': encodeQueryParameter(_serializers, statusPeriodSpecified, const FullType(bool)),
      if (statusPeriodIn != null) r'status.in': encodeCollectionQueryParameter<String>(_serializers, statusPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (statusPeriodNotIn != null) r'status.notIn': encodeCollectionQueryParameter<String>(_serializers, statusPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (priorityPeriodEquals != null) r'priority.equals': encodeQueryParameter(_serializers, priorityPeriodEquals, const FullType(String)),
      if (priorityPeriodNotEquals != null) r'priority.notEquals': encodeQueryParameter(_serializers, priorityPeriodNotEquals, const FullType(String)),
      if (priorityPeriodSpecified != null) r'priority.specified': encodeQueryParameter(_serializers, priorityPeriodSpecified, const FullType(bool)),
      if (priorityPeriodIn != null) r'priority.in': encodeCollectionQueryParameter<String>(_serializers, priorityPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (priorityPeriodNotIn != null) r'priority.notIn': encodeCollectionQueryParameter<String>(_serializers, priorityPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (visibilityPeriodEquals != null) r'visibility.equals': encodeQueryParameter(_serializers, visibilityPeriodEquals, const FullType(String)),
      if (visibilityPeriodNotEquals != null) r'visibility.notEquals': encodeQueryParameter(_serializers, visibilityPeriodNotEquals, const FullType(String)),
      if (visibilityPeriodSpecified != null) r'visibility.specified': encodeQueryParameter(_serializers, visibilityPeriodSpecified, const FullType(bool)),
      if (visibilityPeriodIn != null) r'visibility.in': encodeCollectionQueryParameter<String>(_serializers, visibilityPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (visibilityPeriodNotIn != null) r'visibility.notIn': encodeCollectionQueryParameter<String>(_serializers, visibilityPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (categoryPeriodEquals != null) r'category.equals': encodeQueryParameter(_serializers, categoryPeriodEquals, const FullType(String)),
      if (categoryPeriodNotEquals != null) r'category.notEquals': encodeQueryParameter(_serializers, categoryPeriodNotEquals, const FullType(String)),
      if (categoryPeriodSpecified != null) r'category.specified': encodeQueryParameter(_serializers, categoryPeriodSpecified, const FullType(bool)),
      if (categoryPeriodIn != null) r'category.in': encodeCollectionQueryParameter<String>(_serializers, categoryPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (categoryPeriodNotIn != null) r'category.notIn': encodeCollectionQueryParameter<String>(_serializers, categoryPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': encodeQueryParameter(_serializers, createdDatePeriodGreaterThan, const FullType(DateTime)),
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': encodeQueryParameter(_serializers, createdDatePeriodLessThan, const FullType(DateTime)),
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodEquals != null) r'createdDate.equals': encodeQueryParameter(_serializers, createdDatePeriodEquals, const FullType(DateTime)),
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': encodeQueryParameter(_serializers, createdDatePeriodNotEquals, const FullType(DateTime)),
      if (createdDatePeriodSpecified != null) r'createdDate.specified': encodeQueryParameter(_serializers, createdDatePeriodSpecified, const FullType(bool)),
      if (createdDatePeriodIn != null) r'createdDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (updatedDatePeriodGreaterThan != null) r'updatedDate.greaterThan': encodeQueryParameter(_serializers, updatedDatePeriodGreaterThan, const FullType(DateTime)),
      if (updatedDatePeriodLessThan != null) r'updatedDate.lessThan': encodeQueryParameter(_serializers, updatedDatePeriodLessThan, const FullType(DateTime)),
      if (updatedDatePeriodGreaterThanOrEqual != null) r'updatedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, updatedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (updatedDatePeriodLessThanOrEqual != null) r'updatedDate.lessThanOrEqual': encodeQueryParameter(_serializers, updatedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (updatedDatePeriodEquals != null) r'updatedDate.equals': encodeQueryParameter(_serializers, updatedDatePeriodEquals, const FullType(DateTime)),
      if (updatedDatePeriodNotEquals != null) r'updatedDate.notEquals': encodeQueryParameter(_serializers, updatedDatePeriodNotEquals, const FullType(DateTime)),
      if (updatedDatePeriodSpecified != null) r'updatedDate.specified': encodeQueryParameter(_serializers, updatedDatePeriodSpecified, const FullType(bool)),
      if (updatedDatePeriodIn != null) r'updatedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, updatedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (updatedDatePeriodNotIn != null) r'updatedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, updatedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (expectedResolutionDatePeriodGreaterThan != null) r'expectedResolutionDate.greaterThan': encodeQueryParameter(_serializers, expectedResolutionDatePeriodGreaterThan, const FullType(DateTime)),
      if (expectedResolutionDatePeriodLessThan != null) r'expectedResolutionDate.lessThan': encodeQueryParameter(_serializers, expectedResolutionDatePeriodLessThan, const FullType(DateTime)),
      if (expectedResolutionDatePeriodGreaterThanOrEqual != null) r'expectedResolutionDate.greaterThanOrEqual': encodeQueryParameter(_serializers, expectedResolutionDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (expectedResolutionDatePeriodLessThanOrEqual != null) r'expectedResolutionDate.lessThanOrEqual': encodeQueryParameter(_serializers, expectedResolutionDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (expectedResolutionDatePeriodEquals != null) r'expectedResolutionDate.equals': encodeQueryParameter(_serializers, expectedResolutionDatePeriodEquals, const FullType(DateTime)),
      if (expectedResolutionDatePeriodNotEquals != null) r'expectedResolutionDate.notEquals': encodeQueryParameter(_serializers, expectedResolutionDatePeriodNotEquals, const FullType(DateTime)),
      if (expectedResolutionDatePeriodSpecified != null) r'expectedResolutionDate.specified': encodeQueryParameter(_serializers, expectedResolutionDatePeriodSpecified, const FullType(bool)),
      if (expectedResolutionDatePeriodIn != null) r'expectedResolutionDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, expectedResolutionDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (expectedResolutionDatePeriodNotIn != null) r'expectedResolutionDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, expectedResolutionDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (resolvedDatePeriodGreaterThan != null) r'resolvedDate.greaterThan': encodeQueryParameter(_serializers, resolvedDatePeriodGreaterThan, const FullType(DateTime)),
      if (resolvedDatePeriodLessThan != null) r'resolvedDate.lessThan': encodeQueryParameter(_serializers, resolvedDatePeriodLessThan, const FullType(DateTime)),
      if (resolvedDatePeriodGreaterThanOrEqual != null) r'resolvedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, resolvedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (resolvedDatePeriodLessThanOrEqual != null) r'resolvedDate.lessThanOrEqual': encodeQueryParameter(_serializers, resolvedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (resolvedDatePeriodEquals != null) r'resolvedDate.equals': encodeQueryParameter(_serializers, resolvedDatePeriodEquals, const FullType(DateTime)),
      if (resolvedDatePeriodNotEquals != null) r'resolvedDate.notEquals': encodeQueryParameter(_serializers, resolvedDatePeriodNotEquals, const FullType(DateTime)),
      if (resolvedDatePeriodSpecified != null) r'resolvedDate.specified': encodeQueryParameter(_serializers, resolvedDatePeriodSpecified, const FullType(bool)),
      if (resolvedDatePeriodIn != null) r'resolvedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, resolvedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (resolvedDatePeriodNotIn != null) r'resolvedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, resolvedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (aiDuplicatePeriodEquals != null) r'aiDuplicate.equals': encodeQueryParameter(_serializers, aiDuplicatePeriodEquals, const FullType(bool)),
      if (aiDuplicatePeriodNotEquals != null) r'aiDuplicate.notEquals': encodeQueryParameter(_serializers, aiDuplicatePeriodNotEquals, const FullType(bool)),
      if (aiDuplicatePeriodSpecified != null) r'aiDuplicate.specified': encodeQueryParameter(_serializers, aiDuplicatePeriodSpecified, const FullType(bool)),
      if (aiDuplicatePeriodIn != null) r'aiDuplicate.in': encodeCollectionQueryParameter<bool>(_serializers, aiDuplicatePeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (aiDuplicatePeriodNotIn != null) r'aiDuplicate.notIn': encodeCollectionQueryParameter<bool>(_serializers, aiDuplicatePeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (duplicateScorePeriodGreaterThan != null) r'duplicateScore.greaterThan': encodeQueryParameter(_serializers, duplicateScorePeriodGreaterThan, const FullType(double)),
      if (duplicateScorePeriodLessThan != null) r'duplicateScore.lessThan': encodeQueryParameter(_serializers, duplicateScorePeriodLessThan, const FullType(double)),
      if (duplicateScorePeriodGreaterThanOrEqual != null) r'duplicateScore.greaterThanOrEqual': encodeQueryParameter(_serializers, duplicateScorePeriodGreaterThanOrEqual, const FullType(double)),
      if (duplicateScorePeriodLessThanOrEqual != null) r'duplicateScore.lessThanOrEqual': encodeQueryParameter(_serializers, duplicateScorePeriodLessThanOrEqual, const FullType(double)),
      if (duplicateScorePeriodEquals != null) r'duplicateScore.equals': encodeQueryParameter(_serializers, duplicateScorePeriodEquals, const FullType(double)),
      if (duplicateScorePeriodNotEquals != null) r'duplicateScore.notEquals': encodeQueryParameter(_serializers, duplicateScorePeriodNotEquals, const FullType(double)),
      if (duplicateScorePeriodSpecified != null) r'duplicateScore.specified': encodeQueryParameter(_serializers, duplicateScorePeriodSpecified, const FullType(bool)),
      if (duplicateScorePeriodIn != null) r'duplicateScore.in': encodeCollectionQueryParameter<double>(_serializers, duplicateScorePeriodIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (duplicateScorePeriodNotIn != null) r'duplicateScore.notIn': encodeCollectionQueryParameter<double>(_serializers, duplicateScorePeriodNotIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (aiConfidencePeriodGreaterThan != null) r'aiConfidence.greaterThan': encodeQueryParameter(_serializers, aiConfidencePeriodGreaterThan, const FullType(double)),
      if (aiConfidencePeriodLessThan != null) r'aiConfidence.lessThan': encodeQueryParameter(_serializers, aiConfidencePeriodLessThan, const FullType(double)),
      if (aiConfidencePeriodGreaterThanOrEqual != null) r'aiConfidence.greaterThanOrEqual': encodeQueryParameter(_serializers, aiConfidencePeriodGreaterThanOrEqual, const FullType(double)),
      if (aiConfidencePeriodLessThanOrEqual != null) r'aiConfidence.lessThanOrEqual': encodeQueryParameter(_serializers, aiConfidencePeriodLessThanOrEqual, const FullType(double)),
      if (aiConfidencePeriodEquals != null) r'aiConfidence.equals': encodeQueryParameter(_serializers, aiConfidencePeriodEquals, const FullType(double)),
      if (aiConfidencePeriodNotEquals != null) r'aiConfidence.notEquals': encodeQueryParameter(_serializers, aiConfidencePeriodNotEquals, const FullType(double)),
      if (aiConfidencePeriodSpecified != null) r'aiConfidence.specified': encodeQueryParameter(_serializers, aiConfidencePeriodSpecified, const FullType(bool)),
      if (aiConfidencePeriodIn != null) r'aiConfidence.in': encodeCollectionQueryParameter<double>(_serializers, aiConfidencePeriodIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (aiConfidencePeriodNotIn != null) r'aiConfidence.notIn': encodeCollectionQueryParameter<double>(_serializers, aiConfidencePeriodNotIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (deletedPeriodEquals != null) r'deleted.equals': encodeQueryParameter(_serializers, deletedPeriodEquals, const FullType(bool)),
      if (deletedPeriodNotEquals != null) r'deleted.notEquals': encodeQueryParameter(_serializers, deletedPeriodNotEquals, const FullType(bool)),
      if (deletedPeriodSpecified != null) r'deleted.specified': encodeQueryParameter(_serializers, deletedPeriodSpecified, const FullType(bool)),
      if (deletedPeriodIn != null) r'deleted.in': encodeCollectionQueryParameter<bool>(_serializers, deletedPeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (deletedPeriodNotIn != null) r'deleted.notIn': encodeCollectionQueryParameter<bool>(_serializers, deletedPeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (deletedDatePeriodGreaterThan != null) r'deletedDate.greaterThan': encodeQueryParameter(_serializers, deletedDatePeriodGreaterThan, const FullType(DateTime)),
      if (deletedDatePeriodLessThan != null) r'deletedDate.lessThan': encodeQueryParameter(_serializers, deletedDatePeriodLessThan, const FullType(DateTime)),
      if (deletedDatePeriodGreaterThanOrEqual != null) r'deletedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, deletedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (deletedDatePeriodLessThanOrEqual != null) r'deletedDate.lessThanOrEqual': encodeQueryParameter(_serializers, deletedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (deletedDatePeriodEquals != null) r'deletedDate.equals': encodeQueryParameter(_serializers, deletedDatePeriodEquals, const FullType(DateTime)),
      if (deletedDatePeriodNotEquals != null) r'deletedDate.notEquals': encodeQueryParameter(_serializers, deletedDatePeriodNotEquals, const FullType(DateTime)),
      if (deletedDatePeriodSpecified != null) r'deletedDate.specified': encodeQueryParameter(_serializers, deletedDatePeriodSpecified, const FullType(bool)),
      if (deletedDatePeriodIn != null) r'deletedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, deletedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deletedDatePeriodNotIn != null) r'deletedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, deletedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (reportedByIdPeriodGreaterThan != null) r'reportedById.greaterThan': encodeQueryParameter(_serializers, reportedByIdPeriodGreaterThan, const FullType(int)),
      if (reportedByIdPeriodLessThan != null) r'reportedById.lessThan': encodeQueryParameter(_serializers, reportedByIdPeriodLessThan, const FullType(int)),
      if (reportedByIdPeriodGreaterThanOrEqual != null) r'reportedById.greaterThanOrEqual': encodeQueryParameter(_serializers, reportedByIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (reportedByIdPeriodLessThanOrEqual != null) r'reportedById.lessThanOrEqual': encodeQueryParameter(_serializers, reportedByIdPeriodLessThanOrEqual, const FullType(int)),
      if (reportedByIdPeriodEquals != null) r'reportedById.equals': encodeQueryParameter(_serializers, reportedByIdPeriodEquals, const FullType(int)),
      if (reportedByIdPeriodNotEquals != null) r'reportedById.notEquals': encodeQueryParameter(_serializers, reportedByIdPeriodNotEquals, const FullType(int)),
      if (reportedByIdPeriodSpecified != null) r'reportedById.specified': encodeQueryParameter(_serializers, reportedByIdPeriodSpecified, const FullType(bool)),
      if (reportedByIdPeriodIn != null) r'reportedById.in': encodeCollectionQueryParameter<int>(_serializers, reportedByIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (reportedByIdPeriodNotIn != null) r'reportedById.notIn': encodeCollectionQueryParameter<int>(_serializers, reportedByIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (locationIdPeriodGreaterThan != null) r'locationId.greaterThan': encodeQueryParameter(_serializers, locationIdPeriodGreaterThan, const FullType(int)),
      if (locationIdPeriodLessThan != null) r'locationId.lessThan': encodeQueryParameter(_serializers, locationIdPeriodLessThan, const FullType(int)),
      if (locationIdPeriodGreaterThanOrEqual != null) r'locationId.greaterThanOrEqual': encodeQueryParameter(_serializers, locationIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (locationIdPeriodLessThanOrEqual != null) r'locationId.lessThanOrEqual': encodeQueryParameter(_serializers, locationIdPeriodLessThanOrEqual, const FullType(int)),
      if (locationIdPeriodEquals != null) r'locationId.equals': encodeQueryParameter(_serializers, locationIdPeriodEquals, const FullType(int)),
      if (locationIdPeriodNotEquals != null) r'locationId.notEquals': encodeQueryParameter(_serializers, locationIdPeriodNotEquals, const FullType(int)),
      if (locationIdPeriodSpecified != null) r'locationId.specified': encodeQueryParameter(_serializers, locationIdPeriodSpecified, const FullType(bool)),
      if (locationIdPeriodIn != null) r'locationId.in': encodeCollectionQueryParameter<int>(_serializers, locationIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (locationIdPeriodNotIn != null) r'locationId.notIn': encodeCollectionQueryParameter<int>(_serializers, locationIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': encodeQueryParameter(_serializers, wardIdPeriodGreaterThan, const FullType(int)),
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': encodeQueryParameter(_serializers, wardIdPeriodLessThan, const FullType(int)),
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardIdPeriodEquals != null) r'wardId.equals': encodeQueryParameter(_serializers, wardIdPeriodEquals, const FullType(int)),
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': encodeQueryParameter(_serializers, wardIdPeriodNotEquals, const FullType(int)),
      if (wardIdPeriodSpecified != null) r'wardId.specified': encodeQueryParameter(_serializers, wardIdPeriodSpecified, const FullType(bool)),
      if (wardIdPeriodIn != null) r'wardId.in': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardIdPeriodNotIn != null) r'wardId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (assignedDepartmentIdPeriodGreaterThan != null) r'assignedDepartmentId.greaterThan': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodGreaterThan, const FullType(int)),
      if (assignedDepartmentIdPeriodLessThan != null) r'assignedDepartmentId.lessThan': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodLessThan, const FullType(int)),
      if (assignedDepartmentIdPeriodGreaterThanOrEqual != null) r'assignedDepartmentId.greaterThanOrEqual': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (assignedDepartmentIdPeriodLessThanOrEqual != null) r'assignedDepartmentId.lessThanOrEqual': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodLessThanOrEqual, const FullType(int)),
      if (assignedDepartmentIdPeriodEquals != null) r'assignedDepartmentId.equals': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodEquals, const FullType(int)),
      if (assignedDepartmentIdPeriodNotEquals != null) r'assignedDepartmentId.notEquals': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodNotEquals, const FullType(int)),
      if (assignedDepartmentIdPeriodSpecified != null) r'assignedDepartmentId.specified': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodSpecified, const FullType(bool)),
      if (assignedDepartmentIdPeriodIn != null) r'assignedDepartmentId.in': encodeCollectionQueryParameter<int>(_serializers, assignedDepartmentIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (assignedDepartmentIdPeriodNotIn != null) r'assignedDepartmentId.notIn': encodeCollectionQueryParameter<int>(_serializers, assignedDepartmentIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (duplicateTicketIdPeriodGreaterThan != null) r'duplicateTicketId.greaterThan': encodeQueryParameter(_serializers, duplicateTicketIdPeriodGreaterThan, const FullType(int)),
      if (duplicateTicketIdPeriodLessThan != null) r'duplicateTicketId.lessThan': encodeQueryParameter(_serializers, duplicateTicketIdPeriodLessThan, const FullType(int)),
      if (duplicateTicketIdPeriodGreaterThanOrEqual != null) r'duplicateTicketId.greaterThanOrEqual': encodeQueryParameter(_serializers, duplicateTicketIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (duplicateTicketIdPeriodLessThanOrEqual != null) r'duplicateTicketId.lessThanOrEqual': encodeQueryParameter(_serializers, duplicateTicketIdPeriodLessThanOrEqual, const FullType(int)),
      if (duplicateTicketIdPeriodEquals != null) r'duplicateTicketId.equals': encodeQueryParameter(_serializers, duplicateTicketIdPeriodEquals, const FullType(int)),
      if (duplicateTicketIdPeriodNotEquals != null) r'duplicateTicketId.notEquals': encodeQueryParameter(_serializers, duplicateTicketIdPeriodNotEquals, const FullType(int)),
      if (duplicateTicketIdPeriodSpecified != null) r'duplicateTicketId.specified': encodeQueryParameter(_serializers, duplicateTicketIdPeriodSpecified, const FullType(bool)),
      if (duplicateTicketIdPeriodIn != null) r'duplicateTicketId.in': encodeCollectionQueryParameter<int>(_serializers, duplicateTicketIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (duplicateTicketIdPeriodNotIn != null) r'duplicateTicketId.notIn': encodeCollectionQueryParameter<int>(_serializers, duplicateTicketIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (latitude != null) r'latitude': encodeQueryParameter(_serializers, latitude, const FullType(double)),
      if (longitude != null) r'longitude': encodeQueryParameter(_serializers, longitude, const FullType(double)),
      if (radiusKm != null) r'radiusKm': encodeQueryParameter(_serializers, radiusKm, const FullType(double)),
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

  /// createTicket
  /// 
  ///
  /// Parameters:
  /// * [ticketDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [TicketDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TicketDTO>> createTicket({ 
    required TicketDTO ticketDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/tickets';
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
      const _type = FullType(TicketDTO);
      _bodyData = _serializers.serialize(ticketDTO, specifiedType: _type);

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

    TicketDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(TicketDTO),
      ) as TicketDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TicketDTO>(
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

  /// deleteTicket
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
  Future<Response<void>> deleteTicket({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/tickets/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

  /// getAllTickets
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
  /// * [titlePeriodContains] 
  /// * [titlePeriodDoesNotContain] 
  /// * [titlePeriodEquals] 
  /// * [titlePeriodNotEquals] 
  /// * [titlePeriodSpecified] 
  /// * [titlePeriodIn] 
  /// * [titlePeriodNotIn] 
  /// * [descriptionPeriodContains] 
  /// * [descriptionPeriodDoesNotContain] 
  /// * [descriptionPeriodEquals] 
  /// * [descriptionPeriodNotEquals] 
  /// * [descriptionPeriodSpecified] 
  /// * [descriptionPeriodIn] 
  /// * [descriptionPeriodNotIn] 
  /// * [wardNamePeriodContains] 
  /// * [wardNamePeriodDoesNotContain] 
  /// * [wardNamePeriodEquals] 
  /// * [wardNamePeriodNotEquals] 
  /// * [wardNamePeriodSpecified] 
  /// * [wardNamePeriodIn] 
  /// * [wardNamePeriodNotIn] 
  /// * [statusPeriodEquals] 
  /// * [statusPeriodNotEquals] 
  /// * [statusPeriodSpecified] 
  /// * [statusPeriodIn] 
  /// * [statusPeriodNotIn] 
  /// * [priorityPeriodEquals] 
  /// * [priorityPeriodNotEquals] 
  /// * [priorityPeriodSpecified] 
  /// * [priorityPeriodIn] 
  /// * [priorityPeriodNotIn] 
  /// * [visibilityPeriodEquals] 
  /// * [visibilityPeriodNotEquals] 
  /// * [visibilityPeriodSpecified] 
  /// * [visibilityPeriodIn] 
  /// * [visibilityPeriodNotIn] 
  /// * [categoryPeriodEquals] 
  /// * [categoryPeriodNotEquals] 
  /// * [categoryPeriodSpecified] 
  /// * [categoryPeriodIn] 
  /// * [categoryPeriodNotIn] 
  /// * [createdDatePeriodGreaterThan] 
  /// * [createdDatePeriodLessThan] 
  /// * [createdDatePeriodGreaterThanOrEqual] 
  /// * [createdDatePeriodLessThanOrEqual] 
  /// * [createdDatePeriodEquals] 
  /// * [createdDatePeriodNotEquals] 
  /// * [createdDatePeriodSpecified] 
  /// * [createdDatePeriodIn] 
  /// * [createdDatePeriodNotIn] 
  /// * [updatedDatePeriodGreaterThan] 
  /// * [updatedDatePeriodLessThan] 
  /// * [updatedDatePeriodGreaterThanOrEqual] 
  /// * [updatedDatePeriodLessThanOrEqual] 
  /// * [updatedDatePeriodEquals] 
  /// * [updatedDatePeriodNotEquals] 
  /// * [updatedDatePeriodSpecified] 
  /// * [updatedDatePeriodIn] 
  /// * [updatedDatePeriodNotIn] 
  /// * [expectedResolutionDatePeriodGreaterThan] 
  /// * [expectedResolutionDatePeriodLessThan] 
  /// * [expectedResolutionDatePeriodGreaterThanOrEqual] 
  /// * [expectedResolutionDatePeriodLessThanOrEqual] 
  /// * [expectedResolutionDatePeriodEquals] 
  /// * [expectedResolutionDatePeriodNotEquals] 
  /// * [expectedResolutionDatePeriodSpecified] 
  /// * [expectedResolutionDatePeriodIn] 
  /// * [expectedResolutionDatePeriodNotIn] 
  /// * [resolvedDatePeriodGreaterThan] 
  /// * [resolvedDatePeriodLessThan] 
  /// * [resolvedDatePeriodGreaterThanOrEqual] 
  /// * [resolvedDatePeriodLessThanOrEqual] 
  /// * [resolvedDatePeriodEquals] 
  /// * [resolvedDatePeriodNotEquals] 
  /// * [resolvedDatePeriodSpecified] 
  /// * [resolvedDatePeriodIn] 
  /// * [resolvedDatePeriodNotIn] 
  /// * [aiDuplicatePeriodEquals] 
  /// * [aiDuplicatePeriodNotEquals] 
  /// * [aiDuplicatePeriodSpecified] 
  /// * [aiDuplicatePeriodIn] 
  /// * [aiDuplicatePeriodNotIn] 
  /// * [duplicateScorePeriodGreaterThan] 
  /// * [duplicateScorePeriodLessThan] 
  /// * [duplicateScorePeriodGreaterThanOrEqual] 
  /// * [duplicateScorePeriodLessThanOrEqual] 
  /// * [duplicateScorePeriodEquals] 
  /// * [duplicateScorePeriodNotEquals] 
  /// * [duplicateScorePeriodSpecified] 
  /// * [duplicateScorePeriodIn] 
  /// * [duplicateScorePeriodNotIn] 
  /// * [aiConfidencePeriodGreaterThan] 
  /// * [aiConfidencePeriodLessThan] 
  /// * [aiConfidencePeriodGreaterThanOrEqual] 
  /// * [aiConfidencePeriodLessThanOrEqual] 
  /// * [aiConfidencePeriodEquals] 
  /// * [aiConfidencePeriodNotEquals] 
  /// * [aiConfidencePeriodSpecified] 
  /// * [aiConfidencePeriodIn] 
  /// * [aiConfidencePeriodNotIn] 
  /// * [deletedPeriodEquals] 
  /// * [deletedPeriodNotEquals] 
  /// * [deletedPeriodSpecified] 
  /// * [deletedPeriodIn] 
  /// * [deletedPeriodNotIn] 
  /// * [deletedDatePeriodGreaterThan] 
  /// * [deletedDatePeriodLessThan] 
  /// * [deletedDatePeriodGreaterThanOrEqual] 
  /// * [deletedDatePeriodLessThanOrEqual] 
  /// * [deletedDatePeriodEquals] 
  /// * [deletedDatePeriodNotEquals] 
  /// * [deletedDatePeriodSpecified] 
  /// * [deletedDatePeriodIn] 
  /// * [deletedDatePeriodNotIn] 
  /// * [reportedByIdPeriodGreaterThan] 
  /// * [reportedByIdPeriodLessThan] 
  /// * [reportedByIdPeriodGreaterThanOrEqual] 
  /// * [reportedByIdPeriodLessThanOrEqual] 
  /// * [reportedByIdPeriodEquals] 
  /// * [reportedByIdPeriodNotEquals] 
  /// * [reportedByIdPeriodSpecified] 
  /// * [reportedByIdPeriodIn] 
  /// * [reportedByIdPeriodNotIn] 
  /// * [locationIdPeriodGreaterThan] 
  /// * [locationIdPeriodLessThan] 
  /// * [locationIdPeriodGreaterThanOrEqual] 
  /// * [locationIdPeriodLessThanOrEqual] 
  /// * [locationIdPeriodEquals] 
  /// * [locationIdPeriodNotEquals] 
  /// * [locationIdPeriodSpecified] 
  /// * [locationIdPeriodIn] 
  /// * [locationIdPeriodNotIn] 
  /// * [wardIdPeriodGreaterThan] 
  /// * [wardIdPeriodLessThan] 
  /// * [wardIdPeriodGreaterThanOrEqual] 
  /// * [wardIdPeriodLessThanOrEqual] 
  /// * [wardIdPeriodEquals] 
  /// * [wardIdPeriodNotEquals] 
  /// * [wardIdPeriodSpecified] 
  /// * [wardIdPeriodIn] 
  /// * [wardIdPeriodNotIn] 
  /// * [assignedDepartmentIdPeriodGreaterThan] 
  /// * [assignedDepartmentIdPeriodLessThan] 
  /// * [assignedDepartmentIdPeriodGreaterThanOrEqual] 
  /// * [assignedDepartmentIdPeriodLessThanOrEqual] 
  /// * [assignedDepartmentIdPeriodEquals] 
  /// * [assignedDepartmentIdPeriodNotEquals] 
  /// * [assignedDepartmentIdPeriodSpecified] 
  /// * [assignedDepartmentIdPeriodIn] 
  /// * [assignedDepartmentIdPeriodNotIn] 
  /// * [duplicateTicketIdPeriodGreaterThan] 
  /// * [duplicateTicketIdPeriodLessThan] 
  /// * [duplicateTicketIdPeriodGreaterThanOrEqual] 
  /// * [duplicateTicketIdPeriodLessThanOrEqual] 
  /// * [duplicateTicketIdPeriodEquals] 
  /// * [duplicateTicketIdPeriodNotEquals] 
  /// * [duplicateTicketIdPeriodSpecified] 
  /// * [duplicateTicketIdPeriodIn] 
  /// * [duplicateTicketIdPeriodNotIn] 
  /// * [latitude] 
  /// * [longitude] 
  /// * [radiusKm] 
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<TicketDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<TicketDTO>>> getAllTickets({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? titlePeriodContains,
    String? titlePeriodDoesNotContain,
    String? titlePeriodEquals,
    String? titlePeriodNotEquals,
    bool? titlePeriodSpecified,
    BuiltList<String>? titlePeriodIn,
    BuiltList<String>? titlePeriodNotIn,
    String? descriptionPeriodContains,
    String? descriptionPeriodDoesNotContain,
    String? descriptionPeriodEquals,
    String? descriptionPeriodNotEquals,
    bool? descriptionPeriodSpecified,
    BuiltList<String>? descriptionPeriodIn,
    BuiltList<String>? descriptionPeriodNotIn,
    String? wardNamePeriodContains,
    String? wardNamePeriodDoesNotContain,
    String? wardNamePeriodEquals,
    String? wardNamePeriodNotEquals,
    bool? wardNamePeriodSpecified,
    BuiltList<String>? wardNamePeriodIn,
    BuiltList<String>? wardNamePeriodNotIn,
    String? statusPeriodEquals,
    String? statusPeriodNotEquals,
    bool? statusPeriodSpecified,
    BuiltList<String>? statusPeriodIn,
    BuiltList<String>? statusPeriodNotIn,
    String? priorityPeriodEquals,
    String? priorityPeriodNotEquals,
    bool? priorityPeriodSpecified,
    BuiltList<String>? priorityPeriodIn,
    BuiltList<String>? priorityPeriodNotIn,
    String? visibilityPeriodEquals,
    String? visibilityPeriodNotEquals,
    bool? visibilityPeriodSpecified,
    BuiltList<String>? visibilityPeriodIn,
    BuiltList<String>? visibilityPeriodNotIn,
    String? categoryPeriodEquals,
    String? categoryPeriodNotEquals,
    bool? categoryPeriodSpecified,
    BuiltList<String>? categoryPeriodIn,
    BuiltList<String>? categoryPeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    BuiltList<DateTime>? createdDatePeriodIn,
    BuiltList<DateTime>? createdDatePeriodNotIn,
    DateTime? updatedDatePeriodGreaterThan,
    DateTime? updatedDatePeriodLessThan,
    DateTime? updatedDatePeriodGreaterThanOrEqual,
    DateTime? updatedDatePeriodLessThanOrEqual,
    DateTime? updatedDatePeriodEquals,
    DateTime? updatedDatePeriodNotEquals,
    bool? updatedDatePeriodSpecified,
    BuiltList<DateTime>? updatedDatePeriodIn,
    BuiltList<DateTime>? updatedDatePeriodNotIn,
    DateTime? expectedResolutionDatePeriodGreaterThan,
    DateTime? expectedResolutionDatePeriodLessThan,
    DateTime? expectedResolutionDatePeriodGreaterThanOrEqual,
    DateTime? expectedResolutionDatePeriodLessThanOrEqual,
    DateTime? expectedResolutionDatePeriodEquals,
    DateTime? expectedResolutionDatePeriodNotEquals,
    bool? expectedResolutionDatePeriodSpecified,
    BuiltList<DateTime>? expectedResolutionDatePeriodIn,
    BuiltList<DateTime>? expectedResolutionDatePeriodNotIn,
    DateTime? resolvedDatePeriodGreaterThan,
    DateTime? resolvedDatePeriodLessThan,
    DateTime? resolvedDatePeriodGreaterThanOrEqual,
    DateTime? resolvedDatePeriodLessThanOrEqual,
    DateTime? resolvedDatePeriodEquals,
    DateTime? resolvedDatePeriodNotEquals,
    bool? resolvedDatePeriodSpecified,
    BuiltList<DateTime>? resolvedDatePeriodIn,
    BuiltList<DateTime>? resolvedDatePeriodNotIn,
    bool? aiDuplicatePeriodEquals,
    bool? aiDuplicatePeriodNotEquals,
    bool? aiDuplicatePeriodSpecified,
    BuiltList<bool>? aiDuplicatePeriodIn,
    BuiltList<bool>? aiDuplicatePeriodNotIn,
    double? duplicateScorePeriodGreaterThan,
    double? duplicateScorePeriodLessThan,
    double? duplicateScorePeriodGreaterThanOrEqual,
    double? duplicateScorePeriodLessThanOrEqual,
    double? duplicateScorePeriodEquals,
    double? duplicateScorePeriodNotEquals,
    bool? duplicateScorePeriodSpecified,
    BuiltList<double>? duplicateScorePeriodIn,
    BuiltList<double>? duplicateScorePeriodNotIn,
    double? aiConfidencePeriodGreaterThan,
    double? aiConfidencePeriodLessThan,
    double? aiConfidencePeriodGreaterThanOrEqual,
    double? aiConfidencePeriodLessThanOrEqual,
    double? aiConfidencePeriodEquals,
    double? aiConfidencePeriodNotEquals,
    bool? aiConfidencePeriodSpecified,
    BuiltList<double>? aiConfidencePeriodIn,
    BuiltList<double>? aiConfidencePeriodNotIn,
    bool? deletedPeriodEquals,
    bool? deletedPeriodNotEquals,
    bool? deletedPeriodSpecified,
    BuiltList<bool>? deletedPeriodIn,
    BuiltList<bool>? deletedPeriodNotIn,
    DateTime? deletedDatePeriodGreaterThan,
    DateTime? deletedDatePeriodLessThan,
    DateTime? deletedDatePeriodGreaterThanOrEqual,
    DateTime? deletedDatePeriodLessThanOrEqual,
    DateTime? deletedDatePeriodEquals,
    DateTime? deletedDatePeriodNotEquals,
    bool? deletedDatePeriodSpecified,
    BuiltList<DateTime>? deletedDatePeriodIn,
    BuiltList<DateTime>? deletedDatePeriodNotIn,
    int? reportedByIdPeriodGreaterThan,
    int? reportedByIdPeriodLessThan,
    int? reportedByIdPeriodGreaterThanOrEqual,
    int? reportedByIdPeriodLessThanOrEqual,
    int? reportedByIdPeriodEquals,
    int? reportedByIdPeriodNotEquals,
    bool? reportedByIdPeriodSpecified,
    BuiltList<int>? reportedByIdPeriodIn,
    BuiltList<int>? reportedByIdPeriodNotIn,
    int? locationIdPeriodGreaterThan,
    int? locationIdPeriodLessThan,
    int? locationIdPeriodGreaterThanOrEqual,
    int? locationIdPeriodLessThanOrEqual,
    int? locationIdPeriodEquals,
    int? locationIdPeriodNotEquals,
    bool? locationIdPeriodSpecified,
    BuiltList<int>? locationIdPeriodIn,
    BuiltList<int>? locationIdPeriodNotIn,
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    BuiltList<int>? wardIdPeriodIn,
    BuiltList<int>? wardIdPeriodNotIn,
    int? assignedDepartmentIdPeriodGreaterThan,
    int? assignedDepartmentIdPeriodLessThan,
    int? assignedDepartmentIdPeriodGreaterThanOrEqual,
    int? assignedDepartmentIdPeriodLessThanOrEqual,
    int? assignedDepartmentIdPeriodEquals,
    int? assignedDepartmentIdPeriodNotEquals,
    bool? assignedDepartmentIdPeriodSpecified,
    BuiltList<int>? assignedDepartmentIdPeriodIn,
    BuiltList<int>? assignedDepartmentIdPeriodNotIn,
    int? duplicateTicketIdPeriodGreaterThan,
    int? duplicateTicketIdPeriodLessThan,
    int? duplicateTicketIdPeriodGreaterThanOrEqual,
    int? duplicateTicketIdPeriodLessThanOrEqual,
    int? duplicateTicketIdPeriodEquals,
    int? duplicateTicketIdPeriodNotEquals,
    bool? duplicateTicketIdPeriodSpecified,
    BuiltList<int>? duplicateTicketIdPeriodIn,
    BuiltList<int>? duplicateTicketIdPeriodNotIn,
    double? latitude,
    double? longitude,
    double? radiusKm,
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
    final _path = r'/api/tickets';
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
      if (titlePeriodContains != null) r'title.contains': encodeQueryParameter(_serializers, titlePeriodContains, const FullType(String)),
      if (titlePeriodDoesNotContain != null) r'title.doesNotContain': encodeQueryParameter(_serializers, titlePeriodDoesNotContain, const FullType(String)),
      if (titlePeriodEquals != null) r'title.equals': encodeQueryParameter(_serializers, titlePeriodEquals, const FullType(String)),
      if (titlePeriodNotEquals != null) r'title.notEquals': encodeQueryParameter(_serializers, titlePeriodNotEquals, const FullType(String)),
      if (titlePeriodSpecified != null) r'title.specified': encodeQueryParameter(_serializers, titlePeriodSpecified, const FullType(bool)),
      if (titlePeriodIn != null) r'title.in': encodeCollectionQueryParameter<String>(_serializers, titlePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (titlePeriodNotIn != null) r'title.notIn': encodeCollectionQueryParameter<String>(_serializers, titlePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (descriptionPeriodContains != null) r'description.contains': encodeQueryParameter(_serializers, descriptionPeriodContains, const FullType(String)),
      if (descriptionPeriodDoesNotContain != null) r'description.doesNotContain': encodeQueryParameter(_serializers, descriptionPeriodDoesNotContain, const FullType(String)),
      if (descriptionPeriodEquals != null) r'description.equals': encodeQueryParameter(_serializers, descriptionPeriodEquals, const FullType(String)),
      if (descriptionPeriodNotEquals != null) r'description.notEquals': encodeQueryParameter(_serializers, descriptionPeriodNotEquals, const FullType(String)),
      if (descriptionPeriodSpecified != null) r'description.specified': encodeQueryParameter(_serializers, descriptionPeriodSpecified, const FullType(bool)),
      if (descriptionPeriodIn != null) r'description.in': encodeCollectionQueryParameter<String>(_serializers, descriptionPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (descriptionPeriodNotIn != null) r'description.notIn': encodeCollectionQueryParameter<String>(_serializers, descriptionPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (wardNamePeriodContains != null) r'wardName.contains': encodeQueryParameter(_serializers, wardNamePeriodContains, const FullType(String)),
      if (wardNamePeriodDoesNotContain != null) r'wardName.doesNotContain': encodeQueryParameter(_serializers, wardNamePeriodDoesNotContain, const FullType(String)),
      if (wardNamePeriodEquals != null) r'wardName.equals': encodeQueryParameter(_serializers, wardNamePeriodEquals, const FullType(String)),
      if (wardNamePeriodNotEquals != null) r'wardName.notEquals': encodeQueryParameter(_serializers, wardNamePeriodNotEquals, const FullType(String)),
      if (wardNamePeriodSpecified != null) r'wardName.specified': encodeQueryParameter(_serializers, wardNamePeriodSpecified, const FullType(bool)),
      if (wardNamePeriodIn != null) r'wardName.in': encodeCollectionQueryParameter<String>(_serializers, wardNamePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (wardNamePeriodNotIn != null) r'wardName.notIn': encodeCollectionQueryParameter<String>(_serializers, wardNamePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (statusPeriodEquals != null) r'status.equals': encodeQueryParameter(_serializers, statusPeriodEquals, const FullType(String)),
      if (statusPeriodNotEquals != null) r'status.notEquals': encodeQueryParameter(_serializers, statusPeriodNotEquals, const FullType(String)),
      if (statusPeriodSpecified != null) r'status.specified': encodeQueryParameter(_serializers, statusPeriodSpecified, const FullType(bool)),
      if (statusPeriodIn != null) r'status.in': encodeCollectionQueryParameter<String>(_serializers, statusPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (statusPeriodNotIn != null) r'status.notIn': encodeCollectionQueryParameter<String>(_serializers, statusPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (priorityPeriodEquals != null) r'priority.equals': encodeQueryParameter(_serializers, priorityPeriodEquals, const FullType(String)),
      if (priorityPeriodNotEquals != null) r'priority.notEquals': encodeQueryParameter(_serializers, priorityPeriodNotEquals, const FullType(String)),
      if (priorityPeriodSpecified != null) r'priority.specified': encodeQueryParameter(_serializers, priorityPeriodSpecified, const FullType(bool)),
      if (priorityPeriodIn != null) r'priority.in': encodeCollectionQueryParameter<String>(_serializers, priorityPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (priorityPeriodNotIn != null) r'priority.notIn': encodeCollectionQueryParameter<String>(_serializers, priorityPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (visibilityPeriodEquals != null) r'visibility.equals': encodeQueryParameter(_serializers, visibilityPeriodEquals, const FullType(String)),
      if (visibilityPeriodNotEquals != null) r'visibility.notEquals': encodeQueryParameter(_serializers, visibilityPeriodNotEquals, const FullType(String)),
      if (visibilityPeriodSpecified != null) r'visibility.specified': encodeQueryParameter(_serializers, visibilityPeriodSpecified, const FullType(bool)),
      if (visibilityPeriodIn != null) r'visibility.in': encodeCollectionQueryParameter<String>(_serializers, visibilityPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (visibilityPeriodNotIn != null) r'visibility.notIn': encodeCollectionQueryParameter<String>(_serializers, visibilityPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (categoryPeriodEquals != null) r'category.equals': encodeQueryParameter(_serializers, categoryPeriodEquals, const FullType(String)),
      if (categoryPeriodNotEquals != null) r'category.notEquals': encodeQueryParameter(_serializers, categoryPeriodNotEquals, const FullType(String)),
      if (categoryPeriodSpecified != null) r'category.specified': encodeQueryParameter(_serializers, categoryPeriodSpecified, const FullType(bool)),
      if (categoryPeriodIn != null) r'category.in': encodeCollectionQueryParameter<String>(_serializers, categoryPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (categoryPeriodNotIn != null) r'category.notIn': encodeCollectionQueryParameter<String>(_serializers, categoryPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': encodeQueryParameter(_serializers, createdDatePeriodGreaterThan, const FullType(DateTime)),
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': encodeQueryParameter(_serializers, createdDatePeriodLessThan, const FullType(DateTime)),
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodEquals != null) r'createdDate.equals': encodeQueryParameter(_serializers, createdDatePeriodEquals, const FullType(DateTime)),
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': encodeQueryParameter(_serializers, createdDatePeriodNotEquals, const FullType(DateTime)),
      if (createdDatePeriodSpecified != null) r'createdDate.specified': encodeQueryParameter(_serializers, createdDatePeriodSpecified, const FullType(bool)),
      if (createdDatePeriodIn != null) r'createdDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (updatedDatePeriodGreaterThan != null) r'updatedDate.greaterThan': encodeQueryParameter(_serializers, updatedDatePeriodGreaterThan, const FullType(DateTime)),
      if (updatedDatePeriodLessThan != null) r'updatedDate.lessThan': encodeQueryParameter(_serializers, updatedDatePeriodLessThan, const FullType(DateTime)),
      if (updatedDatePeriodGreaterThanOrEqual != null) r'updatedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, updatedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (updatedDatePeriodLessThanOrEqual != null) r'updatedDate.lessThanOrEqual': encodeQueryParameter(_serializers, updatedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (updatedDatePeriodEquals != null) r'updatedDate.equals': encodeQueryParameter(_serializers, updatedDatePeriodEquals, const FullType(DateTime)),
      if (updatedDatePeriodNotEquals != null) r'updatedDate.notEquals': encodeQueryParameter(_serializers, updatedDatePeriodNotEquals, const FullType(DateTime)),
      if (updatedDatePeriodSpecified != null) r'updatedDate.specified': encodeQueryParameter(_serializers, updatedDatePeriodSpecified, const FullType(bool)),
      if (updatedDatePeriodIn != null) r'updatedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, updatedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (updatedDatePeriodNotIn != null) r'updatedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, updatedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (expectedResolutionDatePeriodGreaterThan != null) r'expectedResolutionDate.greaterThan': encodeQueryParameter(_serializers, expectedResolutionDatePeriodGreaterThan, const FullType(DateTime)),
      if (expectedResolutionDatePeriodLessThan != null) r'expectedResolutionDate.lessThan': encodeQueryParameter(_serializers, expectedResolutionDatePeriodLessThan, const FullType(DateTime)),
      if (expectedResolutionDatePeriodGreaterThanOrEqual != null) r'expectedResolutionDate.greaterThanOrEqual': encodeQueryParameter(_serializers, expectedResolutionDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (expectedResolutionDatePeriodLessThanOrEqual != null) r'expectedResolutionDate.lessThanOrEqual': encodeQueryParameter(_serializers, expectedResolutionDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (expectedResolutionDatePeriodEquals != null) r'expectedResolutionDate.equals': encodeQueryParameter(_serializers, expectedResolutionDatePeriodEquals, const FullType(DateTime)),
      if (expectedResolutionDatePeriodNotEquals != null) r'expectedResolutionDate.notEquals': encodeQueryParameter(_serializers, expectedResolutionDatePeriodNotEquals, const FullType(DateTime)),
      if (expectedResolutionDatePeriodSpecified != null) r'expectedResolutionDate.specified': encodeQueryParameter(_serializers, expectedResolutionDatePeriodSpecified, const FullType(bool)),
      if (expectedResolutionDatePeriodIn != null) r'expectedResolutionDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, expectedResolutionDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (expectedResolutionDatePeriodNotIn != null) r'expectedResolutionDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, expectedResolutionDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (resolvedDatePeriodGreaterThan != null) r'resolvedDate.greaterThan': encodeQueryParameter(_serializers, resolvedDatePeriodGreaterThan, const FullType(DateTime)),
      if (resolvedDatePeriodLessThan != null) r'resolvedDate.lessThan': encodeQueryParameter(_serializers, resolvedDatePeriodLessThan, const FullType(DateTime)),
      if (resolvedDatePeriodGreaterThanOrEqual != null) r'resolvedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, resolvedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (resolvedDatePeriodLessThanOrEqual != null) r'resolvedDate.lessThanOrEqual': encodeQueryParameter(_serializers, resolvedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (resolvedDatePeriodEquals != null) r'resolvedDate.equals': encodeQueryParameter(_serializers, resolvedDatePeriodEquals, const FullType(DateTime)),
      if (resolvedDatePeriodNotEquals != null) r'resolvedDate.notEquals': encodeQueryParameter(_serializers, resolvedDatePeriodNotEquals, const FullType(DateTime)),
      if (resolvedDatePeriodSpecified != null) r'resolvedDate.specified': encodeQueryParameter(_serializers, resolvedDatePeriodSpecified, const FullType(bool)),
      if (resolvedDatePeriodIn != null) r'resolvedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, resolvedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (resolvedDatePeriodNotIn != null) r'resolvedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, resolvedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (aiDuplicatePeriodEquals != null) r'aiDuplicate.equals': encodeQueryParameter(_serializers, aiDuplicatePeriodEquals, const FullType(bool)),
      if (aiDuplicatePeriodNotEquals != null) r'aiDuplicate.notEquals': encodeQueryParameter(_serializers, aiDuplicatePeriodNotEquals, const FullType(bool)),
      if (aiDuplicatePeriodSpecified != null) r'aiDuplicate.specified': encodeQueryParameter(_serializers, aiDuplicatePeriodSpecified, const FullType(bool)),
      if (aiDuplicatePeriodIn != null) r'aiDuplicate.in': encodeCollectionQueryParameter<bool>(_serializers, aiDuplicatePeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (aiDuplicatePeriodNotIn != null) r'aiDuplicate.notIn': encodeCollectionQueryParameter<bool>(_serializers, aiDuplicatePeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (duplicateScorePeriodGreaterThan != null) r'duplicateScore.greaterThan': encodeQueryParameter(_serializers, duplicateScorePeriodGreaterThan, const FullType(double)),
      if (duplicateScorePeriodLessThan != null) r'duplicateScore.lessThan': encodeQueryParameter(_serializers, duplicateScorePeriodLessThan, const FullType(double)),
      if (duplicateScorePeriodGreaterThanOrEqual != null) r'duplicateScore.greaterThanOrEqual': encodeQueryParameter(_serializers, duplicateScorePeriodGreaterThanOrEqual, const FullType(double)),
      if (duplicateScorePeriodLessThanOrEqual != null) r'duplicateScore.lessThanOrEqual': encodeQueryParameter(_serializers, duplicateScorePeriodLessThanOrEqual, const FullType(double)),
      if (duplicateScorePeriodEquals != null) r'duplicateScore.equals': encodeQueryParameter(_serializers, duplicateScorePeriodEquals, const FullType(double)),
      if (duplicateScorePeriodNotEquals != null) r'duplicateScore.notEquals': encodeQueryParameter(_serializers, duplicateScorePeriodNotEquals, const FullType(double)),
      if (duplicateScorePeriodSpecified != null) r'duplicateScore.specified': encodeQueryParameter(_serializers, duplicateScorePeriodSpecified, const FullType(bool)),
      if (duplicateScorePeriodIn != null) r'duplicateScore.in': encodeCollectionQueryParameter<double>(_serializers, duplicateScorePeriodIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (duplicateScorePeriodNotIn != null) r'duplicateScore.notIn': encodeCollectionQueryParameter<double>(_serializers, duplicateScorePeriodNotIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (aiConfidencePeriodGreaterThan != null) r'aiConfidence.greaterThan': encodeQueryParameter(_serializers, aiConfidencePeriodGreaterThan, const FullType(double)),
      if (aiConfidencePeriodLessThan != null) r'aiConfidence.lessThan': encodeQueryParameter(_serializers, aiConfidencePeriodLessThan, const FullType(double)),
      if (aiConfidencePeriodGreaterThanOrEqual != null) r'aiConfidence.greaterThanOrEqual': encodeQueryParameter(_serializers, aiConfidencePeriodGreaterThanOrEqual, const FullType(double)),
      if (aiConfidencePeriodLessThanOrEqual != null) r'aiConfidence.lessThanOrEqual': encodeQueryParameter(_serializers, aiConfidencePeriodLessThanOrEqual, const FullType(double)),
      if (aiConfidencePeriodEquals != null) r'aiConfidence.equals': encodeQueryParameter(_serializers, aiConfidencePeriodEquals, const FullType(double)),
      if (aiConfidencePeriodNotEquals != null) r'aiConfidence.notEquals': encodeQueryParameter(_serializers, aiConfidencePeriodNotEquals, const FullType(double)),
      if (aiConfidencePeriodSpecified != null) r'aiConfidence.specified': encodeQueryParameter(_serializers, aiConfidencePeriodSpecified, const FullType(bool)),
      if (aiConfidencePeriodIn != null) r'aiConfidence.in': encodeCollectionQueryParameter<double>(_serializers, aiConfidencePeriodIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (aiConfidencePeriodNotIn != null) r'aiConfidence.notIn': encodeCollectionQueryParameter<double>(_serializers, aiConfidencePeriodNotIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (deletedPeriodEquals != null) r'deleted.equals': encodeQueryParameter(_serializers, deletedPeriodEquals, const FullType(bool)),
      if (deletedPeriodNotEquals != null) r'deleted.notEquals': encodeQueryParameter(_serializers, deletedPeriodNotEquals, const FullType(bool)),
      if (deletedPeriodSpecified != null) r'deleted.specified': encodeQueryParameter(_serializers, deletedPeriodSpecified, const FullType(bool)),
      if (deletedPeriodIn != null) r'deleted.in': encodeCollectionQueryParameter<bool>(_serializers, deletedPeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (deletedPeriodNotIn != null) r'deleted.notIn': encodeCollectionQueryParameter<bool>(_serializers, deletedPeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (deletedDatePeriodGreaterThan != null) r'deletedDate.greaterThan': encodeQueryParameter(_serializers, deletedDatePeriodGreaterThan, const FullType(DateTime)),
      if (deletedDatePeriodLessThan != null) r'deletedDate.lessThan': encodeQueryParameter(_serializers, deletedDatePeriodLessThan, const FullType(DateTime)),
      if (deletedDatePeriodGreaterThanOrEqual != null) r'deletedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, deletedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (deletedDatePeriodLessThanOrEqual != null) r'deletedDate.lessThanOrEqual': encodeQueryParameter(_serializers, deletedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (deletedDatePeriodEquals != null) r'deletedDate.equals': encodeQueryParameter(_serializers, deletedDatePeriodEquals, const FullType(DateTime)),
      if (deletedDatePeriodNotEquals != null) r'deletedDate.notEquals': encodeQueryParameter(_serializers, deletedDatePeriodNotEquals, const FullType(DateTime)),
      if (deletedDatePeriodSpecified != null) r'deletedDate.specified': encodeQueryParameter(_serializers, deletedDatePeriodSpecified, const FullType(bool)),
      if (deletedDatePeriodIn != null) r'deletedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, deletedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deletedDatePeriodNotIn != null) r'deletedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, deletedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (reportedByIdPeriodGreaterThan != null) r'reportedById.greaterThan': encodeQueryParameter(_serializers, reportedByIdPeriodGreaterThan, const FullType(int)),
      if (reportedByIdPeriodLessThan != null) r'reportedById.lessThan': encodeQueryParameter(_serializers, reportedByIdPeriodLessThan, const FullType(int)),
      if (reportedByIdPeriodGreaterThanOrEqual != null) r'reportedById.greaterThanOrEqual': encodeQueryParameter(_serializers, reportedByIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (reportedByIdPeriodLessThanOrEqual != null) r'reportedById.lessThanOrEqual': encodeQueryParameter(_serializers, reportedByIdPeriodLessThanOrEqual, const FullType(int)),
      if (reportedByIdPeriodEquals != null) r'reportedById.equals': encodeQueryParameter(_serializers, reportedByIdPeriodEquals, const FullType(int)),
      if (reportedByIdPeriodNotEquals != null) r'reportedById.notEquals': encodeQueryParameter(_serializers, reportedByIdPeriodNotEquals, const FullType(int)),
      if (reportedByIdPeriodSpecified != null) r'reportedById.specified': encodeQueryParameter(_serializers, reportedByIdPeriodSpecified, const FullType(bool)),
      if (reportedByIdPeriodIn != null) r'reportedById.in': encodeCollectionQueryParameter<int>(_serializers, reportedByIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (reportedByIdPeriodNotIn != null) r'reportedById.notIn': encodeCollectionQueryParameter<int>(_serializers, reportedByIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (locationIdPeriodGreaterThan != null) r'locationId.greaterThan': encodeQueryParameter(_serializers, locationIdPeriodGreaterThan, const FullType(int)),
      if (locationIdPeriodLessThan != null) r'locationId.lessThan': encodeQueryParameter(_serializers, locationIdPeriodLessThan, const FullType(int)),
      if (locationIdPeriodGreaterThanOrEqual != null) r'locationId.greaterThanOrEqual': encodeQueryParameter(_serializers, locationIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (locationIdPeriodLessThanOrEqual != null) r'locationId.lessThanOrEqual': encodeQueryParameter(_serializers, locationIdPeriodLessThanOrEqual, const FullType(int)),
      if (locationIdPeriodEquals != null) r'locationId.equals': encodeQueryParameter(_serializers, locationIdPeriodEquals, const FullType(int)),
      if (locationIdPeriodNotEquals != null) r'locationId.notEquals': encodeQueryParameter(_serializers, locationIdPeriodNotEquals, const FullType(int)),
      if (locationIdPeriodSpecified != null) r'locationId.specified': encodeQueryParameter(_serializers, locationIdPeriodSpecified, const FullType(bool)),
      if (locationIdPeriodIn != null) r'locationId.in': encodeCollectionQueryParameter<int>(_serializers, locationIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (locationIdPeriodNotIn != null) r'locationId.notIn': encodeCollectionQueryParameter<int>(_serializers, locationIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': encodeQueryParameter(_serializers, wardIdPeriodGreaterThan, const FullType(int)),
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': encodeQueryParameter(_serializers, wardIdPeriodLessThan, const FullType(int)),
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardIdPeriodEquals != null) r'wardId.equals': encodeQueryParameter(_serializers, wardIdPeriodEquals, const FullType(int)),
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': encodeQueryParameter(_serializers, wardIdPeriodNotEquals, const FullType(int)),
      if (wardIdPeriodSpecified != null) r'wardId.specified': encodeQueryParameter(_serializers, wardIdPeriodSpecified, const FullType(bool)),
      if (wardIdPeriodIn != null) r'wardId.in': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardIdPeriodNotIn != null) r'wardId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (assignedDepartmentIdPeriodGreaterThan != null) r'assignedDepartmentId.greaterThan': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodGreaterThan, const FullType(int)),
      if (assignedDepartmentIdPeriodLessThan != null) r'assignedDepartmentId.lessThan': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodLessThan, const FullType(int)),
      if (assignedDepartmentIdPeriodGreaterThanOrEqual != null) r'assignedDepartmentId.greaterThanOrEqual': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (assignedDepartmentIdPeriodLessThanOrEqual != null) r'assignedDepartmentId.lessThanOrEqual': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodLessThanOrEqual, const FullType(int)),
      if (assignedDepartmentIdPeriodEquals != null) r'assignedDepartmentId.equals': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodEquals, const FullType(int)),
      if (assignedDepartmentIdPeriodNotEquals != null) r'assignedDepartmentId.notEquals': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodNotEquals, const FullType(int)),
      if (assignedDepartmentIdPeriodSpecified != null) r'assignedDepartmentId.specified': encodeQueryParameter(_serializers, assignedDepartmentIdPeriodSpecified, const FullType(bool)),
      if (assignedDepartmentIdPeriodIn != null) r'assignedDepartmentId.in': encodeCollectionQueryParameter<int>(_serializers, assignedDepartmentIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (assignedDepartmentIdPeriodNotIn != null) r'assignedDepartmentId.notIn': encodeCollectionQueryParameter<int>(_serializers, assignedDepartmentIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (duplicateTicketIdPeriodGreaterThan != null) r'duplicateTicketId.greaterThan': encodeQueryParameter(_serializers, duplicateTicketIdPeriodGreaterThan, const FullType(int)),
      if (duplicateTicketIdPeriodLessThan != null) r'duplicateTicketId.lessThan': encodeQueryParameter(_serializers, duplicateTicketIdPeriodLessThan, const FullType(int)),
      if (duplicateTicketIdPeriodGreaterThanOrEqual != null) r'duplicateTicketId.greaterThanOrEqual': encodeQueryParameter(_serializers, duplicateTicketIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (duplicateTicketIdPeriodLessThanOrEqual != null) r'duplicateTicketId.lessThanOrEqual': encodeQueryParameter(_serializers, duplicateTicketIdPeriodLessThanOrEqual, const FullType(int)),
      if (duplicateTicketIdPeriodEquals != null) r'duplicateTicketId.equals': encodeQueryParameter(_serializers, duplicateTicketIdPeriodEquals, const FullType(int)),
      if (duplicateTicketIdPeriodNotEquals != null) r'duplicateTicketId.notEquals': encodeQueryParameter(_serializers, duplicateTicketIdPeriodNotEquals, const FullType(int)),
      if (duplicateTicketIdPeriodSpecified != null) r'duplicateTicketId.specified': encodeQueryParameter(_serializers, duplicateTicketIdPeriodSpecified, const FullType(bool)),
      if (duplicateTicketIdPeriodIn != null) r'duplicateTicketId.in': encodeCollectionQueryParameter<int>(_serializers, duplicateTicketIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (duplicateTicketIdPeriodNotIn != null) r'duplicateTicketId.notIn': encodeCollectionQueryParameter<int>(_serializers, duplicateTicketIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (latitude != null) r'latitude': encodeQueryParameter(_serializers, latitude, const FullType(double)),
      if (longitude != null) r'longitude': encodeQueryParameter(_serializers, longitude, const FullType(double)),
      if (radiusKm != null) r'radiusKm': encodeQueryParameter(_serializers, radiusKm, const FullType(double)),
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

    BuiltList<TicketDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(TicketDTO)]),
      ) as BuiltList<TicketDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<TicketDTO>>(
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

  /// getTicket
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
  /// Returns a [Future] containing a [Response] with a [TicketDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TicketDTO>> getTicket({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/tickets/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

    TicketDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(TicketDTO),
      ) as TicketDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TicketDTO>(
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

  /// partialUpdateTicket
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [ticketDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [TicketDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TicketDTO>> partialUpdateTicket({ 
    required int id,
    required TicketDTO ticketDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/tickets/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(TicketDTO);
      _bodyData = _serializers.serialize(ticketDTO, specifiedType: _type);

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

    TicketDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(TicketDTO),
      ) as TicketDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TicketDTO>(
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

  /// updateTicket
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [ticketDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [TicketDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TicketDTO>> updateTicket({ 
    required int id,
    required TicketDTO ticketDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/tickets/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(TicketDTO);
      _bodyData = _serializers.serialize(ticketDTO, specifiedType: _type);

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

    TicketDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(TicketDTO),
      ) as TicketDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TicketDTO>(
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
