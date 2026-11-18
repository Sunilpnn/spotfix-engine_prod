//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/work_plan_dto.dart';

class WorkPlanResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const WorkPlanResourceApi(this._dio, this._serializers);

  /// countWorkPlans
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
  /// * [estimatedCostPeriodGreaterThan] 
  /// * [estimatedCostPeriodLessThan] 
  /// * [estimatedCostPeriodGreaterThanOrEqual] 
  /// * [estimatedCostPeriodLessThanOrEqual] 
  /// * [estimatedCostPeriodEquals] 
  /// * [estimatedCostPeriodNotEquals] 
  /// * [estimatedCostPeriodSpecified] 
  /// * [estimatedCostPeriodIn] 
  /// * [estimatedCostPeriodNotIn] 
  /// * [startedDatePeriodGreaterThan] 
  /// * [startedDatePeriodLessThan] 
  /// * [startedDatePeriodGreaterThanOrEqual] 
  /// * [startedDatePeriodLessThanOrEqual] 
  /// * [startedDatePeriodEquals] 
  /// * [startedDatePeriodNotEquals] 
  /// * [startedDatePeriodSpecified] 
  /// * [startedDatePeriodIn] 
  /// * [startedDatePeriodNotIn] 
  /// * [expectedCompletionDatePeriodGreaterThan] 
  /// * [expectedCompletionDatePeriodLessThan] 
  /// * [expectedCompletionDatePeriodGreaterThanOrEqual] 
  /// * [expectedCompletionDatePeriodLessThanOrEqual] 
  /// * [expectedCompletionDatePeriodEquals] 
  /// * [expectedCompletionDatePeriodNotEquals] 
  /// * [expectedCompletionDatePeriodSpecified] 
  /// * [expectedCompletionDatePeriodIn] 
  /// * [expectedCompletionDatePeriodNotIn] 
  /// * [actualCompletionDatePeriodGreaterThan] 
  /// * [actualCompletionDatePeriodLessThan] 
  /// * [actualCompletionDatePeriodGreaterThanOrEqual] 
  /// * [actualCompletionDatePeriodLessThanOrEqual] 
  /// * [actualCompletionDatePeriodEquals] 
  /// * [actualCompletionDatePeriodNotEquals] 
  /// * [actualCompletionDatePeriodSpecified] 
  /// * [actualCompletionDatePeriodIn] 
  /// * [actualCompletionDatePeriodNotIn] 
  /// * [completionPercentagePeriodGreaterThan] 
  /// * [completionPercentagePeriodLessThan] 
  /// * [completionPercentagePeriodGreaterThanOrEqual] 
  /// * [completionPercentagePeriodLessThanOrEqual] 
  /// * [completionPercentagePeriodEquals] 
  /// * [completionPercentagePeriodNotEquals] 
  /// * [completionPercentagePeriodSpecified] 
  /// * [completionPercentagePeriodIn] 
  /// * [completionPercentagePeriodNotIn] 
  /// * [statusPeriodEquals] 
  /// * [statusPeriodNotEquals] 
  /// * [statusPeriodSpecified] 
  /// * [statusPeriodIn] 
  /// * [statusPeriodNotIn] 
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
  /// * [departmentIdPeriodGreaterThan] 
  /// * [departmentIdPeriodLessThan] 
  /// * [departmentIdPeriodGreaterThanOrEqual] 
  /// * [departmentIdPeriodLessThanOrEqual] 
  /// * [departmentIdPeriodEquals] 
  /// * [departmentIdPeriodNotEquals] 
  /// * [departmentIdPeriodSpecified] 
  /// * [departmentIdPeriodIn] 
  /// * [departmentIdPeriodNotIn] 
  /// * [wardBudgetAllocationIdPeriodGreaterThan] 
  /// * [wardBudgetAllocationIdPeriodLessThan] 
  /// * [wardBudgetAllocationIdPeriodGreaterThanOrEqual] 
  /// * [wardBudgetAllocationIdPeriodLessThanOrEqual] 
  /// * [wardBudgetAllocationIdPeriodEquals] 
  /// * [wardBudgetAllocationIdPeriodNotEquals] 
  /// * [wardBudgetAllocationIdPeriodSpecified] 
  /// * [wardBudgetAllocationIdPeriodIn] 
  /// * [wardBudgetAllocationIdPeriodNotIn] 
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
  Future<Response<int>> countWorkPlans({ 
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
    num? estimatedCostPeriodGreaterThan,
    num? estimatedCostPeriodLessThan,
    num? estimatedCostPeriodGreaterThanOrEqual,
    num? estimatedCostPeriodLessThanOrEqual,
    num? estimatedCostPeriodEquals,
    num? estimatedCostPeriodNotEquals,
    bool? estimatedCostPeriodSpecified,
    BuiltList<num>? estimatedCostPeriodIn,
    BuiltList<num>? estimatedCostPeriodNotIn,
    DateTime? startedDatePeriodGreaterThan,
    DateTime? startedDatePeriodLessThan,
    DateTime? startedDatePeriodGreaterThanOrEqual,
    DateTime? startedDatePeriodLessThanOrEqual,
    DateTime? startedDatePeriodEquals,
    DateTime? startedDatePeriodNotEquals,
    bool? startedDatePeriodSpecified,
    BuiltList<DateTime>? startedDatePeriodIn,
    BuiltList<DateTime>? startedDatePeriodNotIn,
    DateTime? expectedCompletionDatePeriodGreaterThan,
    DateTime? expectedCompletionDatePeriodLessThan,
    DateTime? expectedCompletionDatePeriodGreaterThanOrEqual,
    DateTime? expectedCompletionDatePeriodLessThanOrEqual,
    DateTime? expectedCompletionDatePeriodEquals,
    DateTime? expectedCompletionDatePeriodNotEquals,
    bool? expectedCompletionDatePeriodSpecified,
    BuiltList<DateTime>? expectedCompletionDatePeriodIn,
    BuiltList<DateTime>? expectedCompletionDatePeriodNotIn,
    DateTime? actualCompletionDatePeriodGreaterThan,
    DateTime? actualCompletionDatePeriodLessThan,
    DateTime? actualCompletionDatePeriodGreaterThanOrEqual,
    DateTime? actualCompletionDatePeriodLessThanOrEqual,
    DateTime? actualCompletionDatePeriodEquals,
    DateTime? actualCompletionDatePeriodNotEquals,
    bool? actualCompletionDatePeriodSpecified,
    BuiltList<DateTime>? actualCompletionDatePeriodIn,
    BuiltList<DateTime>? actualCompletionDatePeriodNotIn,
    int? completionPercentagePeriodGreaterThan,
    int? completionPercentagePeriodLessThan,
    int? completionPercentagePeriodGreaterThanOrEqual,
    int? completionPercentagePeriodLessThanOrEqual,
    int? completionPercentagePeriodEquals,
    int? completionPercentagePeriodNotEquals,
    bool? completionPercentagePeriodSpecified,
    BuiltList<int>? completionPercentagePeriodIn,
    BuiltList<int>? completionPercentagePeriodNotIn,
    String? statusPeriodEquals,
    String? statusPeriodNotEquals,
    bool? statusPeriodSpecified,
    BuiltList<String>? statusPeriodIn,
    BuiltList<String>? statusPeriodNotIn,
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
    int? departmentIdPeriodGreaterThan,
    int? departmentIdPeriodLessThan,
    int? departmentIdPeriodGreaterThanOrEqual,
    int? departmentIdPeriodLessThanOrEqual,
    int? departmentIdPeriodEquals,
    int? departmentIdPeriodNotEquals,
    bool? departmentIdPeriodSpecified,
    BuiltList<int>? departmentIdPeriodIn,
    BuiltList<int>? departmentIdPeriodNotIn,
    int? wardBudgetAllocationIdPeriodGreaterThan,
    int? wardBudgetAllocationIdPeriodLessThan,
    int? wardBudgetAllocationIdPeriodGreaterThanOrEqual,
    int? wardBudgetAllocationIdPeriodLessThanOrEqual,
    int? wardBudgetAllocationIdPeriodEquals,
    int? wardBudgetAllocationIdPeriodNotEquals,
    bool? wardBudgetAllocationIdPeriodSpecified,
    BuiltList<int>? wardBudgetAllocationIdPeriodIn,
    BuiltList<int>? wardBudgetAllocationIdPeriodNotIn,
    bool? distinct,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/work-plans/count';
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
      if (estimatedCostPeriodGreaterThan != null) r'estimatedCost.greaterThan': encodeQueryParameter(_serializers, estimatedCostPeriodGreaterThan, const FullType(num)),
      if (estimatedCostPeriodLessThan != null) r'estimatedCost.lessThan': encodeQueryParameter(_serializers, estimatedCostPeriodLessThan, const FullType(num)),
      if (estimatedCostPeriodGreaterThanOrEqual != null) r'estimatedCost.greaterThanOrEqual': encodeQueryParameter(_serializers, estimatedCostPeriodGreaterThanOrEqual, const FullType(num)),
      if (estimatedCostPeriodLessThanOrEqual != null) r'estimatedCost.lessThanOrEqual': encodeQueryParameter(_serializers, estimatedCostPeriodLessThanOrEqual, const FullType(num)),
      if (estimatedCostPeriodEquals != null) r'estimatedCost.equals': encodeQueryParameter(_serializers, estimatedCostPeriodEquals, const FullType(num)),
      if (estimatedCostPeriodNotEquals != null) r'estimatedCost.notEquals': encodeQueryParameter(_serializers, estimatedCostPeriodNotEquals, const FullType(num)),
      if (estimatedCostPeriodSpecified != null) r'estimatedCost.specified': encodeQueryParameter(_serializers, estimatedCostPeriodSpecified, const FullType(bool)),
      if (estimatedCostPeriodIn != null) r'estimatedCost.in': encodeCollectionQueryParameter<num>(_serializers, estimatedCostPeriodIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (estimatedCostPeriodNotIn != null) r'estimatedCost.notIn': encodeCollectionQueryParameter<num>(_serializers, estimatedCostPeriodNotIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (startedDatePeriodGreaterThan != null) r'startedDate.greaterThan': encodeQueryParameter(_serializers, startedDatePeriodGreaterThan, const FullType(DateTime)),
      if (startedDatePeriodLessThan != null) r'startedDate.lessThan': encodeQueryParameter(_serializers, startedDatePeriodLessThan, const FullType(DateTime)),
      if (startedDatePeriodGreaterThanOrEqual != null) r'startedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, startedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (startedDatePeriodLessThanOrEqual != null) r'startedDate.lessThanOrEqual': encodeQueryParameter(_serializers, startedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (startedDatePeriodEquals != null) r'startedDate.equals': encodeQueryParameter(_serializers, startedDatePeriodEquals, const FullType(DateTime)),
      if (startedDatePeriodNotEquals != null) r'startedDate.notEquals': encodeQueryParameter(_serializers, startedDatePeriodNotEquals, const FullType(DateTime)),
      if (startedDatePeriodSpecified != null) r'startedDate.specified': encodeQueryParameter(_serializers, startedDatePeriodSpecified, const FullType(bool)),
      if (startedDatePeriodIn != null) r'startedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, startedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (startedDatePeriodNotIn != null) r'startedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, startedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (expectedCompletionDatePeriodGreaterThan != null) r'expectedCompletionDate.greaterThan': encodeQueryParameter(_serializers, expectedCompletionDatePeriodGreaterThan, const FullType(DateTime)),
      if (expectedCompletionDatePeriodLessThan != null) r'expectedCompletionDate.lessThan': encodeQueryParameter(_serializers, expectedCompletionDatePeriodLessThan, const FullType(DateTime)),
      if (expectedCompletionDatePeriodGreaterThanOrEqual != null) r'expectedCompletionDate.greaterThanOrEqual': encodeQueryParameter(_serializers, expectedCompletionDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (expectedCompletionDatePeriodLessThanOrEqual != null) r'expectedCompletionDate.lessThanOrEqual': encodeQueryParameter(_serializers, expectedCompletionDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (expectedCompletionDatePeriodEquals != null) r'expectedCompletionDate.equals': encodeQueryParameter(_serializers, expectedCompletionDatePeriodEquals, const FullType(DateTime)),
      if (expectedCompletionDatePeriodNotEquals != null) r'expectedCompletionDate.notEquals': encodeQueryParameter(_serializers, expectedCompletionDatePeriodNotEquals, const FullType(DateTime)),
      if (expectedCompletionDatePeriodSpecified != null) r'expectedCompletionDate.specified': encodeQueryParameter(_serializers, expectedCompletionDatePeriodSpecified, const FullType(bool)),
      if (expectedCompletionDatePeriodIn != null) r'expectedCompletionDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, expectedCompletionDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (expectedCompletionDatePeriodNotIn != null) r'expectedCompletionDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, expectedCompletionDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (actualCompletionDatePeriodGreaterThan != null) r'actualCompletionDate.greaterThan': encodeQueryParameter(_serializers, actualCompletionDatePeriodGreaterThan, const FullType(DateTime)),
      if (actualCompletionDatePeriodLessThan != null) r'actualCompletionDate.lessThan': encodeQueryParameter(_serializers, actualCompletionDatePeriodLessThan, const FullType(DateTime)),
      if (actualCompletionDatePeriodGreaterThanOrEqual != null) r'actualCompletionDate.greaterThanOrEqual': encodeQueryParameter(_serializers, actualCompletionDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (actualCompletionDatePeriodLessThanOrEqual != null) r'actualCompletionDate.lessThanOrEqual': encodeQueryParameter(_serializers, actualCompletionDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (actualCompletionDatePeriodEquals != null) r'actualCompletionDate.equals': encodeQueryParameter(_serializers, actualCompletionDatePeriodEquals, const FullType(DateTime)),
      if (actualCompletionDatePeriodNotEquals != null) r'actualCompletionDate.notEquals': encodeQueryParameter(_serializers, actualCompletionDatePeriodNotEquals, const FullType(DateTime)),
      if (actualCompletionDatePeriodSpecified != null) r'actualCompletionDate.specified': encodeQueryParameter(_serializers, actualCompletionDatePeriodSpecified, const FullType(bool)),
      if (actualCompletionDatePeriodIn != null) r'actualCompletionDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, actualCompletionDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (actualCompletionDatePeriodNotIn != null) r'actualCompletionDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, actualCompletionDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (completionPercentagePeriodGreaterThan != null) r'completionPercentage.greaterThan': encodeQueryParameter(_serializers, completionPercentagePeriodGreaterThan, const FullType(int)),
      if (completionPercentagePeriodLessThan != null) r'completionPercentage.lessThan': encodeQueryParameter(_serializers, completionPercentagePeriodLessThan, const FullType(int)),
      if (completionPercentagePeriodGreaterThanOrEqual != null) r'completionPercentage.greaterThanOrEqual': encodeQueryParameter(_serializers, completionPercentagePeriodGreaterThanOrEqual, const FullType(int)),
      if (completionPercentagePeriodLessThanOrEqual != null) r'completionPercentage.lessThanOrEqual': encodeQueryParameter(_serializers, completionPercentagePeriodLessThanOrEqual, const FullType(int)),
      if (completionPercentagePeriodEquals != null) r'completionPercentage.equals': encodeQueryParameter(_serializers, completionPercentagePeriodEquals, const FullType(int)),
      if (completionPercentagePeriodNotEquals != null) r'completionPercentage.notEquals': encodeQueryParameter(_serializers, completionPercentagePeriodNotEquals, const FullType(int)),
      if (completionPercentagePeriodSpecified != null) r'completionPercentage.specified': encodeQueryParameter(_serializers, completionPercentagePeriodSpecified, const FullType(bool)),
      if (completionPercentagePeriodIn != null) r'completionPercentage.in': encodeCollectionQueryParameter<int>(_serializers, completionPercentagePeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (completionPercentagePeriodNotIn != null) r'completionPercentage.notIn': encodeCollectionQueryParameter<int>(_serializers, completionPercentagePeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (statusPeriodEquals != null) r'status.equals': encodeQueryParameter(_serializers, statusPeriodEquals, const FullType(String)),
      if (statusPeriodNotEquals != null) r'status.notEquals': encodeQueryParameter(_serializers, statusPeriodNotEquals, const FullType(String)),
      if (statusPeriodSpecified != null) r'status.specified': encodeQueryParameter(_serializers, statusPeriodSpecified, const FullType(bool)),
      if (statusPeriodIn != null) r'status.in': encodeCollectionQueryParameter<String>(_serializers, statusPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (statusPeriodNotIn != null) r'status.notIn': encodeCollectionQueryParameter<String>(_serializers, statusPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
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
      if (departmentIdPeriodGreaterThan != null) r'departmentId.greaterThan': encodeQueryParameter(_serializers, departmentIdPeriodGreaterThan, const FullType(int)),
      if (departmentIdPeriodLessThan != null) r'departmentId.lessThan': encodeQueryParameter(_serializers, departmentIdPeriodLessThan, const FullType(int)),
      if (departmentIdPeriodGreaterThanOrEqual != null) r'departmentId.greaterThanOrEqual': encodeQueryParameter(_serializers, departmentIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (departmentIdPeriodLessThanOrEqual != null) r'departmentId.lessThanOrEqual': encodeQueryParameter(_serializers, departmentIdPeriodLessThanOrEqual, const FullType(int)),
      if (departmentIdPeriodEquals != null) r'departmentId.equals': encodeQueryParameter(_serializers, departmentIdPeriodEquals, const FullType(int)),
      if (departmentIdPeriodNotEquals != null) r'departmentId.notEquals': encodeQueryParameter(_serializers, departmentIdPeriodNotEquals, const FullType(int)),
      if (departmentIdPeriodSpecified != null) r'departmentId.specified': encodeQueryParameter(_serializers, departmentIdPeriodSpecified, const FullType(bool)),
      if (departmentIdPeriodIn != null) r'departmentId.in': encodeCollectionQueryParameter<int>(_serializers, departmentIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (departmentIdPeriodNotIn != null) r'departmentId.notIn': encodeCollectionQueryParameter<int>(_serializers, departmentIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardBudgetAllocationIdPeriodGreaterThan != null) r'wardBudgetAllocationId.greaterThan': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodGreaterThan, const FullType(int)),
      if (wardBudgetAllocationIdPeriodLessThan != null) r'wardBudgetAllocationId.lessThan': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodLessThan, const FullType(int)),
      if (wardBudgetAllocationIdPeriodGreaterThanOrEqual != null) r'wardBudgetAllocationId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardBudgetAllocationIdPeriodLessThanOrEqual != null) r'wardBudgetAllocationId.lessThanOrEqual': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardBudgetAllocationIdPeriodEquals != null) r'wardBudgetAllocationId.equals': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodEquals, const FullType(int)),
      if (wardBudgetAllocationIdPeriodNotEquals != null) r'wardBudgetAllocationId.notEquals': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodNotEquals, const FullType(int)),
      if (wardBudgetAllocationIdPeriodSpecified != null) r'wardBudgetAllocationId.specified': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodSpecified, const FullType(bool)),
      if (wardBudgetAllocationIdPeriodIn != null) r'wardBudgetAllocationId.in': encodeCollectionQueryParameter<int>(_serializers, wardBudgetAllocationIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardBudgetAllocationIdPeriodNotIn != null) r'wardBudgetAllocationId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardBudgetAllocationIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

  /// createWorkPlan
  /// 
  ///
  /// Parameters:
  /// * [workPlanDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [WorkPlanDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WorkPlanDTO>> createWorkPlan({ 
    required WorkPlanDTO workPlanDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/work-plans';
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
      const _type = FullType(WorkPlanDTO);
      _bodyData = _serializers.serialize(workPlanDTO, specifiedType: _type);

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

    WorkPlanDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WorkPlanDTO),
      ) as WorkPlanDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WorkPlanDTO>(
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

  /// deleteWorkPlan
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
  Future<Response<void>> deleteWorkPlan({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/work-plans/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

  /// getAllWorkPlans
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
  /// * [estimatedCostPeriodGreaterThan] 
  /// * [estimatedCostPeriodLessThan] 
  /// * [estimatedCostPeriodGreaterThanOrEqual] 
  /// * [estimatedCostPeriodLessThanOrEqual] 
  /// * [estimatedCostPeriodEquals] 
  /// * [estimatedCostPeriodNotEquals] 
  /// * [estimatedCostPeriodSpecified] 
  /// * [estimatedCostPeriodIn] 
  /// * [estimatedCostPeriodNotIn] 
  /// * [startedDatePeriodGreaterThan] 
  /// * [startedDatePeriodLessThan] 
  /// * [startedDatePeriodGreaterThanOrEqual] 
  /// * [startedDatePeriodLessThanOrEqual] 
  /// * [startedDatePeriodEquals] 
  /// * [startedDatePeriodNotEquals] 
  /// * [startedDatePeriodSpecified] 
  /// * [startedDatePeriodIn] 
  /// * [startedDatePeriodNotIn] 
  /// * [expectedCompletionDatePeriodGreaterThan] 
  /// * [expectedCompletionDatePeriodLessThan] 
  /// * [expectedCompletionDatePeriodGreaterThanOrEqual] 
  /// * [expectedCompletionDatePeriodLessThanOrEqual] 
  /// * [expectedCompletionDatePeriodEquals] 
  /// * [expectedCompletionDatePeriodNotEquals] 
  /// * [expectedCompletionDatePeriodSpecified] 
  /// * [expectedCompletionDatePeriodIn] 
  /// * [expectedCompletionDatePeriodNotIn] 
  /// * [actualCompletionDatePeriodGreaterThan] 
  /// * [actualCompletionDatePeriodLessThan] 
  /// * [actualCompletionDatePeriodGreaterThanOrEqual] 
  /// * [actualCompletionDatePeriodLessThanOrEqual] 
  /// * [actualCompletionDatePeriodEquals] 
  /// * [actualCompletionDatePeriodNotEquals] 
  /// * [actualCompletionDatePeriodSpecified] 
  /// * [actualCompletionDatePeriodIn] 
  /// * [actualCompletionDatePeriodNotIn] 
  /// * [completionPercentagePeriodGreaterThan] 
  /// * [completionPercentagePeriodLessThan] 
  /// * [completionPercentagePeriodGreaterThanOrEqual] 
  /// * [completionPercentagePeriodLessThanOrEqual] 
  /// * [completionPercentagePeriodEquals] 
  /// * [completionPercentagePeriodNotEquals] 
  /// * [completionPercentagePeriodSpecified] 
  /// * [completionPercentagePeriodIn] 
  /// * [completionPercentagePeriodNotIn] 
  /// * [statusPeriodEquals] 
  /// * [statusPeriodNotEquals] 
  /// * [statusPeriodSpecified] 
  /// * [statusPeriodIn] 
  /// * [statusPeriodNotIn] 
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
  /// * [departmentIdPeriodGreaterThan] 
  /// * [departmentIdPeriodLessThan] 
  /// * [departmentIdPeriodGreaterThanOrEqual] 
  /// * [departmentIdPeriodLessThanOrEqual] 
  /// * [departmentIdPeriodEquals] 
  /// * [departmentIdPeriodNotEquals] 
  /// * [departmentIdPeriodSpecified] 
  /// * [departmentIdPeriodIn] 
  /// * [departmentIdPeriodNotIn] 
  /// * [wardBudgetAllocationIdPeriodGreaterThan] 
  /// * [wardBudgetAllocationIdPeriodLessThan] 
  /// * [wardBudgetAllocationIdPeriodGreaterThanOrEqual] 
  /// * [wardBudgetAllocationIdPeriodLessThanOrEqual] 
  /// * [wardBudgetAllocationIdPeriodEquals] 
  /// * [wardBudgetAllocationIdPeriodNotEquals] 
  /// * [wardBudgetAllocationIdPeriodSpecified] 
  /// * [wardBudgetAllocationIdPeriodIn] 
  /// * [wardBudgetAllocationIdPeriodNotIn] 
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<WorkPlanDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<WorkPlanDTO>>> getAllWorkPlans({ 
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
    num? estimatedCostPeriodGreaterThan,
    num? estimatedCostPeriodLessThan,
    num? estimatedCostPeriodGreaterThanOrEqual,
    num? estimatedCostPeriodLessThanOrEqual,
    num? estimatedCostPeriodEquals,
    num? estimatedCostPeriodNotEquals,
    bool? estimatedCostPeriodSpecified,
    BuiltList<num>? estimatedCostPeriodIn,
    BuiltList<num>? estimatedCostPeriodNotIn,
    DateTime? startedDatePeriodGreaterThan,
    DateTime? startedDatePeriodLessThan,
    DateTime? startedDatePeriodGreaterThanOrEqual,
    DateTime? startedDatePeriodLessThanOrEqual,
    DateTime? startedDatePeriodEquals,
    DateTime? startedDatePeriodNotEquals,
    bool? startedDatePeriodSpecified,
    BuiltList<DateTime>? startedDatePeriodIn,
    BuiltList<DateTime>? startedDatePeriodNotIn,
    DateTime? expectedCompletionDatePeriodGreaterThan,
    DateTime? expectedCompletionDatePeriodLessThan,
    DateTime? expectedCompletionDatePeriodGreaterThanOrEqual,
    DateTime? expectedCompletionDatePeriodLessThanOrEqual,
    DateTime? expectedCompletionDatePeriodEquals,
    DateTime? expectedCompletionDatePeriodNotEquals,
    bool? expectedCompletionDatePeriodSpecified,
    BuiltList<DateTime>? expectedCompletionDatePeriodIn,
    BuiltList<DateTime>? expectedCompletionDatePeriodNotIn,
    DateTime? actualCompletionDatePeriodGreaterThan,
    DateTime? actualCompletionDatePeriodLessThan,
    DateTime? actualCompletionDatePeriodGreaterThanOrEqual,
    DateTime? actualCompletionDatePeriodLessThanOrEqual,
    DateTime? actualCompletionDatePeriodEquals,
    DateTime? actualCompletionDatePeriodNotEquals,
    bool? actualCompletionDatePeriodSpecified,
    BuiltList<DateTime>? actualCompletionDatePeriodIn,
    BuiltList<DateTime>? actualCompletionDatePeriodNotIn,
    int? completionPercentagePeriodGreaterThan,
    int? completionPercentagePeriodLessThan,
    int? completionPercentagePeriodGreaterThanOrEqual,
    int? completionPercentagePeriodLessThanOrEqual,
    int? completionPercentagePeriodEquals,
    int? completionPercentagePeriodNotEquals,
    bool? completionPercentagePeriodSpecified,
    BuiltList<int>? completionPercentagePeriodIn,
    BuiltList<int>? completionPercentagePeriodNotIn,
    String? statusPeriodEquals,
    String? statusPeriodNotEquals,
    bool? statusPeriodSpecified,
    BuiltList<String>? statusPeriodIn,
    BuiltList<String>? statusPeriodNotIn,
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
    int? departmentIdPeriodGreaterThan,
    int? departmentIdPeriodLessThan,
    int? departmentIdPeriodGreaterThanOrEqual,
    int? departmentIdPeriodLessThanOrEqual,
    int? departmentIdPeriodEquals,
    int? departmentIdPeriodNotEquals,
    bool? departmentIdPeriodSpecified,
    BuiltList<int>? departmentIdPeriodIn,
    BuiltList<int>? departmentIdPeriodNotIn,
    int? wardBudgetAllocationIdPeriodGreaterThan,
    int? wardBudgetAllocationIdPeriodLessThan,
    int? wardBudgetAllocationIdPeriodGreaterThanOrEqual,
    int? wardBudgetAllocationIdPeriodLessThanOrEqual,
    int? wardBudgetAllocationIdPeriodEquals,
    int? wardBudgetAllocationIdPeriodNotEquals,
    bool? wardBudgetAllocationIdPeriodSpecified,
    BuiltList<int>? wardBudgetAllocationIdPeriodIn,
    BuiltList<int>? wardBudgetAllocationIdPeriodNotIn,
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
    final _path = r'/api/work-plans';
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
      if (estimatedCostPeriodGreaterThan != null) r'estimatedCost.greaterThan': encodeQueryParameter(_serializers, estimatedCostPeriodGreaterThan, const FullType(num)),
      if (estimatedCostPeriodLessThan != null) r'estimatedCost.lessThan': encodeQueryParameter(_serializers, estimatedCostPeriodLessThan, const FullType(num)),
      if (estimatedCostPeriodGreaterThanOrEqual != null) r'estimatedCost.greaterThanOrEqual': encodeQueryParameter(_serializers, estimatedCostPeriodGreaterThanOrEqual, const FullType(num)),
      if (estimatedCostPeriodLessThanOrEqual != null) r'estimatedCost.lessThanOrEqual': encodeQueryParameter(_serializers, estimatedCostPeriodLessThanOrEqual, const FullType(num)),
      if (estimatedCostPeriodEquals != null) r'estimatedCost.equals': encodeQueryParameter(_serializers, estimatedCostPeriodEquals, const FullType(num)),
      if (estimatedCostPeriodNotEquals != null) r'estimatedCost.notEquals': encodeQueryParameter(_serializers, estimatedCostPeriodNotEquals, const FullType(num)),
      if (estimatedCostPeriodSpecified != null) r'estimatedCost.specified': encodeQueryParameter(_serializers, estimatedCostPeriodSpecified, const FullType(bool)),
      if (estimatedCostPeriodIn != null) r'estimatedCost.in': encodeCollectionQueryParameter<num>(_serializers, estimatedCostPeriodIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (estimatedCostPeriodNotIn != null) r'estimatedCost.notIn': encodeCollectionQueryParameter<num>(_serializers, estimatedCostPeriodNotIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (startedDatePeriodGreaterThan != null) r'startedDate.greaterThan': encodeQueryParameter(_serializers, startedDatePeriodGreaterThan, const FullType(DateTime)),
      if (startedDatePeriodLessThan != null) r'startedDate.lessThan': encodeQueryParameter(_serializers, startedDatePeriodLessThan, const FullType(DateTime)),
      if (startedDatePeriodGreaterThanOrEqual != null) r'startedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, startedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (startedDatePeriodLessThanOrEqual != null) r'startedDate.lessThanOrEqual': encodeQueryParameter(_serializers, startedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (startedDatePeriodEquals != null) r'startedDate.equals': encodeQueryParameter(_serializers, startedDatePeriodEquals, const FullType(DateTime)),
      if (startedDatePeriodNotEquals != null) r'startedDate.notEquals': encodeQueryParameter(_serializers, startedDatePeriodNotEquals, const FullType(DateTime)),
      if (startedDatePeriodSpecified != null) r'startedDate.specified': encodeQueryParameter(_serializers, startedDatePeriodSpecified, const FullType(bool)),
      if (startedDatePeriodIn != null) r'startedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, startedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (startedDatePeriodNotIn != null) r'startedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, startedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (expectedCompletionDatePeriodGreaterThan != null) r'expectedCompletionDate.greaterThan': encodeQueryParameter(_serializers, expectedCompletionDatePeriodGreaterThan, const FullType(DateTime)),
      if (expectedCompletionDatePeriodLessThan != null) r'expectedCompletionDate.lessThan': encodeQueryParameter(_serializers, expectedCompletionDatePeriodLessThan, const FullType(DateTime)),
      if (expectedCompletionDatePeriodGreaterThanOrEqual != null) r'expectedCompletionDate.greaterThanOrEqual': encodeQueryParameter(_serializers, expectedCompletionDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (expectedCompletionDatePeriodLessThanOrEqual != null) r'expectedCompletionDate.lessThanOrEqual': encodeQueryParameter(_serializers, expectedCompletionDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (expectedCompletionDatePeriodEquals != null) r'expectedCompletionDate.equals': encodeQueryParameter(_serializers, expectedCompletionDatePeriodEquals, const FullType(DateTime)),
      if (expectedCompletionDatePeriodNotEquals != null) r'expectedCompletionDate.notEquals': encodeQueryParameter(_serializers, expectedCompletionDatePeriodNotEquals, const FullType(DateTime)),
      if (expectedCompletionDatePeriodSpecified != null) r'expectedCompletionDate.specified': encodeQueryParameter(_serializers, expectedCompletionDatePeriodSpecified, const FullType(bool)),
      if (expectedCompletionDatePeriodIn != null) r'expectedCompletionDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, expectedCompletionDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (expectedCompletionDatePeriodNotIn != null) r'expectedCompletionDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, expectedCompletionDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (actualCompletionDatePeriodGreaterThan != null) r'actualCompletionDate.greaterThan': encodeQueryParameter(_serializers, actualCompletionDatePeriodGreaterThan, const FullType(DateTime)),
      if (actualCompletionDatePeriodLessThan != null) r'actualCompletionDate.lessThan': encodeQueryParameter(_serializers, actualCompletionDatePeriodLessThan, const FullType(DateTime)),
      if (actualCompletionDatePeriodGreaterThanOrEqual != null) r'actualCompletionDate.greaterThanOrEqual': encodeQueryParameter(_serializers, actualCompletionDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (actualCompletionDatePeriodLessThanOrEqual != null) r'actualCompletionDate.lessThanOrEqual': encodeQueryParameter(_serializers, actualCompletionDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (actualCompletionDatePeriodEquals != null) r'actualCompletionDate.equals': encodeQueryParameter(_serializers, actualCompletionDatePeriodEquals, const FullType(DateTime)),
      if (actualCompletionDatePeriodNotEquals != null) r'actualCompletionDate.notEquals': encodeQueryParameter(_serializers, actualCompletionDatePeriodNotEquals, const FullType(DateTime)),
      if (actualCompletionDatePeriodSpecified != null) r'actualCompletionDate.specified': encodeQueryParameter(_serializers, actualCompletionDatePeriodSpecified, const FullType(bool)),
      if (actualCompletionDatePeriodIn != null) r'actualCompletionDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, actualCompletionDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (actualCompletionDatePeriodNotIn != null) r'actualCompletionDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, actualCompletionDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (completionPercentagePeriodGreaterThan != null) r'completionPercentage.greaterThan': encodeQueryParameter(_serializers, completionPercentagePeriodGreaterThan, const FullType(int)),
      if (completionPercentagePeriodLessThan != null) r'completionPercentage.lessThan': encodeQueryParameter(_serializers, completionPercentagePeriodLessThan, const FullType(int)),
      if (completionPercentagePeriodGreaterThanOrEqual != null) r'completionPercentage.greaterThanOrEqual': encodeQueryParameter(_serializers, completionPercentagePeriodGreaterThanOrEqual, const FullType(int)),
      if (completionPercentagePeriodLessThanOrEqual != null) r'completionPercentage.lessThanOrEqual': encodeQueryParameter(_serializers, completionPercentagePeriodLessThanOrEqual, const FullType(int)),
      if (completionPercentagePeriodEquals != null) r'completionPercentage.equals': encodeQueryParameter(_serializers, completionPercentagePeriodEquals, const FullType(int)),
      if (completionPercentagePeriodNotEquals != null) r'completionPercentage.notEquals': encodeQueryParameter(_serializers, completionPercentagePeriodNotEquals, const FullType(int)),
      if (completionPercentagePeriodSpecified != null) r'completionPercentage.specified': encodeQueryParameter(_serializers, completionPercentagePeriodSpecified, const FullType(bool)),
      if (completionPercentagePeriodIn != null) r'completionPercentage.in': encodeCollectionQueryParameter<int>(_serializers, completionPercentagePeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (completionPercentagePeriodNotIn != null) r'completionPercentage.notIn': encodeCollectionQueryParameter<int>(_serializers, completionPercentagePeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (statusPeriodEquals != null) r'status.equals': encodeQueryParameter(_serializers, statusPeriodEquals, const FullType(String)),
      if (statusPeriodNotEquals != null) r'status.notEquals': encodeQueryParameter(_serializers, statusPeriodNotEquals, const FullType(String)),
      if (statusPeriodSpecified != null) r'status.specified': encodeQueryParameter(_serializers, statusPeriodSpecified, const FullType(bool)),
      if (statusPeriodIn != null) r'status.in': encodeCollectionQueryParameter<String>(_serializers, statusPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (statusPeriodNotIn != null) r'status.notIn': encodeCollectionQueryParameter<String>(_serializers, statusPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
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
      if (departmentIdPeriodGreaterThan != null) r'departmentId.greaterThan': encodeQueryParameter(_serializers, departmentIdPeriodGreaterThan, const FullType(int)),
      if (departmentIdPeriodLessThan != null) r'departmentId.lessThan': encodeQueryParameter(_serializers, departmentIdPeriodLessThan, const FullType(int)),
      if (departmentIdPeriodGreaterThanOrEqual != null) r'departmentId.greaterThanOrEqual': encodeQueryParameter(_serializers, departmentIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (departmentIdPeriodLessThanOrEqual != null) r'departmentId.lessThanOrEqual': encodeQueryParameter(_serializers, departmentIdPeriodLessThanOrEqual, const FullType(int)),
      if (departmentIdPeriodEquals != null) r'departmentId.equals': encodeQueryParameter(_serializers, departmentIdPeriodEquals, const FullType(int)),
      if (departmentIdPeriodNotEquals != null) r'departmentId.notEquals': encodeQueryParameter(_serializers, departmentIdPeriodNotEquals, const FullType(int)),
      if (departmentIdPeriodSpecified != null) r'departmentId.specified': encodeQueryParameter(_serializers, departmentIdPeriodSpecified, const FullType(bool)),
      if (departmentIdPeriodIn != null) r'departmentId.in': encodeCollectionQueryParameter<int>(_serializers, departmentIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (departmentIdPeriodNotIn != null) r'departmentId.notIn': encodeCollectionQueryParameter<int>(_serializers, departmentIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardBudgetAllocationIdPeriodGreaterThan != null) r'wardBudgetAllocationId.greaterThan': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodGreaterThan, const FullType(int)),
      if (wardBudgetAllocationIdPeriodLessThan != null) r'wardBudgetAllocationId.lessThan': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodLessThan, const FullType(int)),
      if (wardBudgetAllocationIdPeriodGreaterThanOrEqual != null) r'wardBudgetAllocationId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardBudgetAllocationIdPeriodLessThanOrEqual != null) r'wardBudgetAllocationId.lessThanOrEqual': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardBudgetAllocationIdPeriodEquals != null) r'wardBudgetAllocationId.equals': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodEquals, const FullType(int)),
      if (wardBudgetAllocationIdPeriodNotEquals != null) r'wardBudgetAllocationId.notEquals': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodNotEquals, const FullType(int)),
      if (wardBudgetAllocationIdPeriodSpecified != null) r'wardBudgetAllocationId.specified': encodeQueryParameter(_serializers, wardBudgetAllocationIdPeriodSpecified, const FullType(bool)),
      if (wardBudgetAllocationIdPeriodIn != null) r'wardBudgetAllocationId.in': encodeCollectionQueryParameter<int>(_serializers, wardBudgetAllocationIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardBudgetAllocationIdPeriodNotIn != null) r'wardBudgetAllocationId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardBudgetAllocationIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

    BuiltList<WorkPlanDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(WorkPlanDTO)]),
      ) as BuiltList<WorkPlanDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<WorkPlanDTO>>(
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

  /// getWorkPlan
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
  /// Returns a [Future] containing a [Response] with a [WorkPlanDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WorkPlanDTO>> getWorkPlan({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/work-plans/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

    WorkPlanDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WorkPlanDTO),
      ) as WorkPlanDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WorkPlanDTO>(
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

  /// partialUpdateWorkPlan
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [workPlanDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [WorkPlanDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WorkPlanDTO>> partialUpdateWorkPlan({ 
    required int id,
    required WorkPlanDTO workPlanDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/work-plans/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(WorkPlanDTO);
      _bodyData = _serializers.serialize(workPlanDTO, specifiedType: _type);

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

    WorkPlanDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WorkPlanDTO),
      ) as WorkPlanDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WorkPlanDTO>(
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

  /// updateWorkPlan
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [workPlanDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [WorkPlanDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WorkPlanDTO>> updateWorkPlan({ 
    required int id,
    required WorkPlanDTO workPlanDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/work-plans/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(WorkPlanDTO);
      _bodyData = _serializers.serialize(workPlanDTO, specifiedType: _type);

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

    WorkPlanDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WorkPlanDTO),
      ) as WorkPlanDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WorkPlanDTO>(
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
