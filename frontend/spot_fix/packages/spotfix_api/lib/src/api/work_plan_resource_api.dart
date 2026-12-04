//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/work_plan_dto.dart';

class WorkPlanResourceApi {

  final Dio _dio;

  const WorkPlanResourceApi(this._dio);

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
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? titlePeriodContains,
    String? titlePeriodDoesNotContain,
    String? titlePeriodEquals,
    String? titlePeriodNotEquals,
    bool? titlePeriodSpecified,
    List<String>? titlePeriodIn,
    List<String>? titlePeriodNotIn,
    num? estimatedCostPeriodGreaterThan,
    num? estimatedCostPeriodLessThan,
    num? estimatedCostPeriodGreaterThanOrEqual,
    num? estimatedCostPeriodLessThanOrEqual,
    num? estimatedCostPeriodEquals,
    num? estimatedCostPeriodNotEquals,
    bool? estimatedCostPeriodSpecified,
    List<num>? estimatedCostPeriodIn,
    List<num>? estimatedCostPeriodNotIn,
    DateTime? startedDatePeriodGreaterThan,
    DateTime? startedDatePeriodLessThan,
    DateTime? startedDatePeriodGreaterThanOrEqual,
    DateTime? startedDatePeriodLessThanOrEqual,
    DateTime? startedDatePeriodEquals,
    DateTime? startedDatePeriodNotEquals,
    bool? startedDatePeriodSpecified,
    List<DateTime>? startedDatePeriodIn,
    List<DateTime>? startedDatePeriodNotIn,
    DateTime? expectedCompletionDatePeriodGreaterThan,
    DateTime? expectedCompletionDatePeriodLessThan,
    DateTime? expectedCompletionDatePeriodGreaterThanOrEqual,
    DateTime? expectedCompletionDatePeriodLessThanOrEqual,
    DateTime? expectedCompletionDatePeriodEquals,
    DateTime? expectedCompletionDatePeriodNotEquals,
    bool? expectedCompletionDatePeriodSpecified,
    List<DateTime>? expectedCompletionDatePeriodIn,
    List<DateTime>? expectedCompletionDatePeriodNotIn,
    DateTime? actualCompletionDatePeriodGreaterThan,
    DateTime? actualCompletionDatePeriodLessThan,
    DateTime? actualCompletionDatePeriodGreaterThanOrEqual,
    DateTime? actualCompletionDatePeriodLessThanOrEqual,
    DateTime? actualCompletionDatePeriodEquals,
    DateTime? actualCompletionDatePeriodNotEquals,
    bool? actualCompletionDatePeriodSpecified,
    List<DateTime>? actualCompletionDatePeriodIn,
    List<DateTime>? actualCompletionDatePeriodNotIn,
    int? completionPercentagePeriodGreaterThan,
    int? completionPercentagePeriodLessThan,
    int? completionPercentagePeriodGreaterThanOrEqual,
    int? completionPercentagePeriodLessThanOrEqual,
    int? completionPercentagePeriodEquals,
    int? completionPercentagePeriodNotEquals,
    bool? completionPercentagePeriodSpecified,
    List<int>? completionPercentagePeriodIn,
    List<int>? completionPercentagePeriodNotIn,
    String? statusPeriodEquals,
    String? statusPeriodNotEquals,
    bool? statusPeriodSpecified,
    List<String>? statusPeriodIn,
    List<String>? statusPeriodNotIn,
    bool? deletedPeriodEquals,
    bool? deletedPeriodNotEquals,
    bool? deletedPeriodSpecified,
    List<bool>? deletedPeriodIn,
    List<bool>? deletedPeriodNotIn,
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
    int? departmentIdPeriodGreaterThan,
    int? departmentIdPeriodLessThan,
    int? departmentIdPeriodGreaterThanOrEqual,
    int? departmentIdPeriodLessThanOrEqual,
    int? departmentIdPeriodEquals,
    int? departmentIdPeriodNotEquals,
    bool? departmentIdPeriodSpecified,
    List<int>? departmentIdPeriodIn,
    List<int>? departmentIdPeriodNotIn,
    int? wardBudgetAllocationIdPeriodGreaterThan,
    int? wardBudgetAllocationIdPeriodLessThan,
    int? wardBudgetAllocationIdPeriodGreaterThanOrEqual,
    int? wardBudgetAllocationIdPeriodLessThanOrEqual,
    int? wardBudgetAllocationIdPeriodEquals,
    int? wardBudgetAllocationIdPeriodNotEquals,
    bool? wardBudgetAllocationIdPeriodSpecified,
    List<int>? wardBudgetAllocationIdPeriodIn,
    List<int>? wardBudgetAllocationIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (titlePeriodContains != null) r'title.contains': titlePeriodContains,
      if (titlePeriodDoesNotContain != null) r'title.doesNotContain': titlePeriodDoesNotContain,
      if (titlePeriodEquals != null) r'title.equals': titlePeriodEquals,
      if (titlePeriodNotEquals != null) r'title.notEquals': titlePeriodNotEquals,
      if (titlePeriodSpecified != null) r'title.specified': titlePeriodSpecified,
      if (titlePeriodIn != null) r'title.in': titlePeriodIn,
      if (titlePeriodNotIn != null) r'title.notIn': titlePeriodNotIn,
      if (estimatedCostPeriodGreaterThan != null) r'estimatedCost.greaterThan': estimatedCostPeriodGreaterThan,
      if (estimatedCostPeriodLessThan != null) r'estimatedCost.lessThan': estimatedCostPeriodLessThan,
      if (estimatedCostPeriodGreaterThanOrEqual != null) r'estimatedCost.greaterThanOrEqual': estimatedCostPeriodGreaterThanOrEqual,
      if (estimatedCostPeriodLessThanOrEqual != null) r'estimatedCost.lessThanOrEqual': estimatedCostPeriodLessThanOrEqual,
      if (estimatedCostPeriodEquals != null) r'estimatedCost.equals': estimatedCostPeriodEquals,
      if (estimatedCostPeriodNotEquals != null) r'estimatedCost.notEquals': estimatedCostPeriodNotEquals,
      if (estimatedCostPeriodSpecified != null) r'estimatedCost.specified': estimatedCostPeriodSpecified,
      if (estimatedCostPeriodIn != null) r'estimatedCost.in': estimatedCostPeriodIn,
      if (estimatedCostPeriodNotIn != null) r'estimatedCost.notIn': estimatedCostPeriodNotIn,
      if (startedDatePeriodGreaterThan != null) r'startedDate.greaterThan': startedDatePeriodGreaterThan,
      if (startedDatePeriodLessThan != null) r'startedDate.lessThan': startedDatePeriodLessThan,
      if (startedDatePeriodGreaterThanOrEqual != null) r'startedDate.greaterThanOrEqual': startedDatePeriodGreaterThanOrEqual,
      if (startedDatePeriodLessThanOrEqual != null) r'startedDate.lessThanOrEqual': startedDatePeriodLessThanOrEqual,
      if (startedDatePeriodEquals != null) r'startedDate.equals': startedDatePeriodEquals,
      if (startedDatePeriodNotEquals != null) r'startedDate.notEquals': startedDatePeriodNotEquals,
      if (startedDatePeriodSpecified != null) r'startedDate.specified': startedDatePeriodSpecified,
      if (startedDatePeriodIn != null) r'startedDate.in': startedDatePeriodIn,
      if (startedDatePeriodNotIn != null) r'startedDate.notIn': startedDatePeriodNotIn,
      if (expectedCompletionDatePeriodGreaterThan != null) r'expectedCompletionDate.greaterThan': expectedCompletionDatePeriodGreaterThan,
      if (expectedCompletionDatePeriodLessThan != null) r'expectedCompletionDate.lessThan': expectedCompletionDatePeriodLessThan,
      if (expectedCompletionDatePeriodGreaterThanOrEqual != null) r'expectedCompletionDate.greaterThanOrEqual': expectedCompletionDatePeriodGreaterThanOrEqual,
      if (expectedCompletionDatePeriodLessThanOrEqual != null) r'expectedCompletionDate.lessThanOrEqual': expectedCompletionDatePeriodLessThanOrEqual,
      if (expectedCompletionDatePeriodEquals != null) r'expectedCompletionDate.equals': expectedCompletionDatePeriodEquals,
      if (expectedCompletionDatePeriodNotEquals != null) r'expectedCompletionDate.notEquals': expectedCompletionDatePeriodNotEquals,
      if (expectedCompletionDatePeriodSpecified != null) r'expectedCompletionDate.specified': expectedCompletionDatePeriodSpecified,
      if (expectedCompletionDatePeriodIn != null) r'expectedCompletionDate.in': expectedCompletionDatePeriodIn,
      if (expectedCompletionDatePeriodNotIn != null) r'expectedCompletionDate.notIn': expectedCompletionDatePeriodNotIn,
      if (actualCompletionDatePeriodGreaterThan != null) r'actualCompletionDate.greaterThan': actualCompletionDatePeriodGreaterThan,
      if (actualCompletionDatePeriodLessThan != null) r'actualCompletionDate.lessThan': actualCompletionDatePeriodLessThan,
      if (actualCompletionDatePeriodGreaterThanOrEqual != null) r'actualCompletionDate.greaterThanOrEqual': actualCompletionDatePeriodGreaterThanOrEqual,
      if (actualCompletionDatePeriodLessThanOrEqual != null) r'actualCompletionDate.lessThanOrEqual': actualCompletionDatePeriodLessThanOrEqual,
      if (actualCompletionDatePeriodEquals != null) r'actualCompletionDate.equals': actualCompletionDatePeriodEquals,
      if (actualCompletionDatePeriodNotEquals != null) r'actualCompletionDate.notEquals': actualCompletionDatePeriodNotEquals,
      if (actualCompletionDatePeriodSpecified != null) r'actualCompletionDate.specified': actualCompletionDatePeriodSpecified,
      if (actualCompletionDatePeriodIn != null) r'actualCompletionDate.in': actualCompletionDatePeriodIn,
      if (actualCompletionDatePeriodNotIn != null) r'actualCompletionDate.notIn': actualCompletionDatePeriodNotIn,
      if (completionPercentagePeriodGreaterThan != null) r'completionPercentage.greaterThan': completionPercentagePeriodGreaterThan,
      if (completionPercentagePeriodLessThan != null) r'completionPercentage.lessThan': completionPercentagePeriodLessThan,
      if (completionPercentagePeriodGreaterThanOrEqual != null) r'completionPercentage.greaterThanOrEqual': completionPercentagePeriodGreaterThanOrEqual,
      if (completionPercentagePeriodLessThanOrEqual != null) r'completionPercentage.lessThanOrEqual': completionPercentagePeriodLessThanOrEqual,
      if (completionPercentagePeriodEquals != null) r'completionPercentage.equals': completionPercentagePeriodEquals,
      if (completionPercentagePeriodNotEquals != null) r'completionPercentage.notEquals': completionPercentagePeriodNotEquals,
      if (completionPercentagePeriodSpecified != null) r'completionPercentage.specified': completionPercentagePeriodSpecified,
      if (completionPercentagePeriodIn != null) r'completionPercentage.in': completionPercentagePeriodIn,
      if (completionPercentagePeriodNotIn != null) r'completionPercentage.notIn': completionPercentagePeriodNotIn,
      if (statusPeriodEquals != null) r'status.equals': statusPeriodEquals,
      if (statusPeriodNotEquals != null) r'status.notEquals': statusPeriodNotEquals,
      if (statusPeriodSpecified != null) r'status.specified': statusPeriodSpecified,
      if (statusPeriodIn != null) r'status.in': statusPeriodIn,
      if (statusPeriodNotIn != null) r'status.notIn': statusPeriodNotIn,
      if (deletedPeriodEquals != null) r'deleted.equals': deletedPeriodEquals,
      if (deletedPeriodNotEquals != null) r'deleted.notEquals': deletedPeriodNotEquals,
      if (deletedPeriodSpecified != null) r'deleted.specified': deletedPeriodSpecified,
      if (deletedPeriodIn != null) r'deleted.in': deletedPeriodIn,
      if (deletedPeriodNotIn != null) r'deleted.notIn': deletedPeriodNotIn,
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
      if (departmentIdPeriodGreaterThan != null) r'departmentId.greaterThan': departmentIdPeriodGreaterThan,
      if (departmentIdPeriodLessThan != null) r'departmentId.lessThan': departmentIdPeriodLessThan,
      if (departmentIdPeriodGreaterThanOrEqual != null) r'departmentId.greaterThanOrEqual': departmentIdPeriodGreaterThanOrEqual,
      if (departmentIdPeriodLessThanOrEqual != null) r'departmentId.lessThanOrEqual': departmentIdPeriodLessThanOrEqual,
      if (departmentIdPeriodEquals != null) r'departmentId.equals': departmentIdPeriodEquals,
      if (departmentIdPeriodNotEquals != null) r'departmentId.notEquals': departmentIdPeriodNotEquals,
      if (departmentIdPeriodSpecified != null) r'departmentId.specified': departmentIdPeriodSpecified,
      if (departmentIdPeriodIn != null) r'departmentId.in': departmentIdPeriodIn,
      if (departmentIdPeriodNotIn != null) r'departmentId.notIn': departmentIdPeriodNotIn,
      if (wardBudgetAllocationIdPeriodGreaterThan != null) r'wardBudgetAllocationId.greaterThan': wardBudgetAllocationIdPeriodGreaterThan,
      if (wardBudgetAllocationIdPeriodLessThan != null) r'wardBudgetAllocationId.lessThan': wardBudgetAllocationIdPeriodLessThan,
      if (wardBudgetAllocationIdPeriodGreaterThanOrEqual != null) r'wardBudgetAllocationId.greaterThanOrEqual': wardBudgetAllocationIdPeriodGreaterThanOrEqual,
      if (wardBudgetAllocationIdPeriodLessThanOrEqual != null) r'wardBudgetAllocationId.lessThanOrEqual': wardBudgetAllocationIdPeriodLessThanOrEqual,
      if (wardBudgetAllocationIdPeriodEquals != null) r'wardBudgetAllocationId.equals': wardBudgetAllocationIdPeriodEquals,
      if (wardBudgetAllocationIdPeriodNotEquals != null) r'wardBudgetAllocationId.notEquals': wardBudgetAllocationIdPeriodNotEquals,
      if (wardBudgetAllocationIdPeriodSpecified != null) r'wardBudgetAllocationId.specified': wardBudgetAllocationIdPeriodSpecified,
      if (wardBudgetAllocationIdPeriodIn != null) r'wardBudgetAllocationId.in': wardBudgetAllocationIdPeriodIn,
      if (wardBudgetAllocationIdPeriodNotIn != null) r'wardBudgetAllocationId.notIn': wardBudgetAllocationIdPeriodNotIn,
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
_bodyData=jsonEncode(workPlanDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WorkPlanDTO, WorkPlanDTO>(rawData, 'WorkPlanDTO', growable: true);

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
    final _path = r'/api/work-plans/{id}'.replaceAll('{' r'id' '}', id.toString());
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
  /// Returns a [Future] containing a [Response] with a [List<WorkPlanDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<WorkPlanDTO>>> getAllWorkPlans({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? titlePeriodContains,
    String? titlePeriodDoesNotContain,
    String? titlePeriodEquals,
    String? titlePeriodNotEquals,
    bool? titlePeriodSpecified,
    List<String>? titlePeriodIn,
    List<String>? titlePeriodNotIn,
    num? estimatedCostPeriodGreaterThan,
    num? estimatedCostPeriodLessThan,
    num? estimatedCostPeriodGreaterThanOrEqual,
    num? estimatedCostPeriodLessThanOrEqual,
    num? estimatedCostPeriodEquals,
    num? estimatedCostPeriodNotEquals,
    bool? estimatedCostPeriodSpecified,
    List<num>? estimatedCostPeriodIn,
    List<num>? estimatedCostPeriodNotIn,
    DateTime? startedDatePeriodGreaterThan,
    DateTime? startedDatePeriodLessThan,
    DateTime? startedDatePeriodGreaterThanOrEqual,
    DateTime? startedDatePeriodLessThanOrEqual,
    DateTime? startedDatePeriodEquals,
    DateTime? startedDatePeriodNotEquals,
    bool? startedDatePeriodSpecified,
    List<DateTime>? startedDatePeriodIn,
    List<DateTime>? startedDatePeriodNotIn,
    DateTime? expectedCompletionDatePeriodGreaterThan,
    DateTime? expectedCompletionDatePeriodLessThan,
    DateTime? expectedCompletionDatePeriodGreaterThanOrEqual,
    DateTime? expectedCompletionDatePeriodLessThanOrEqual,
    DateTime? expectedCompletionDatePeriodEquals,
    DateTime? expectedCompletionDatePeriodNotEquals,
    bool? expectedCompletionDatePeriodSpecified,
    List<DateTime>? expectedCompletionDatePeriodIn,
    List<DateTime>? expectedCompletionDatePeriodNotIn,
    DateTime? actualCompletionDatePeriodGreaterThan,
    DateTime? actualCompletionDatePeriodLessThan,
    DateTime? actualCompletionDatePeriodGreaterThanOrEqual,
    DateTime? actualCompletionDatePeriodLessThanOrEqual,
    DateTime? actualCompletionDatePeriodEquals,
    DateTime? actualCompletionDatePeriodNotEquals,
    bool? actualCompletionDatePeriodSpecified,
    List<DateTime>? actualCompletionDatePeriodIn,
    List<DateTime>? actualCompletionDatePeriodNotIn,
    int? completionPercentagePeriodGreaterThan,
    int? completionPercentagePeriodLessThan,
    int? completionPercentagePeriodGreaterThanOrEqual,
    int? completionPercentagePeriodLessThanOrEqual,
    int? completionPercentagePeriodEquals,
    int? completionPercentagePeriodNotEquals,
    bool? completionPercentagePeriodSpecified,
    List<int>? completionPercentagePeriodIn,
    List<int>? completionPercentagePeriodNotIn,
    String? statusPeriodEquals,
    String? statusPeriodNotEquals,
    bool? statusPeriodSpecified,
    List<String>? statusPeriodIn,
    List<String>? statusPeriodNotIn,
    bool? deletedPeriodEquals,
    bool? deletedPeriodNotEquals,
    bool? deletedPeriodSpecified,
    List<bool>? deletedPeriodIn,
    List<bool>? deletedPeriodNotIn,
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
    int? departmentIdPeriodGreaterThan,
    int? departmentIdPeriodLessThan,
    int? departmentIdPeriodGreaterThanOrEqual,
    int? departmentIdPeriodLessThanOrEqual,
    int? departmentIdPeriodEquals,
    int? departmentIdPeriodNotEquals,
    bool? departmentIdPeriodSpecified,
    List<int>? departmentIdPeriodIn,
    List<int>? departmentIdPeriodNotIn,
    int? wardBudgetAllocationIdPeriodGreaterThan,
    int? wardBudgetAllocationIdPeriodLessThan,
    int? wardBudgetAllocationIdPeriodGreaterThanOrEqual,
    int? wardBudgetAllocationIdPeriodLessThanOrEqual,
    int? wardBudgetAllocationIdPeriodEquals,
    int? wardBudgetAllocationIdPeriodNotEquals,
    bool? wardBudgetAllocationIdPeriodSpecified,
    List<int>? wardBudgetAllocationIdPeriodIn,
    List<int>? wardBudgetAllocationIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (titlePeriodContains != null) r'title.contains': titlePeriodContains,
      if (titlePeriodDoesNotContain != null) r'title.doesNotContain': titlePeriodDoesNotContain,
      if (titlePeriodEquals != null) r'title.equals': titlePeriodEquals,
      if (titlePeriodNotEquals != null) r'title.notEquals': titlePeriodNotEquals,
      if (titlePeriodSpecified != null) r'title.specified': titlePeriodSpecified,
      if (titlePeriodIn != null) r'title.in': titlePeriodIn,
      if (titlePeriodNotIn != null) r'title.notIn': titlePeriodNotIn,
      if (estimatedCostPeriodGreaterThan != null) r'estimatedCost.greaterThan': estimatedCostPeriodGreaterThan,
      if (estimatedCostPeriodLessThan != null) r'estimatedCost.lessThan': estimatedCostPeriodLessThan,
      if (estimatedCostPeriodGreaterThanOrEqual != null) r'estimatedCost.greaterThanOrEqual': estimatedCostPeriodGreaterThanOrEqual,
      if (estimatedCostPeriodLessThanOrEqual != null) r'estimatedCost.lessThanOrEqual': estimatedCostPeriodLessThanOrEqual,
      if (estimatedCostPeriodEquals != null) r'estimatedCost.equals': estimatedCostPeriodEquals,
      if (estimatedCostPeriodNotEquals != null) r'estimatedCost.notEquals': estimatedCostPeriodNotEquals,
      if (estimatedCostPeriodSpecified != null) r'estimatedCost.specified': estimatedCostPeriodSpecified,
      if (estimatedCostPeriodIn != null) r'estimatedCost.in': estimatedCostPeriodIn,
      if (estimatedCostPeriodNotIn != null) r'estimatedCost.notIn': estimatedCostPeriodNotIn,
      if (startedDatePeriodGreaterThan != null) r'startedDate.greaterThan': startedDatePeriodGreaterThan,
      if (startedDatePeriodLessThan != null) r'startedDate.lessThan': startedDatePeriodLessThan,
      if (startedDatePeriodGreaterThanOrEqual != null) r'startedDate.greaterThanOrEqual': startedDatePeriodGreaterThanOrEqual,
      if (startedDatePeriodLessThanOrEqual != null) r'startedDate.lessThanOrEqual': startedDatePeriodLessThanOrEqual,
      if (startedDatePeriodEquals != null) r'startedDate.equals': startedDatePeriodEquals,
      if (startedDatePeriodNotEquals != null) r'startedDate.notEquals': startedDatePeriodNotEquals,
      if (startedDatePeriodSpecified != null) r'startedDate.specified': startedDatePeriodSpecified,
      if (startedDatePeriodIn != null) r'startedDate.in': startedDatePeriodIn,
      if (startedDatePeriodNotIn != null) r'startedDate.notIn': startedDatePeriodNotIn,
      if (expectedCompletionDatePeriodGreaterThan != null) r'expectedCompletionDate.greaterThan': expectedCompletionDatePeriodGreaterThan,
      if (expectedCompletionDatePeriodLessThan != null) r'expectedCompletionDate.lessThan': expectedCompletionDatePeriodLessThan,
      if (expectedCompletionDatePeriodGreaterThanOrEqual != null) r'expectedCompletionDate.greaterThanOrEqual': expectedCompletionDatePeriodGreaterThanOrEqual,
      if (expectedCompletionDatePeriodLessThanOrEqual != null) r'expectedCompletionDate.lessThanOrEqual': expectedCompletionDatePeriodLessThanOrEqual,
      if (expectedCompletionDatePeriodEquals != null) r'expectedCompletionDate.equals': expectedCompletionDatePeriodEquals,
      if (expectedCompletionDatePeriodNotEquals != null) r'expectedCompletionDate.notEquals': expectedCompletionDatePeriodNotEquals,
      if (expectedCompletionDatePeriodSpecified != null) r'expectedCompletionDate.specified': expectedCompletionDatePeriodSpecified,
      if (expectedCompletionDatePeriodIn != null) r'expectedCompletionDate.in': expectedCompletionDatePeriodIn,
      if (expectedCompletionDatePeriodNotIn != null) r'expectedCompletionDate.notIn': expectedCompletionDatePeriodNotIn,
      if (actualCompletionDatePeriodGreaterThan != null) r'actualCompletionDate.greaterThan': actualCompletionDatePeriodGreaterThan,
      if (actualCompletionDatePeriodLessThan != null) r'actualCompletionDate.lessThan': actualCompletionDatePeriodLessThan,
      if (actualCompletionDatePeriodGreaterThanOrEqual != null) r'actualCompletionDate.greaterThanOrEqual': actualCompletionDatePeriodGreaterThanOrEqual,
      if (actualCompletionDatePeriodLessThanOrEqual != null) r'actualCompletionDate.lessThanOrEqual': actualCompletionDatePeriodLessThanOrEqual,
      if (actualCompletionDatePeriodEquals != null) r'actualCompletionDate.equals': actualCompletionDatePeriodEquals,
      if (actualCompletionDatePeriodNotEquals != null) r'actualCompletionDate.notEquals': actualCompletionDatePeriodNotEquals,
      if (actualCompletionDatePeriodSpecified != null) r'actualCompletionDate.specified': actualCompletionDatePeriodSpecified,
      if (actualCompletionDatePeriodIn != null) r'actualCompletionDate.in': actualCompletionDatePeriodIn,
      if (actualCompletionDatePeriodNotIn != null) r'actualCompletionDate.notIn': actualCompletionDatePeriodNotIn,
      if (completionPercentagePeriodGreaterThan != null) r'completionPercentage.greaterThan': completionPercentagePeriodGreaterThan,
      if (completionPercentagePeriodLessThan != null) r'completionPercentage.lessThan': completionPercentagePeriodLessThan,
      if (completionPercentagePeriodGreaterThanOrEqual != null) r'completionPercentage.greaterThanOrEqual': completionPercentagePeriodGreaterThanOrEqual,
      if (completionPercentagePeriodLessThanOrEqual != null) r'completionPercentage.lessThanOrEqual': completionPercentagePeriodLessThanOrEqual,
      if (completionPercentagePeriodEquals != null) r'completionPercentage.equals': completionPercentagePeriodEquals,
      if (completionPercentagePeriodNotEquals != null) r'completionPercentage.notEquals': completionPercentagePeriodNotEquals,
      if (completionPercentagePeriodSpecified != null) r'completionPercentage.specified': completionPercentagePeriodSpecified,
      if (completionPercentagePeriodIn != null) r'completionPercentage.in': completionPercentagePeriodIn,
      if (completionPercentagePeriodNotIn != null) r'completionPercentage.notIn': completionPercentagePeriodNotIn,
      if (statusPeriodEquals != null) r'status.equals': statusPeriodEquals,
      if (statusPeriodNotEquals != null) r'status.notEquals': statusPeriodNotEquals,
      if (statusPeriodSpecified != null) r'status.specified': statusPeriodSpecified,
      if (statusPeriodIn != null) r'status.in': statusPeriodIn,
      if (statusPeriodNotIn != null) r'status.notIn': statusPeriodNotIn,
      if (deletedPeriodEquals != null) r'deleted.equals': deletedPeriodEquals,
      if (deletedPeriodNotEquals != null) r'deleted.notEquals': deletedPeriodNotEquals,
      if (deletedPeriodSpecified != null) r'deleted.specified': deletedPeriodSpecified,
      if (deletedPeriodIn != null) r'deleted.in': deletedPeriodIn,
      if (deletedPeriodNotIn != null) r'deleted.notIn': deletedPeriodNotIn,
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
      if (departmentIdPeriodGreaterThan != null) r'departmentId.greaterThan': departmentIdPeriodGreaterThan,
      if (departmentIdPeriodLessThan != null) r'departmentId.lessThan': departmentIdPeriodLessThan,
      if (departmentIdPeriodGreaterThanOrEqual != null) r'departmentId.greaterThanOrEqual': departmentIdPeriodGreaterThanOrEqual,
      if (departmentIdPeriodLessThanOrEqual != null) r'departmentId.lessThanOrEqual': departmentIdPeriodLessThanOrEqual,
      if (departmentIdPeriodEquals != null) r'departmentId.equals': departmentIdPeriodEquals,
      if (departmentIdPeriodNotEquals != null) r'departmentId.notEquals': departmentIdPeriodNotEquals,
      if (departmentIdPeriodSpecified != null) r'departmentId.specified': departmentIdPeriodSpecified,
      if (departmentIdPeriodIn != null) r'departmentId.in': departmentIdPeriodIn,
      if (departmentIdPeriodNotIn != null) r'departmentId.notIn': departmentIdPeriodNotIn,
      if (wardBudgetAllocationIdPeriodGreaterThan != null) r'wardBudgetAllocationId.greaterThan': wardBudgetAllocationIdPeriodGreaterThan,
      if (wardBudgetAllocationIdPeriodLessThan != null) r'wardBudgetAllocationId.lessThan': wardBudgetAllocationIdPeriodLessThan,
      if (wardBudgetAllocationIdPeriodGreaterThanOrEqual != null) r'wardBudgetAllocationId.greaterThanOrEqual': wardBudgetAllocationIdPeriodGreaterThanOrEqual,
      if (wardBudgetAllocationIdPeriodLessThanOrEqual != null) r'wardBudgetAllocationId.lessThanOrEqual': wardBudgetAllocationIdPeriodLessThanOrEqual,
      if (wardBudgetAllocationIdPeriodEquals != null) r'wardBudgetAllocationId.equals': wardBudgetAllocationIdPeriodEquals,
      if (wardBudgetAllocationIdPeriodNotEquals != null) r'wardBudgetAllocationId.notEquals': wardBudgetAllocationIdPeriodNotEquals,
      if (wardBudgetAllocationIdPeriodSpecified != null) r'wardBudgetAllocationId.specified': wardBudgetAllocationIdPeriodSpecified,
      if (wardBudgetAllocationIdPeriodIn != null) r'wardBudgetAllocationId.in': wardBudgetAllocationIdPeriodIn,
      if (wardBudgetAllocationIdPeriodNotIn != null) r'wardBudgetAllocationId.notIn': wardBudgetAllocationIdPeriodNotIn,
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

    List<WorkPlanDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<WorkPlanDTO>, WorkPlanDTO>(rawData, 'List<WorkPlanDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<WorkPlanDTO>>(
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
    final _path = r'/api/work-plans/{id}'.replaceAll('{' r'id' '}', id.toString());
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WorkPlanDTO, WorkPlanDTO>(rawData, 'WorkPlanDTO', growable: true);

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
    final _path = r'/api/work-plans/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(workPlanDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WorkPlanDTO, WorkPlanDTO>(rawData, 'WorkPlanDTO', growable: true);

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
    final _path = r'/api/work-plans/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(workPlanDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WorkPlanDTO, WorkPlanDTO>(rawData, 'WorkPlanDTO', growable: true);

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
