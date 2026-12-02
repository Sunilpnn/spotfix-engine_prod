//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/ticket_dto.dart';

class TicketResourceApi {

  final Dio _dio;

  const TicketResourceApi(this._dio);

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
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? titlePeriodContains,
    String? titlePeriodDoesNotContain,
    String? titlePeriodEquals,
    String? titlePeriodNotEquals,
    bool? titlePeriodSpecified,
    List<String>? titlePeriodIn,
    List<String>? titlePeriodNotIn,
    String? statusPeriodEquals,
    String? statusPeriodNotEquals,
    bool? statusPeriodSpecified,
    List<String>? statusPeriodIn,
    List<String>? statusPeriodNotIn,
    String? priorityPeriodEquals,
    String? priorityPeriodNotEquals,
    bool? priorityPeriodSpecified,
    List<String>? priorityPeriodIn,
    List<String>? priorityPeriodNotIn,
    String? visibilityPeriodEquals,
    String? visibilityPeriodNotEquals,
    bool? visibilityPeriodSpecified,
    List<String>? visibilityPeriodIn,
    List<String>? visibilityPeriodNotIn,
    String? categoryPeriodEquals,
    String? categoryPeriodNotEquals,
    bool? categoryPeriodSpecified,
    List<String>? categoryPeriodIn,
    List<String>? categoryPeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    List<DateTime>? createdDatePeriodIn,
    List<DateTime>? createdDatePeriodNotIn,
    DateTime? updatedDatePeriodGreaterThan,
    DateTime? updatedDatePeriodLessThan,
    DateTime? updatedDatePeriodGreaterThanOrEqual,
    DateTime? updatedDatePeriodLessThanOrEqual,
    DateTime? updatedDatePeriodEquals,
    DateTime? updatedDatePeriodNotEquals,
    bool? updatedDatePeriodSpecified,
    List<DateTime>? updatedDatePeriodIn,
    List<DateTime>? updatedDatePeriodNotIn,
    DateTime? expectedResolutionDatePeriodGreaterThan,
    DateTime? expectedResolutionDatePeriodLessThan,
    DateTime? expectedResolutionDatePeriodGreaterThanOrEqual,
    DateTime? expectedResolutionDatePeriodLessThanOrEqual,
    DateTime? expectedResolutionDatePeriodEquals,
    DateTime? expectedResolutionDatePeriodNotEquals,
    bool? expectedResolutionDatePeriodSpecified,
    List<DateTime>? expectedResolutionDatePeriodIn,
    List<DateTime>? expectedResolutionDatePeriodNotIn,
    DateTime? resolvedDatePeriodGreaterThan,
    DateTime? resolvedDatePeriodLessThan,
    DateTime? resolvedDatePeriodGreaterThanOrEqual,
    DateTime? resolvedDatePeriodLessThanOrEqual,
    DateTime? resolvedDatePeriodEquals,
    DateTime? resolvedDatePeriodNotEquals,
    bool? resolvedDatePeriodSpecified,
    List<DateTime>? resolvedDatePeriodIn,
    List<DateTime>? resolvedDatePeriodNotIn,
    bool? aiDuplicatePeriodEquals,
    bool? aiDuplicatePeriodNotEquals,
    bool? aiDuplicatePeriodSpecified,
    List<bool>? aiDuplicatePeriodIn,
    List<bool>? aiDuplicatePeriodNotIn,
    double? duplicateScorePeriodGreaterThan,
    double? duplicateScorePeriodLessThan,
    double? duplicateScorePeriodGreaterThanOrEqual,
    double? duplicateScorePeriodLessThanOrEqual,
    double? duplicateScorePeriodEquals,
    double? duplicateScorePeriodNotEquals,
    bool? duplicateScorePeriodSpecified,
    List<double>? duplicateScorePeriodIn,
    List<double>? duplicateScorePeriodNotIn,
    double? aiConfidencePeriodGreaterThan,
    double? aiConfidencePeriodLessThan,
    double? aiConfidencePeriodGreaterThanOrEqual,
    double? aiConfidencePeriodLessThanOrEqual,
    double? aiConfidencePeriodEquals,
    double? aiConfidencePeriodNotEquals,
    bool? aiConfidencePeriodSpecified,
    List<double>? aiConfidencePeriodIn,
    List<double>? aiConfidencePeriodNotIn,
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
    int? reportedByIdPeriodGreaterThan,
    int? reportedByIdPeriodLessThan,
    int? reportedByIdPeriodGreaterThanOrEqual,
    int? reportedByIdPeriodLessThanOrEqual,
    int? reportedByIdPeriodEquals,
    int? reportedByIdPeriodNotEquals,
    bool? reportedByIdPeriodSpecified,
    List<int>? reportedByIdPeriodIn,
    List<int>? reportedByIdPeriodNotIn,
    int? locationIdPeriodGreaterThan,
    int? locationIdPeriodLessThan,
    int? locationIdPeriodGreaterThanOrEqual,
    int? locationIdPeriodLessThanOrEqual,
    int? locationIdPeriodEquals,
    int? locationIdPeriodNotEquals,
    bool? locationIdPeriodSpecified,
    List<int>? locationIdPeriodIn,
    List<int>? locationIdPeriodNotIn,
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    List<int>? wardIdPeriodIn,
    List<int>? wardIdPeriodNotIn,
    int? assignedDepartmentIdPeriodGreaterThan,
    int? assignedDepartmentIdPeriodLessThan,
    int? assignedDepartmentIdPeriodGreaterThanOrEqual,
    int? assignedDepartmentIdPeriodLessThanOrEqual,
    int? assignedDepartmentIdPeriodEquals,
    int? assignedDepartmentIdPeriodNotEquals,
    bool? assignedDepartmentIdPeriodSpecified,
    List<int>? assignedDepartmentIdPeriodIn,
    List<int>? assignedDepartmentIdPeriodNotIn,
    int? duplicateTicketIdPeriodGreaterThan,
    int? duplicateTicketIdPeriodLessThan,
    int? duplicateTicketIdPeriodGreaterThanOrEqual,
    int? duplicateTicketIdPeriodLessThanOrEqual,
    int? duplicateTicketIdPeriodEquals,
    int? duplicateTicketIdPeriodNotEquals,
    bool? duplicateTicketIdPeriodSpecified,
    List<int>? duplicateTicketIdPeriodIn,
    List<int>? duplicateTicketIdPeriodNotIn,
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
      if (statusPeriodEquals != null) r'status.equals': statusPeriodEquals,
      if (statusPeriodNotEquals != null) r'status.notEquals': statusPeriodNotEquals,
      if (statusPeriodSpecified != null) r'status.specified': statusPeriodSpecified,
      if (statusPeriodIn != null) r'status.in': statusPeriodIn,
      if (statusPeriodNotIn != null) r'status.notIn': statusPeriodNotIn,
      if (priorityPeriodEquals != null) r'priority.equals': priorityPeriodEquals,
      if (priorityPeriodNotEquals != null) r'priority.notEquals': priorityPeriodNotEquals,
      if (priorityPeriodSpecified != null) r'priority.specified': priorityPeriodSpecified,
      if (priorityPeriodIn != null) r'priority.in': priorityPeriodIn,
      if (priorityPeriodNotIn != null) r'priority.notIn': priorityPeriodNotIn,
      if (visibilityPeriodEquals != null) r'visibility.equals': visibilityPeriodEquals,
      if (visibilityPeriodNotEquals != null) r'visibility.notEquals': visibilityPeriodNotEquals,
      if (visibilityPeriodSpecified != null) r'visibility.specified': visibilityPeriodSpecified,
      if (visibilityPeriodIn != null) r'visibility.in': visibilityPeriodIn,
      if (visibilityPeriodNotIn != null) r'visibility.notIn': visibilityPeriodNotIn,
      if (categoryPeriodEquals != null) r'category.equals': categoryPeriodEquals,
      if (categoryPeriodNotEquals != null) r'category.notEquals': categoryPeriodNotEquals,
      if (categoryPeriodSpecified != null) r'category.specified': categoryPeriodSpecified,
      if (categoryPeriodIn != null) r'category.in': categoryPeriodIn,
      if (categoryPeriodNotIn != null) r'category.notIn': categoryPeriodNotIn,
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': createdDatePeriodGreaterThan,
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': createdDatePeriodLessThan,
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': createdDatePeriodGreaterThanOrEqual,
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': createdDatePeriodLessThanOrEqual,
      if (createdDatePeriodEquals != null) r'createdDate.equals': createdDatePeriodEquals,
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': createdDatePeriodNotEquals,
      if (createdDatePeriodSpecified != null) r'createdDate.specified': createdDatePeriodSpecified,
      if (createdDatePeriodIn != null) r'createdDate.in': createdDatePeriodIn,
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': createdDatePeriodNotIn,
      if (updatedDatePeriodGreaterThan != null) r'updatedDate.greaterThan': updatedDatePeriodGreaterThan,
      if (updatedDatePeriodLessThan != null) r'updatedDate.lessThan': updatedDatePeriodLessThan,
      if (updatedDatePeriodGreaterThanOrEqual != null) r'updatedDate.greaterThanOrEqual': updatedDatePeriodGreaterThanOrEqual,
      if (updatedDatePeriodLessThanOrEqual != null) r'updatedDate.lessThanOrEqual': updatedDatePeriodLessThanOrEqual,
      if (updatedDatePeriodEquals != null) r'updatedDate.equals': updatedDatePeriodEquals,
      if (updatedDatePeriodNotEquals != null) r'updatedDate.notEquals': updatedDatePeriodNotEquals,
      if (updatedDatePeriodSpecified != null) r'updatedDate.specified': updatedDatePeriodSpecified,
      if (updatedDatePeriodIn != null) r'updatedDate.in': updatedDatePeriodIn,
      if (updatedDatePeriodNotIn != null) r'updatedDate.notIn': updatedDatePeriodNotIn,
      if (expectedResolutionDatePeriodGreaterThan != null) r'expectedResolutionDate.greaterThan': expectedResolutionDatePeriodGreaterThan,
      if (expectedResolutionDatePeriodLessThan != null) r'expectedResolutionDate.lessThan': expectedResolutionDatePeriodLessThan,
      if (expectedResolutionDatePeriodGreaterThanOrEqual != null) r'expectedResolutionDate.greaterThanOrEqual': expectedResolutionDatePeriodGreaterThanOrEqual,
      if (expectedResolutionDatePeriodLessThanOrEqual != null) r'expectedResolutionDate.lessThanOrEqual': expectedResolutionDatePeriodLessThanOrEqual,
      if (expectedResolutionDatePeriodEquals != null) r'expectedResolutionDate.equals': expectedResolutionDatePeriodEquals,
      if (expectedResolutionDatePeriodNotEquals != null) r'expectedResolutionDate.notEquals': expectedResolutionDatePeriodNotEquals,
      if (expectedResolutionDatePeriodSpecified != null) r'expectedResolutionDate.specified': expectedResolutionDatePeriodSpecified,
      if (expectedResolutionDatePeriodIn != null) r'expectedResolutionDate.in': expectedResolutionDatePeriodIn,
      if (expectedResolutionDatePeriodNotIn != null) r'expectedResolutionDate.notIn': expectedResolutionDatePeriodNotIn,
      if (resolvedDatePeriodGreaterThan != null) r'resolvedDate.greaterThan': resolvedDatePeriodGreaterThan,
      if (resolvedDatePeriodLessThan != null) r'resolvedDate.lessThan': resolvedDatePeriodLessThan,
      if (resolvedDatePeriodGreaterThanOrEqual != null) r'resolvedDate.greaterThanOrEqual': resolvedDatePeriodGreaterThanOrEqual,
      if (resolvedDatePeriodLessThanOrEqual != null) r'resolvedDate.lessThanOrEqual': resolvedDatePeriodLessThanOrEqual,
      if (resolvedDatePeriodEquals != null) r'resolvedDate.equals': resolvedDatePeriodEquals,
      if (resolvedDatePeriodNotEquals != null) r'resolvedDate.notEquals': resolvedDatePeriodNotEquals,
      if (resolvedDatePeriodSpecified != null) r'resolvedDate.specified': resolvedDatePeriodSpecified,
      if (resolvedDatePeriodIn != null) r'resolvedDate.in': resolvedDatePeriodIn,
      if (resolvedDatePeriodNotIn != null) r'resolvedDate.notIn': resolvedDatePeriodNotIn,
      if (aiDuplicatePeriodEquals != null) r'aiDuplicate.equals': aiDuplicatePeriodEquals,
      if (aiDuplicatePeriodNotEquals != null) r'aiDuplicate.notEquals': aiDuplicatePeriodNotEquals,
      if (aiDuplicatePeriodSpecified != null) r'aiDuplicate.specified': aiDuplicatePeriodSpecified,
      if (aiDuplicatePeriodIn != null) r'aiDuplicate.in': aiDuplicatePeriodIn,
      if (aiDuplicatePeriodNotIn != null) r'aiDuplicate.notIn': aiDuplicatePeriodNotIn,
      if (duplicateScorePeriodGreaterThan != null) r'duplicateScore.greaterThan': duplicateScorePeriodGreaterThan,
      if (duplicateScorePeriodLessThan != null) r'duplicateScore.lessThan': duplicateScorePeriodLessThan,
      if (duplicateScorePeriodGreaterThanOrEqual != null) r'duplicateScore.greaterThanOrEqual': duplicateScorePeriodGreaterThanOrEqual,
      if (duplicateScorePeriodLessThanOrEqual != null) r'duplicateScore.lessThanOrEqual': duplicateScorePeriodLessThanOrEqual,
      if (duplicateScorePeriodEquals != null) r'duplicateScore.equals': duplicateScorePeriodEquals,
      if (duplicateScorePeriodNotEquals != null) r'duplicateScore.notEquals': duplicateScorePeriodNotEquals,
      if (duplicateScorePeriodSpecified != null) r'duplicateScore.specified': duplicateScorePeriodSpecified,
      if (duplicateScorePeriodIn != null) r'duplicateScore.in': duplicateScorePeriodIn,
      if (duplicateScorePeriodNotIn != null) r'duplicateScore.notIn': duplicateScorePeriodNotIn,
      if (aiConfidencePeriodGreaterThan != null) r'aiConfidence.greaterThan': aiConfidencePeriodGreaterThan,
      if (aiConfidencePeriodLessThan != null) r'aiConfidence.lessThan': aiConfidencePeriodLessThan,
      if (aiConfidencePeriodGreaterThanOrEqual != null) r'aiConfidence.greaterThanOrEqual': aiConfidencePeriodGreaterThanOrEqual,
      if (aiConfidencePeriodLessThanOrEqual != null) r'aiConfidence.lessThanOrEqual': aiConfidencePeriodLessThanOrEqual,
      if (aiConfidencePeriodEquals != null) r'aiConfidence.equals': aiConfidencePeriodEquals,
      if (aiConfidencePeriodNotEquals != null) r'aiConfidence.notEquals': aiConfidencePeriodNotEquals,
      if (aiConfidencePeriodSpecified != null) r'aiConfidence.specified': aiConfidencePeriodSpecified,
      if (aiConfidencePeriodIn != null) r'aiConfidence.in': aiConfidencePeriodIn,
      if (aiConfidencePeriodNotIn != null) r'aiConfidence.notIn': aiConfidencePeriodNotIn,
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
      if (reportedByIdPeriodGreaterThan != null) r'reportedById.greaterThan': reportedByIdPeriodGreaterThan,
      if (reportedByIdPeriodLessThan != null) r'reportedById.lessThan': reportedByIdPeriodLessThan,
      if (reportedByIdPeriodGreaterThanOrEqual != null) r'reportedById.greaterThanOrEqual': reportedByIdPeriodGreaterThanOrEqual,
      if (reportedByIdPeriodLessThanOrEqual != null) r'reportedById.lessThanOrEqual': reportedByIdPeriodLessThanOrEqual,
      if (reportedByIdPeriodEquals != null) r'reportedById.equals': reportedByIdPeriodEquals,
      if (reportedByIdPeriodNotEquals != null) r'reportedById.notEquals': reportedByIdPeriodNotEquals,
      if (reportedByIdPeriodSpecified != null) r'reportedById.specified': reportedByIdPeriodSpecified,
      if (reportedByIdPeriodIn != null) r'reportedById.in': reportedByIdPeriodIn,
      if (reportedByIdPeriodNotIn != null) r'reportedById.notIn': reportedByIdPeriodNotIn,
      if (locationIdPeriodGreaterThan != null) r'locationId.greaterThan': locationIdPeriodGreaterThan,
      if (locationIdPeriodLessThan != null) r'locationId.lessThan': locationIdPeriodLessThan,
      if (locationIdPeriodGreaterThanOrEqual != null) r'locationId.greaterThanOrEqual': locationIdPeriodGreaterThanOrEqual,
      if (locationIdPeriodLessThanOrEqual != null) r'locationId.lessThanOrEqual': locationIdPeriodLessThanOrEqual,
      if (locationIdPeriodEquals != null) r'locationId.equals': locationIdPeriodEquals,
      if (locationIdPeriodNotEquals != null) r'locationId.notEquals': locationIdPeriodNotEquals,
      if (locationIdPeriodSpecified != null) r'locationId.specified': locationIdPeriodSpecified,
      if (locationIdPeriodIn != null) r'locationId.in': locationIdPeriodIn,
      if (locationIdPeriodNotIn != null) r'locationId.notIn': locationIdPeriodNotIn,
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': wardIdPeriodGreaterThan,
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': wardIdPeriodLessThan,
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': wardIdPeriodGreaterThanOrEqual,
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': wardIdPeriodLessThanOrEqual,
      if (wardIdPeriodEquals != null) r'wardId.equals': wardIdPeriodEquals,
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': wardIdPeriodNotEquals,
      if (wardIdPeriodSpecified != null) r'wardId.specified': wardIdPeriodSpecified,
      if (wardIdPeriodIn != null) r'wardId.in': wardIdPeriodIn,
      if (wardIdPeriodNotIn != null) r'wardId.notIn': wardIdPeriodNotIn,
      if (assignedDepartmentIdPeriodGreaterThan != null) r'assignedDepartmentId.greaterThan': assignedDepartmentIdPeriodGreaterThan,
      if (assignedDepartmentIdPeriodLessThan != null) r'assignedDepartmentId.lessThan': assignedDepartmentIdPeriodLessThan,
      if (assignedDepartmentIdPeriodGreaterThanOrEqual != null) r'assignedDepartmentId.greaterThanOrEqual': assignedDepartmentIdPeriodGreaterThanOrEqual,
      if (assignedDepartmentIdPeriodLessThanOrEqual != null) r'assignedDepartmentId.lessThanOrEqual': assignedDepartmentIdPeriodLessThanOrEqual,
      if (assignedDepartmentIdPeriodEquals != null) r'assignedDepartmentId.equals': assignedDepartmentIdPeriodEquals,
      if (assignedDepartmentIdPeriodNotEquals != null) r'assignedDepartmentId.notEquals': assignedDepartmentIdPeriodNotEquals,
      if (assignedDepartmentIdPeriodSpecified != null) r'assignedDepartmentId.specified': assignedDepartmentIdPeriodSpecified,
      if (assignedDepartmentIdPeriodIn != null) r'assignedDepartmentId.in': assignedDepartmentIdPeriodIn,
      if (assignedDepartmentIdPeriodNotIn != null) r'assignedDepartmentId.notIn': assignedDepartmentIdPeriodNotIn,
      if (duplicateTicketIdPeriodGreaterThan != null) r'duplicateTicketId.greaterThan': duplicateTicketIdPeriodGreaterThan,
      if (duplicateTicketIdPeriodLessThan != null) r'duplicateTicketId.lessThan': duplicateTicketIdPeriodLessThan,
      if (duplicateTicketIdPeriodGreaterThanOrEqual != null) r'duplicateTicketId.greaterThanOrEqual': duplicateTicketIdPeriodGreaterThanOrEqual,
      if (duplicateTicketIdPeriodLessThanOrEqual != null) r'duplicateTicketId.lessThanOrEqual': duplicateTicketIdPeriodLessThanOrEqual,
      if (duplicateTicketIdPeriodEquals != null) r'duplicateTicketId.equals': duplicateTicketIdPeriodEquals,
      if (duplicateTicketIdPeriodNotEquals != null) r'duplicateTicketId.notEquals': duplicateTicketIdPeriodNotEquals,
      if (duplicateTicketIdPeriodSpecified != null) r'duplicateTicketId.specified': duplicateTicketIdPeriodSpecified,
      if (duplicateTicketIdPeriodIn != null) r'duplicateTicketId.in': duplicateTicketIdPeriodIn,
      if (duplicateTicketIdPeriodNotIn != null) r'duplicateTicketId.notIn': duplicateTicketIdPeriodNotIn,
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
_bodyData=jsonEncode(ticketDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TicketDTO, TicketDTO>(rawData, 'TicketDTO', growable: true);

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
    final _path = r'/api/tickets/{id}'.replaceAll('{' r'id' '}', id.toString());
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
  /// Returns a [Future] containing a [Response] with a [List<TicketDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<TicketDTO>>> getAllTickets({ 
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
    String? statusPeriodEquals,
    String? statusPeriodNotEquals,
    bool? statusPeriodSpecified,
    List<String>? statusPeriodIn,
    List<String>? statusPeriodNotIn,
    String? priorityPeriodEquals,
    String? priorityPeriodNotEquals,
    bool? priorityPeriodSpecified,
    List<String>? priorityPeriodIn,
    List<String>? priorityPeriodNotIn,
    String? visibilityPeriodEquals,
    String? visibilityPeriodNotEquals,
    bool? visibilityPeriodSpecified,
    List<String>? visibilityPeriodIn,
    List<String>? visibilityPeriodNotIn,
    String? categoryPeriodEquals,
    String? categoryPeriodNotEquals,
    bool? categoryPeriodSpecified,
    List<String>? categoryPeriodIn,
    List<String>? categoryPeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    List<DateTime>? createdDatePeriodIn,
    List<DateTime>? createdDatePeriodNotIn,
    DateTime? updatedDatePeriodGreaterThan,
    DateTime? updatedDatePeriodLessThan,
    DateTime? updatedDatePeriodGreaterThanOrEqual,
    DateTime? updatedDatePeriodLessThanOrEqual,
    DateTime? updatedDatePeriodEquals,
    DateTime? updatedDatePeriodNotEquals,
    bool? updatedDatePeriodSpecified,
    List<DateTime>? updatedDatePeriodIn,
    List<DateTime>? updatedDatePeriodNotIn,
    DateTime? expectedResolutionDatePeriodGreaterThan,
    DateTime? expectedResolutionDatePeriodLessThan,
    DateTime? expectedResolutionDatePeriodGreaterThanOrEqual,
    DateTime? expectedResolutionDatePeriodLessThanOrEqual,
    DateTime? expectedResolutionDatePeriodEquals,
    DateTime? expectedResolutionDatePeriodNotEquals,
    bool? expectedResolutionDatePeriodSpecified,
    List<DateTime>? expectedResolutionDatePeriodIn,
    List<DateTime>? expectedResolutionDatePeriodNotIn,
    DateTime? resolvedDatePeriodGreaterThan,
    DateTime? resolvedDatePeriodLessThan,
    DateTime? resolvedDatePeriodGreaterThanOrEqual,
    DateTime? resolvedDatePeriodLessThanOrEqual,
    DateTime? resolvedDatePeriodEquals,
    DateTime? resolvedDatePeriodNotEquals,
    bool? resolvedDatePeriodSpecified,
    List<DateTime>? resolvedDatePeriodIn,
    List<DateTime>? resolvedDatePeriodNotIn,
    bool? aiDuplicatePeriodEquals,
    bool? aiDuplicatePeriodNotEquals,
    bool? aiDuplicatePeriodSpecified,
    List<bool>? aiDuplicatePeriodIn,
    List<bool>? aiDuplicatePeriodNotIn,
    double? duplicateScorePeriodGreaterThan,
    double? duplicateScorePeriodLessThan,
    double? duplicateScorePeriodGreaterThanOrEqual,
    double? duplicateScorePeriodLessThanOrEqual,
    double? duplicateScorePeriodEquals,
    double? duplicateScorePeriodNotEquals,
    bool? duplicateScorePeriodSpecified,
    List<double>? duplicateScorePeriodIn,
    List<double>? duplicateScorePeriodNotIn,
    double? aiConfidencePeriodGreaterThan,
    double? aiConfidencePeriodLessThan,
    double? aiConfidencePeriodGreaterThanOrEqual,
    double? aiConfidencePeriodLessThanOrEqual,
    double? aiConfidencePeriodEquals,
    double? aiConfidencePeriodNotEquals,
    bool? aiConfidencePeriodSpecified,
    List<double>? aiConfidencePeriodIn,
    List<double>? aiConfidencePeriodNotIn,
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
    int? reportedByIdPeriodGreaterThan,
    int? reportedByIdPeriodLessThan,
    int? reportedByIdPeriodGreaterThanOrEqual,
    int? reportedByIdPeriodLessThanOrEqual,
    int? reportedByIdPeriodEquals,
    int? reportedByIdPeriodNotEquals,
    bool? reportedByIdPeriodSpecified,
    List<int>? reportedByIdPeriodIn,
    List<int>? reportedByIdPeriodNotIn,
    int? locationIdPeriodGreaterThan,
    int? locationIdPeriodLessThan,
    int? locationIdPeriodGreaterThanOrEqual,
    int? locationIdPeriodLessThanOrEqual,
    int? locationIdPeriodEquals,
    int? locationIdPeriodNotEquals,
    bool? locationIdPeriodSpecified,
    List<int>? locationIdPeriodIn,
    List<int>? locationIdPeriodNotIn,
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    List<int>? wardIdPeriodIn,
    List<int>? wardIdPeriodNotIn,
    int? assignedDepartmentIdPeriodGreaterThan,
    int? assignedDepartmentIdPeriodLessThan,
    int? assignedDepartmentIdPeriodGreaterThanOrEqual,
    int? assignedDepartmentIdPeriodLessThanOrEqual,
    int? assignedDepartmentIdPeriodEquals,
    int? assignedDepartmentIdPeriodNotEquals,
    bool? assignedDepartmentIdPeriodSpecified,
    List<int>? assignedDepartmentIdPeriodIn,
    List<int>? assignedDepartmentIdPeriodNotIn,
    int? duplicateTicketIdPeriodGreaterThan,
    int? duplicateTicketIdPeriodLessThan,
    int? duplicateTicketIdPeriodGreaterThanOrEqual,
    int? duplicateTicketIdPeriodLessThanOrEqual,
    int? duplicateTicketIdPeriodEquals,
    int? duplicateTicketIdPeriodNotEquals,
    bool? duplicateTicketIdPeriodSpecified,
    List<int>? duplicateTicketIdPeriodIn,
    List<int>? duplicateTicketIdPeriodNotIn,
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
      if (statusPeriodEquals != null) r'status.equals': statusPeriodEquals,
      if (statusPeriodNotEquals != null) r'status.notEquals': statusPeriodNotEquals,
      if (statusPeriodSpecified != null) r'status.specified': statusPeriodSpecified,
      if (statusPeriodIn != null) r'status.in': statusPeriodIn,
      if (statusPeriodNotIn != null) r'status.notIn': statusPeriodNotIn,
      if (priorityPeriodEquals != null) r'priority.equals': priorityPeriodEquals,
      if (priorityPeriodNotEquals != null) r'priority.notEquals': priorityPeriodNotEquals,
      if (priorityPeriodSpecified != null) r'priority.specified': priorityPeriodSpecified,
      if (priorityPeriodIn != null) r'priority.in': priorityPeriodIn,
      if (priorityPeriodNotIn != null) r'priority.notIn': priorityPeriodNotIn,
      if (visibilityPeriodEquals != null) r'visibility.equals': visibilityPeriodEquals,
      if (visibilityPeriodNotEquals != null) r'visibility.notEquals': visibilityPeriodNotEquals,
      if (visibilityPeriodSpecified != null) r'visibility.specified': visibilityPeriodSpecified,
      if (visibilityPeriodIn != null) r'visibility.in': visibilityPeriodIn,
      if (visibilityPeriodNotIn != null) r'visibility.notIn': visibilityPeriodNotIn,
      if (categoryPeriodEquals != null) r'category.equals': categoryPeriodEquals,
      if (categoryPeriodNotEquals != null) r'category.notEquals': categoryPeriodNotEquals,
      if (categoryPeriodSpecified != null) r'category.specified': categoryPeriodSpecified,
      if (categoryPeriodIn != null) r'category.in': categoryPeriodIn,
      if (categoryPeriodNotIn != null) r'category.notIn': categoryPeriodNotIn,
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': createdDatePeriodGreaterThan,
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': createdDatePeriodLessThan,
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': createdDatePeriodGreaterThanOrEqual,
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': createdDatePeriodLessThanOrEqual,
      if (createdDatePeriodEquals != null) r'createdDate.equals': createdDatePeriodEquals,
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': createdDatePeriodNotEquals,
      if (createdDatePeriodSpecified != null) r'createdDate.specified': createdDatePeriodSpecified,
      if (createdDatePeriodIn != null) r'createdDate.in': createdDatePeriodIn,
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': createdDatePeriodNotIn,
      if (updatedDatePeriodGreaterThan != null) r'updatedDate.greaterThan': updatedDatePeriodGreaterThan,
      if (updatedDatePeriodLessThan != null) r'updatedDate.lessThan': updatedDatePeriodLessThan,
      if (updatedDatePeriodGreaterThanOrEqual != null) r'updatedDate.greaterThanOrEqual': updatedDatePeriodGreaterThanOrEqual,
      if (updatedDatePeriodLessThanOrEqual != null) r'updatedDate.lessThanOrEqual': updatedDatePeriodLessThanOrEqual,
      if (updatedDatePeriodEquals != null) r'updatedDate.equals': updatedDatePeriodEquals,
      if (updatedDatePeriodNotEquals != null) r'updatedDate.notEquals': updatedDatePeriodNotEquals,
      if (updatedDatePeriodSpecified != null) r'updatedDate.specified': updatedDatePeriodSpecified,
      if (updatedDatePeriodIn != null) r'updatedDate.in': updatedDatePeriodIn,
      if (updatedDatePeriodNotIn != null) r'updatedDate.notIn': updatedDatePeriodNotIn,
      if (expectedResolutionDatePeriodGreaterThan != null) r'expectedResolutionDate.greaterThan': expectedResolutionDatePeriodGreaterThan,
      if (expectedResolutionDatePeriodLessThan != null) r'expectedResolutionDate.lessThan': expectedResolutionDatePeriodLessThan,
      if (expectedResolutionDatePeriodGreaterThanOrEqual != null) r'expectedResolutionDate.greaterThanOrEqual': expectedResolutionDatePeriodGreaterThanOrEqual,
      if (expectedResolutionDatePeriodLessThanOrEqual != null) r'expectedResolutionDate.lessThanOrEqual': expectedResolutionDatePeriodLessThanOrEqual,
      if (expectedResolutionDatePeriodEquals != null) r'expectedResolutionDate.equals': expectedResolutionDatePeriodEquals,
      if (expectedResolutionDatePeriodNotEquals != null) r'expectedResolutionDate.notEquals': expectedResolutionDatePeriodNotEquals,
      if (expectedResolutionDatePeriodSpecified != null) r'expectedResolutionDate.specified': expectedResolutionDatePeriodSpecified,
      if (expectedResolutionDatePeriodIn != null) r'expectedResolutionDate.in': expectedResolutionDatePeriodIn,
      if (expectedResolutionDatePeriodNotIn != null) r'expectedResolutionDate.notIn': expectedResolutionDatePeriodNotIn,
      if (resolvedDatePeriodGreaterThan != null) r'resolvedDate.greaterThan': resolvedDatePeriodGreaterThan,
      if (resolvedDatePeriodLessThan != null) r'resolvedDate.lessThan': resolvedDatePeriodLessThan,
      if (resolvedDatePeriodGreaterThanOrEqual != null) r'resolvedDate.greaterThanOrEqual': resolvedDatePeriodGreaterThanOrEqual,
      if (resolvedDatePeriodLessThanOrEqual != null) r'resolvedDate.lessThanOrEqual': resolvedDatePeriodLessThanOrEqual,
      if (resolvedDatePeriodEquals != null) r'resolvedDate.equals': resolvedDatePeriodEquals,
      if (resolvedDatePeriodNotEquals != null) r'resolvedDate.notEquals': resolvedDatePeriodNotEquals,
      if (resolvedDatePeriodSpecified != null) r'resolvedDate.specified': resolvedDatePeriodSpecified,
      if (resolvedDatePeriodIn != null) r'resolvedDate.in': resolvedDatePeriodIn,
      if (resolvedDatePeriodNotIn != null) r'resolvedDate.notIn': resolvedDatePeriodNotIn,
      if (aiDuplicatePeriodEquals != null) r'aiDuplicate.equals': aiDuplicatePeriodEquals,
      if (aiDuplicatePeriodNotEquals != null) r'aiDuplicate.notEquals': aiDuplicatePeriodNotEquals,
      if (aiDuplicatePeriodSpecified != null) r'aiDuplicate.specified': aiDuplicatePeriodSpecified,
      if (aiDuplicatePeriodIn != null) r'aiDuplicate.in': aiDuplicatePeriodIn,
      if (aiDuplicatePeriodNotIn != null) r'aiDuplicate.notIn': aiDuplicatePeriodNotIn,
      if (duplicateScorePeriodGreaterThan != null) r'duplicateScore.greaterThan': duplicateScorePeriodGreaterThan,
      if (duplicateScorePeriodLessThan != null) r'duplicateScore.lessThan': duplicateScorePeriodLessThan,
      if (duplicateScorePeriodGreaterThanOrEqual != null) r'duplicateScore.greaterThanOrEqual': duplicateScorePeriodGreaterThanOrEqual,
      if (duplicateScorePeriodLessThanOrEqual != null) r'duplicateScore.lessThanOrEqual': duplicateScorePeriodLessThanOrEqual,
      if (duplicateScorePeriodEquals != null) r'duplicateScore.equals': duplicateScorePeriodEquals,
      if (duplicateScorePeriodNotEquals != null) r'duplicateScore.notEquals': duplicateScorePeriodNotEquals,
      if (duplicateScorePeriodSpecified != null) r'duplicateScore.specified': duplicateScorePeriodSpecified,
      if (duplicateScorePeriodIn != null) r'duplicateScore.in': duplicateScorePeriodIn,
      if (duplicateScorePeriodNotIn != null) r'duplicateScore.notIn': duplicateScorePeriodNotIn,
      if (aiConfidencePeriodGreaterThan != null) r'aiConfidence.greaterThan': aiConfidencePeriodGreaterThan,
      if (aiConfidencePeriodLessThan != null) r'aiConfidence.lessThan': aiConfidencePeriodLessThan,
      if (aiConfidencePeriodGreaterThanOrEqual != null) r'aiConfidence.greaterThanOrEqual': aiConfidencePeriodGreaterThanOrEqual,
      if (aiConfidencePeriodLessThanOrEqual != null) r'aiConfidence.lessThanOrEqual': aiConfidencePeriodLessThanOrEqual,
      if (aiConfidencePeriodEquals != null) r'aiConfidence.equals': aiConfidencePeriodEquals,
      if (aiConfidencePeriodNotEquals != null) r'aiConfidence.notEquals': aiConfidencePeriodNotEquals,
      if (aiConfidencePeriodSpecified != null) r'aiConfidence.specified': aiConfidencePeriodSpecified,
      if (aiConfidencePeriodIn != null) r'aiConfidence.in': aiConfidencePeriodIn,
      if (aiConfidencePeriodNotIn != null) r'aiConfidence.notIn': aiConfidencePeriodNotIn,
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
      if (reportedByIdPeriodGreaterThan != null) r'reportedById.greaterThan': reportedByIdPeriodGreaterThan,
      if (reportedByIdPeriodLessThan != null) r'reportedById.lessThan': reportedByIdPeriodLessThan,
      if (reportedByIdPeriodGreaterThanOrEqual != null) r'reportedById.greaterThanOrEqual': reportedByIdPeriodGreaterThanOrEqual,
      if (reportedByIdPeriodLessThanOrEqual != null) r'reportedById.lessThanOrEqual': reportedByIdPeriodLessThanOrEqual,
      if (reportedByIdPeriodEquals != null) r'reportedById.equals': reportedByIdPeriodEquals,
      if (reportedByIdPeriodNotEquals != null) r'reportedById.notEquals': reportedByIdPeriodNotEquals,
      if (reportedByIdPeriodSpecified != null) r'reportedById.specified': reportedByIdPeriodSpecified,
      if (reportedByIdPeriodIn != null) r'reportedById.in': reportedByIdPeriodIn,
      if (reportedByIdPeriodNotIn != null) r'reportedById.notIn': reportedByIdPeriodNotIn,
      if (locationIdPeriodGreaterThan != null) r'locationId.greaterThan': locationIdPeriodGreaterThan,
      if (locationIdPeriodLessThan != null) r'locationId.lessThan': locationIdPeriodLessThan,
      if (locationIdPeriodGreaterThanOrEqual != null) r'locationId.greaterThanOrEqual': locationIdPeriodGreaterThanOrEqual,
      if (locationIdPeriodLessThanOrEqual != null) r'locationId.lessThanOrEqual': locationIdPeriodLessThanOrEqual,
      if (locationIdPeriodEquals != null) r'locationId.equals': locationIdPeriodEquals,
      if (locationIdPeriodNotEquals != null) r'locationId.notEquals': locationIdPeriodNotEquals,
      if (locationIdPeriodSpecified != null) r'locationId.specified': locationIdPeriodSpecified,
      if (locationIdPeriodIn != null) r'locationId.in': locationIdPeriodIn,
      if (locationIdPeriodNotIn != null) r'locationId.notIn': locationIdPeriodNotIn,
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': wardIdPeriodGreaterThan,
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': wardIdPeriodLessThan,
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': wardIdPeriodGreaterThanOrEqual,
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': wardIdPeriodLessThanOrEqual,
      if (wardIdPeriodEquals != null) r'wardId.equals': wardIdPeriodEquals,
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': wardIdPeriodNotEquals,
      if (wardIdPeriodSpecified != null) r'wardId.specified': wardIdPeriodSpecified,
      if (wardIdPeriodIn != null) r'wardId.in': wardIdPeriodIn,
      if (wardIdPeriodNotIn != null) r'wardId.notIn': wardIdPeriodNotIn,
      if (assignedDepartmentIdPeriodGreaterThan != null) r'assignedDepartmentId.greaterThan': assignedDepartmentIdPeriodGreaterThan,
      if (assignedDepartmentIdPeriodLessThan != null) r'assignedDepartmentId.lessThan': assignedDepartmentIdPeriodLessThan,
      if (assignedDepartmentIdPeriodGreaterThanOrEqual != null) r'assignedDepartmentId.greaterThanOrEqual': assignedDepartmentIdPeriodGreaterThanOrEqual,
      if (assignedDepartmentIdPeriodLessThanOrEqual != null) r'assignedDepartmentId.lessThanOrEqual': assignedDepartmentIdPeriodLessThanOrEqual,
      if (assignedDepartmentIdPeriodEquals != null) r'assignedDepartmentId.equals': assignedDepartmentIdPeriodEquals,
      if (assignedDepartmentIdPeriodNotEquals != null) r'assignedDepartmentId.notEquals': assignedDepartmentIdPeriodNotEquals,
      if (assignedDepartmentIdPeriodSpecified != null) r'assignedDepartmentId.specified': assignedDepartmentIdPeriodSpecified,
      if (assignedDepartmentIdPeriodIn != null) r'assignedDepartmentId.in': assignedDepartmentIdPeriodIn,
      if (assignedDepartmentIdPeriodNotIn != null) r'assignedDepartmentId.notIn': assignedDepartmentIdPeriodNotIn,
      if (duplicateTicketIdPeriodGreaterThan != null) r'duplicateTicketId.greaterThan': duplicateTicketIdPeriodGreaterThan,
      if (duplicateTicketIdPeriodLessThan != null) r'duplicateTicketId.lessThan': duplicateTicketIdPeriodLessThan,
      if (duplicateTicketIdPeriodGreaterThanOrEqual != null) r'duplicateTicketId.greaterThanOrEqual': duplicateTicketIdPeriodGreaterThanOrEqual,
      if (duplicateTicketIdPeriodLessThanOrEqual != null) r'duplicateTicketId.lessThanOrEqual': duplicateTicketIdPeriodLessThanOrEqual,
      if (duplicateTicketIdPeriodEquals != null) r'duplicateTicketId.equals': duplicateTicketIdPeriodEquals,
      if (duplicateTicketIdPeriodNotEquals != null) r'duplicateTicketId.notEquals': duplicateTicketIdPeriodNotEquals,
      if (duplicateTicketIdPeriodSpecified != null) r'duplicateTicketId.specified': duplicateTicketIdPeriodSpecified,
      if (duplicateTicketIdPeriodIn != null) r'duplicateTicketId.in': duplicateTicketIdPeriodIn,
      if (duplicateTicketIdPeriodNotIn != null) r'duplicateTicketId.notIn': duplicateTicketIdPeriodNotIn,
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

    List<TicketDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<TicketDTO>, TicketDTO>(rawData, 'List<TicketDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<TicketDTO>>(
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
    final _path = r'/api/tickets/{id}'.replaceAll('{' r'id' '}', id.toString());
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TicketDTO, TicketDTO>(rawData, 'TicketDTO', growable: true);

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
    final _path = r'/api/tickets/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(ticketDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TicketDTO, TicketDTO>(rawData, 'TicketDTO', growable: true);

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
    final _path = r'/api/tickets/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(ticketDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TicketDTO, TicketDTO>(rawData, 'TicketDTO', growable: true);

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
