//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/milestone_audit_dto.dart';

class MilestoneAuditResourceApi {

  final Dio _dio;

  const MilestoneAuditResourceApi(this._dio);

  /// countMilestoneAudits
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
  /// * [verifiedMilestonePeriodContains] 
  /// * [verifiedMilestonePeriodDoesNotContain] 
  /// * [verifiedMilestonePeriodEquals] 
  /// * [verifiedMilestonePeriodNotEquals] 
  /// * [verifiedMilestonePeriodSpecified] 
  /// * [verifiedMilestonePeriodIn] 
  /// * [verifiedMilestonePeriodNotIn] 
  /// * [isSatisfactoryPeriodEquals] 
  /// * [isSatisfactoryPeriodNotEquals] 
  /// * [isSatisfactoryPeriodSpecified] 
  /// * [isSatisfactoryPeriodIn] 
  /// * [isSatisfactoryPeriodNotIn] 
  /// * [auditDatePeriodGreaterThan] 
  /// * [auditDatePeriodLessThan] 
  /// * [auditDatePeriodGreaterThanOrEqual] 
  /// * [auditDatePeriodLessThanOrEqual] 
  /// * [auditDatePeriodEquals] 
  /// * [auditDatePeriodNotEquals] 
  /// * [auditDatePeriodSpecified] 
  /// * [auditDatePeriodIn] 
  /// * [auditDatePeriodNotIn] 
  /// * [latitudePeriodGreaterThan] 
  /// * [latitudePeriodLessThan] 
  /// * [latitudePeriodGreaterThanOrEqual] 
  /// * [latitudePeriodLessThanOrEqual] 
  /// * [latitudePeriodEquals] 
  /// * [latitudePeriodNotEquals] 
  /// * [latitudePeriodSpecified] 
  /// * [latitudePeriodIn] 
  /// * [latitudePeriodNotIn] 
  /// * [longitudePeriodGreaterThan] 
  /// * [longitudePeriodLessThan] 
  /// * [longitudePeriodGreaterThanOrEqual] 
  /// * [longitudePeriodLessThanOrEqual] 
  /// * [longitudePeriodEquals] 
  /// * [longitudePeriodNotEquals] 
  /// * [longitudePeriodSpecified] 
  /// * [longitudePeriodIn] 
  /// * [longitudePeriodNotIn] 
  /// * [workPlanIdPeriodGreaterThan] 
  /// * [workPlanIdPeriodLessThan] 
  /// * [workPlanIdPeriodGreaterThanOrEqual] 
  /// * [workPlanIdPeriodLessThanOrEqual] 
  /// * [workPlanIdPeriodEquals] 
  /// * [workPlanIdPeriodNotEquals] 
  /// * [workPlanIdPeriodSpecified] 
  /// * [workPlanIdPeriodIn] 
  /// * [workPlanIdPeriodNotIn] 
  /// * [auditorIdPeriodGreaterThan] 
  /// * [auditorIdPeriodLessThan] 
  /// * [auditorIdPeriodGreaterThanOrEqual] 
  /// * [auditorIdPeriodLessThanOrEqual] 
  /// * [auditorIdPeriodEquals] 
  /// * [auditorIdPeriodNotEquals] 
  /// * [auditorIdPeriodSpecified] 
  /// * [auditorIdPeriodIn] 
  /// * [auditorIdPeriodNotIn] 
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
  Future<Response<int>> countMilestoneAudits({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? verifiedMilestonePeriodContains,
    String? verifiedMilestonePeriodDoesNotContain,
    String? verifiedMilestonePeriodEquals,
    String? verifiedMilestonePeriodNotEquals,
    bool? verifiedMilestonePeriodSpecified,
    List<String>? verifiedMilestonePeriodIn,
    List<String>? verifiedMilestonePeriodNotIn,
    bool? isSatisfactoryPeriodEquals,
    bool? isSatisfactoryPeriodNotEquals,
    bool? isSatisfactoryPeriodSpecified,
    List<bool>? isSatisfactoryPeriodIn,
    List<bool>? isSatisfactoryPeriodNotIn,
    DateTime? auditDatePeriodGreaterThan,
    DateTime? auditDatePeriodLessThan,
    DateTime? auditDatePeriodGreaterThanOrEqual,
    DateTime? auditDatePeriodLessThanOrEqual,
    DateTime? auditDatePeriodEquals,
    DateTime? auditDatePeriodNotEquals,
    bool? auditDatePeriodSpecified,
    List<DateTime>? auditDatePeriodIn,
    List<DateTime>? auditDatePeriodNotIn,
    double? latitudePeriodGreaterThan,
    double? latitudePeriodLessThan,
    double? latitudePeriodGreaterThanOrEqual,
    double? latitudePeriodLessThanOrEqual,
    double? latitudePeriodEquals,
    double? latitudePeriodNotEquals,
    bool? latitudePeriodSpecified,
    List<double>? latitudePeriodIn,
    List<double>? latitudePeriodNotIn,
    double? longitudePeriodGreaterThan,
    double? longitudePeriodLessThan,
    double? longitudePeriodGreaterThanOrEqual,
    double? longitudePeriodLessThanOrEqual,
    double? longitudePeriodEquals,
    double? longitudePeriodNotEquals,
    bool? longitudePeriodSpecified,
    List<double>? longitudePeriodIn,
    List<double>? longitudePeriodNotIn,
    int? workPlanIdPeriodGreaterThan,
    int? workPlanIdPeriodLessThan,
    int? workPlanIdPeriodGreaterThanOrEqual,
    int? workPlanIdPeriodLessThanOrEqual,
    int? workPlanIdPeriodEquals,
    int? workPlanIdPeriodNotEquals,
    bool? workPlanIdPeriodSpecified,
    List<int>? workPlanIdPeriodIn,
    List<int>? workPlanIdPeriodNotIn,
    int? auditorIdPeriodGreaterThan,
    int? auditorIdPeriodLessThan,
    int? auditorIdPeriodGreaterThanOrEqual,
    int? auditorIdPeriodLessThanOrEqual,
    int? auditorIdPeriodEquals,
    int? auditorIdPeriodNotEquals,
    bool? auditorIdPeriodSpecified,
    List<int>? auditorIdPeriodIn,
    List<int>? auditorIdPeriodNotIn,
    bool? distinct,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/milestone-audits/count';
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
      if (verifiedMilestonePeriodContains != null) r'verifiedMilestone.contains': verifiedMilestonePeriodContains,
      if (verifiedMilestonePeriodDoesNotContain != null) r'verifiedMilestone.doesNotContain': verifiedMilestonePeriodDoesNotContain,
      if (verifiedMilestonePeriodEquals != null) r'verifiedMilestone.equals': verifiedMilestonePeriodEquals,
      if (verifiedMilestonePeriodNotEquals != null) r'verifiedMilestone.notEquals': verifiedMilestonePeriodNotEquals,
      if (verifiedMilestonePeriodSpecified != null) r'verifiedMilestone.specified': verifiedMilestonePeriodSpecified,
      if (verifiedMilestonePeriodIn != null) r'verifiedMilestone.in': verifiedMilestonePeriodIn,
      if (verifiedMilestonePeriodNotIn != null) r'verifiedMilestone.notIn': verifiedMilestonePeriodNotIn,
      if (isSatisfactoryPeriodEquals != null) r'isSatisfactory.equals': isSatisfactoryPeriodEquals,
      if (isSatisfactoryPeriodNotEquals != null) r'isSatisfactory.notEquals': isSatisfactoryPeriodNotEquals,
      if (isSatisfactoryPeriodSpecified != null) r'isSatisfactory.specified': isSatisfactoryPeriodSpecified,
      if (isSatisfactoryPeriodIn != null) r'isSatisfactory.in': isSatisfactoryPeriodIn,
      if (isSatisfactoryPeriodNotIn != null) r'isSatisfactory.notIn': isSatisfactoryPeriodNotIn,
      if (auditDatePeriodGreaterThan != null) r'auditDate.greaterThan': auditDatePeriodGreaterThan,
      if (auditDatePeriodLessThan != null) r'auditDate.lessThan': auditDatePeriodLessThan,
      if (auditDatePeriodGreaterThanOrEqual != null) r'auditDate.greaterThanOrEqual': auditDatePeriodGreaterThanOrEqual,
      if (auditDatePeriodLessThanOrEqual != null) r'auditDate.lessThanOrEqual': auditDatePeriodLessThanOrEqual,
      if (auditDatePeriodEquals != null) r'auditDate.equals': auditDatePeriodEquals,
      if (auditDatePeriodNotEquals != null) r'auditDate.notEquals': auditDatePeriodNotEquals,
      if (auditDatePeriodSpecified != null) r'auditDate.specified': auditDatePeriodSpecified,
      if (auditDatePeriodIn != null) r'auditDate.in': auditDatePeriodIn,
      if (auditDatePeriodNotIn != null) r'auditDate.notIn': auditDatePeriodNotIn,
      if (latitudePeriodGreaterThan != null) r'latitude.greaterThan': latitudePeriodGreaterThan,
      if (latitudePeriodLessThan != null) r'latitude.lessThan': latitudePeriodLessThan,
      if (latitudePeriodGreaterThanOrEqual != null) r'latitude.greaterThanOrEqual': latitudePeriodGreaterThanOrEqual,
      if (latitudePeriodLessThanOrEqual != null) r'latitude.lessThanOrEqual': latitudePeriodLessThanOrEqual,
      if (latitudePeriodEquals != null) r'latitude.equals': latitudePeriodEquals,
      if (latitudePeriodNotEquals != null) r'latitude.notEquals': latitudePeriodNotEquals,
      if (latitudePeriodSpecified != null) r'latitude.specified': latitudePeriodSpecified,
      if (latitudePeriodIn != null) r'latitude.in': latitudePeriodIn,
      if (latitudePeriodNotIn != null) r'latitude.notIn': latitudePeriodNotIn,
      if (longitudePeriodGreaterThan != null) r'longitude.greaterThan': longitudePeriodGreaterThan,
      if (longitudePeriodLessThan != null) r'longitude.lessThan': longitudePeriodLessThan,
      if (longitudePeriodGreaterThanOrEqual != null) r'longitude.greaterThanOrEqual': longitudePeriodGreaterThanOrEqual,
      if (longitudePeriodLessThanOrEqual != null) r'longitude.lessThanOrEqual': longitudePeriodLessThanOrEqual,
      if (longitudePeriodEquals != null) r'longitude.equals': longitudePeriodEquals,
      if (longitudePeriodNotEquals != null) r'longitude.notEquals': longitudePeriodNotEquals,
      if (longitudePeriodSpecified != null) r'longitude.specified': longitudePeriodSpecified,
      if (longitudePeriodIn != null) r'longitude.in': longitudePeriodIn,
      if (longitudePeriodNotIn != null) r'longitude.notIn': longitudePeriodNotIn,
      if (workPlanIdPeriodGreaterThan != null) r'workPlanId.greaterThan': workPlanIdPeriodGreaterThan,
      if (workPlanIdPeriodLessThan != null) r'workPlanId.lessThan': workPlanIdPeriodLessThan,
      if (workPlanIdPeriodGreaterThanOrEqual != null) r'workPlanId.greaterThanOrEqual': workPlanIdPeriodGreaterThanOrEqual,
      if (workPlanIdPeriodLessThanOrEqual != null) r'workPlanId.lessThanOrEqual': workPlanIdPeriodLessThanOrEqual,
      if (workPlanIdPeriodEquals != null) r'workPlanId.equals': workPlanIdPeriodEquals,
      if (workPlanIdPeriodNotEquals != null) r'workPlanId.notEquals': workPlanIdPeriodNotEquals,
      if (workPlanIdPeriodSpecified != null) r'workPlanId.specified': workPlanIdPeriodSpecified,
      if (workPlanIdPeriodIn != null) r'workPlanId.in': workPlanIdPeriodIn,
      if (workPlanIdPeriodNotIn != null) r'workPlanId.notIn': workPlanIdPeriodNotIn,
      if (auditorIdPeriodGreaterThan != null) r'auditorId.greaterThan': auditorIdPeriodGreaterThan,
      if (auditorIdPeriodLessThan != null) r'auditorId.lessThan': auditorIdPeriodLessThan,
      if (auditorIdPeriodGreaterThanOrEqual != null) r'auditorId.greaterThanOrEqual': auditorIdPeriodGreaterThanOrEqual,
      if (auditorIdPeriodLessThanOrEqual != null) r'auditorId.lessThanOrEqual': auditorIdPeriodLessThanOrEqual,
      if (auditorIdPeriodEquals != null) r'auditorId.equals': auditorIdPeriodEquals,
      if (auditorIdPeriodNotEquals != null) r'auditorId.notEquals': auditorIdPeriodNotEquals,
      if (auditorIdPeriodSpecified != null) r'auditorId.specified': auditorIdPeriodSpecified,
      if (auditorIdPeriodIn != null) r'auditorId.in': auditorIdPeriodIn,
      if (auditorIdPeriodNotIn != null) r'auditorId.notIn': auditorIdPeriodNotIn,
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

  /// createMilestoneAudit
  /// 
  ///
  /// Parameters:
  /// * [milestoneAuditDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MilestoneAuditDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MilestoneAuditDTO>> createMilestoneAudit({ 
    required MilestoneAuditDTO milestoneAuditDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/milestone-audits';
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
_bodyData=jsonEncode(milestoneAuditDTO);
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

    MilestoneAuditDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MilestoneAuditDTO, MilestoneAuditDTO>(rawData, 'MilestoneAuditDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MilestoneAuditDTO>(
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

  /// deleteMilestoneAudit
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
  Future<Response<void>> deleteMilestoneAudit({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/milestone-audits/{id}'.replaceAll('{' r'id' '}', id.toString());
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

  /// getAllMilestoneAudits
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
  /// * [verifiedMilestonePeriodContains] 
  /// * [verifiedMilestonePeriodDoesNotContain] 
  /// * [verifiedMilestonePeriodEquals] 
  /// * [verifiedMilestonePeriodNotEquals] 
  /// * [verifiedMilestonePeriodSpecified] 
  /// * [verifiedMilestonePeriodIn] 
  /// * [verifiedMilestonePeriodNotIn] 
  /// * [isSatisfactoryPeriodEquals] 
  /// * [isSatisfactoryPeriodNotEquals] 
  /// * [isSatisfactoryPeriodSpecified] 
  /// * [isSatisfactoryPeriodIn] 
  /// * [isSatisfactoryPeriodNotIn] 
  /// * [auditDatePeriodGreaterThan] 
  /// * [auditDatePeriodLessThan] 
  /// * [auditDatePeriodGreaterThanOrEqual] 
  /// * [auditDatePeriodLessThanOrEqual] 
  /// * [auditDatePeriodEquals] 
  /// * [auditDatePeriodNotEquals] 
  /// * [auditDatePeriodSpecified] 
  /// * [auditDatePeriodIn] 
  /// * [auditDatePeriodNotIn] 
  /// * [latitudePeriodGreaterThan] 
  /// * [latitudePeriodLessThan] 
  /// * [latitudePeriodGreaterThanOrEqual] 
  /// * [latitudePeriodLessThanOrEqual] 
  /// * [latitudePeriodEquals] 
  /// * [latitudePeriodNotEquals] 
  /// * [latitudePeriodSpecified] 
  /// * [latitudePeriodIn] 
  /// * [latitudePeriodNotIn] 
  /// * [longitudePeriodGreaterThan] 
  /// * [longitudePeriodLessThan] 
  /// * [longitudePeriodGreaterThanOrEqual] 
  /// * [longitudePeriodLessThanOrEqual] 
  /// * [longitudePeriodEquals] 
  /// * [longitudePeriodNotEquals] 
  /// * [longitudePeriodSpecified] 
  /// * [longitudePeriodIn] 
  /// * [longitudePeriodNotIn] 
  /// * [workPlanIdPeriodGreaterThan] 
  /// * [workPlanIdPeriodLessThan] 
  /// * [workPlanIdPeriodGreaterThanOrEqual] 
  /// * [workPlanIdPeriodLessThanOrEqual] 
  /// * [workPlanIdPeriodEquals] 
  /// * [workPlanIdPeriodNotEquals] 
  /// * [workPlanIdPeriodSpecified] 
  /// * [workPlanIdPeriodIn] 
  /// * [workPlanIdPeriodNotIn] 
  /// * [auditorIdPeriodGreaterThan] 
  /// * [auditorIdPeriodLessThan] 
  /// * [auditorIdPeriodGreaterThanOrEqual] 
  /// * [auditorIdPeriodLessThanOrEqual] 
  /// * [auditorIdPeriodEquals] 
  /// * [auditorIdPeriodNotEquals] 
  /// * [auditorIdPeriodSpecified] 
  /// * [auditorIdPeriodIn] 
  /// * [auditorIdPeriodNotIn] 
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
  /// Returns a [Future] containing a [Response] with a [List<MilestoneAuditDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<MilestoneAuditDTO>>> getAllMilestoneAudits({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? verifiedMilestonePeriodContains,
    String? verifiedMilestonePeriodDoesNotContain,
    String? verifiedMilestonePeriodEquals,
    String? verifiedMilestonePeriodNotEquals,
    bool? verifiedMilestonePeriodSpecified,
    List<String>? verifiedMilestonePeriodIn,
    List<String>? verifiedMilestonePeriodNotIn,
    bool? isSatisfactoryPeriodEquals,
    bool? isSatisfactoryPeriodNotEquals,
    bool? isSatisfactoryPeriodSpecified,
    List<bool>? isSatisfactoryPeriodIn,
    List<bool>? isSatisfactoryPeriodNotIn,
    DateTime? auditDatePeriodGreaterThan,
    DateTime? auditDatePeriodLessThan,
    DateTime? auditDatePeriodGreaterThanOrEqual,
    DateTime? auditDatePeriodLessThanOrEqual,
    DateTime? auditDatePeriodEquals,
    DateTime? auditDatePeriodNotEquals,
    bool? auditDatePeriodSpecified,
    List<DateTime>? auditDatePeriodIn,
    List<DateTime>? auditDatePeriodNotIn,
    double? latitudePeriodGreaterThan,
    double? latitudePeriodLessThan,
    double? latitudePeriodGreaterThanOrEqual,
    double? latitudePeriodLessThanOrEqual,
    double? latitudePeriodEquals,
    double? latitudePeriodNotEquals,
    bool? latitudePeriodSpecified,
    List<double>? latitudePeriodIn,
    List<double>? latitudePeriodNotIn,
    double? longitudePeriodGreaterThan,
    double? longitudePeriodLessThan,
    double? longitudePeriodGreaterThanOrEqual,
    double? longitudePeriodLessThanOrEqual,
    double? longitudePeriodEquals,
    double? longitudePeriodNotEquals,
    bool? longitudePeriodSpecified,
    List<double>? longitudePeriodIn,
    List<double>? longitudePeriodNotIn,
    int? workPlanIdPeriodGreaterThan,
    int? workPlanIdPeriodLessThan,
    int? workPlanIdPeriodGreaterThanOrEqual,
    int? workPlanIdPeriodLessThanOrEqual,
    int? workPlanIdPeriodEquals,
    int? workPlanIdPeriodNotEquals,
    bool? workPlanIdPeriodSpecified,
    List<int>? workPlanIdPeriodIn,
    List<int>? workPlanIdPeriodNotIn,
    int? auditorIdPeriodGreaterThan,
    int? auditorIdPeriodLessThan,
    int? auditorIdPeriodGreaterThanOrEqual,
    int? auditorIdPeriodLessThanOrEqual,
    int? auditorIdPeriodEquals,
    int? auditorIdPeriodNotEquals,
    bool? auditorIdPeriodSpecified,
    List<int>? auditorIdPeriodIn,
    List<int>? auditorIdPeriodNotIn,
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
    final _path = r'/api/milestone-audits';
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
      if (verifiedMilestonePeriodContains != null) r'verifiedMilestone.contains': verifiedMilestonePeriodContains,
      if (verifiedMilestonePeriodDoesNotContain != null) r'verifiedMilestone.doesNotContain': verifiedMilestonePeriodDoesNotContain,
      if (verifiedMilestonePeriodEquals != null) r'verifiedMilestone.equals': verifiedMilestonePeriodEquals,
      if (verifiedMilestonePeriodNotEquals != null) r'verifiedMilestone.notEquals': verifiedMilestonePeriodNotEquals,
      if (verifiedMilestonePeriodSpecified != null) r'verifiedMilestone.specified': verifiedMilestonePeriodSpecified,
      if (verifiedMilestonePeriodIn != null) r'verifiedMilestone.in': verifiedMilestonePeriodIn,
      if (verifiedMilestonePeriodNotIn != null) r'verifiedMilestone.notIn': verifiedMilestonePeriodNotIn,
      if (isSatisfactoryPeriodEquals != null) r'isSatisfactory.equals': isSatisfactoryPeriodEquals,
      if (isSatisfactoryPeriodNotEquals != null) r'isSatisfactory.notEquals': isSatisfactoryPeriodNotEquals,
      if (isSatisfactoryPeriodSpecified != null) r'isSatisfactory.specified': isSatisfactoryPeriodSpecified,
      if (isSatisfactoryPeriodIn != null) r'isSatisfactory.in': isSatisfactoryPeriodIn,
      if (isSatisfactoryPeriodNotIn != null) r'isSatisfactory.notIn': isSatisfactoryPeriodNotIn,
      if (auditDatePeriodGreaterThan != null) r'auditDate.greaterThan': auditDatePeriodGreaterThan,
      if (auditDatePeriodLessThan != null) r'auditDate.lessThan': auditDatePeriodLessThan,
      if (auditDatePeriodGreaterThanOrEqual != null) r'auditDate.greaterThanOrEqual': auditDatePeriodGreaterThanOrEqual,
      if (auditDatePeriodLessThanOrEqual != null) r'auditDate.lessThanOrEqual': auditDatePeriodLessThanOrEqual,
      if (auditDatePeriodEquals != null) r'auditDate.equals': auditDatePeriodEquals,
      if (auditDatePeriodNotEquals != null) r'auditDate.notEquals': auditDatePeriodNotEquals,
      if (auditDatePeriodSpecified != null) r'auditDate.specified': auditDatePeriodSpecified,
      if (auditDatePeriodIn != null) r'auditDate.in': auditDatePeriodIn,
      if (auditDatePeriodNotIn != null) r'auditDate.notIn': auditDatePeriodNotIn,
      if (latitudePeriodGreaterThan != null) r'latitude.greaterThan': latitudePeriodGreaterThan,
      if (latitudePeriodLessThan != null) r'latitude.lessThan': latitudePeriodLessThan,
      if (latitudePeriodGreaterThanOrEqual != null) r'latitude.greaterThanOrEqual': latitudePeriodGreaterThanOrEqual,
      if (latitudePeriodLessThanOrEqual != null) r'latitude.lessThanOrEqual': latitudePeriodLessThanOrEqual,
      if (latitudePeriodEquals != null) r'latitude.equals': latitudePeriodEquals,
      if (latitudePeriodNotEquals != null) r'latitude.notEquals': latitudePeriodNotEquals,
      if (latitudePeriodSpecified != null) r'latitude.specified': latitudePeriodSpecified,
      if (latitudePeriodIn != null) r'latitude.in': latitudePeriodIn,
      if (latitudePeriodNotIn != null) r'latitude.notIn': latitudePeriodNotIn,
      if (longitudePeriodGreaterThan != null) r'longitude.greaterThan': longitudePeriodGreaterThan,
      if (longitudePeriodLessThan != null) r'longitude.lessThan': longitudePeriodLessThan,
      if (longitudePeriodGreaterThanOrEqual != null) r'longitude.greaterThanOrEqual': longitudePeriodGreaterThanOrEqual,
      if (longitudePeriodLessThanOrEqual != null) r'longitude.lessThanOrEqual': longitudePeriodLessThanOrEqual,
      if (longitudePeriodEquals != null) r'longitude.equals': longitudePeriodEquals,
      if (longitudePeriodNotEquals != null) r'longitude.notEquals': longitudePeriodNotEquals,
      if (longitudePeriodSpecified != null) r'longitude.specified': longitudePeriodSpecified,
      if (longitudePeriodIn != null) r'longitude.in': longitudePeriodIn,
      if (longitudePeriodNotIn != null) r'longitude.notIn': longitudePeriodNotIn,
      if (workPlanIdPeriodGreaterThan != null) r'workPlanId.greaterThan': workPlanIdPeriodGreaterThan,
      if (workPlanIdPeriodLessThan != null) r'workPlanId.lessThan': workPlanIdPeriodLessThan,
      if (workPlanIdPeriodGreaterThanOrEqual != null) r'workPlanId.greaterThanOrEqual': workPlanIdPeriodGreaterThanOrEqual,
      if (workPlanIdPeriodLessThanOrEqual != null) r'workPlanId.lessThanOrEqual': workPlanIdPeriodLessThanOrEqual,
      if (workPlanIdPeriodEquals != null) r'workPlanId.equals': workPlanIdPeriodEquals,
      if (workPlanIdPeriodNotEquals != null) r'workPlanId.notEquals': workPlanIdPeriodNotEquals,
      if (workPlanIdPeriodSpecified != null) r'workPlanId.specified': workPlanIdPeriodSpecified,
      if (workPlanIdPeriodIn != null) r'workPlanId.in': workPlanIdPeriodIn,
      if (workPlanIdPeriodNotIn != null) r'workPlanId.notIn': workPlanIdPeriodNotIn,
      if (auditorIdPeriodGreaterThan != null) r'auditorId.greaterThan': auditorIdPeriodGreaterThan,
      if (auditorIdPeriodLessThan != null) r'auditorId.lessThan': auditorIdPeriodLessThan,
      if (auditorIdPeriodGreaterThanOrEqual != null) r'auditorId.greaterThanOrEqual': auditorIdPeriodGreaterThanOrEqual,
      if (auditorIdPeriodLessThanOrEqual != null) r'auditorId.lessThanOrEqual': auditorIdPeriodLessThanOrEqual,
      if (auditorIdPeriodEquals != null) r'auditorId.equals': auditorIdPeriodEquals,
      if (auditorIdPeriodNotEquals != null) r'auditorId.notEquals': auditorIdPeriodNotEquals,
      if (auditorIdPeriodSpecified != null) r'auditorId.specified': auditorIdPeriodSpecified,
      if (auditorIdPeriodIn != null) r'auditorId.in': auditorIdPeriodIn,
      if (auditorIdPeriodNotIn != null) r'auditorId.notIn': auditorIdPeriodNotIn,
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

    List<MilestoneAuditDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<MilestoneAuditDTO>, MilestoneAuditDTO>(rawData, 'List<MilestoneAuditDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<MilestoneAuditDTO>>(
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

  /// getMilestoneAudit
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
  /// Returns a [Future] containing a [Response] with a [MilestoneAuditDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MilestoneAuditDTO>> getMilestoneAudit({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/milestone-audits/{id}'.replaceAll('{' r'id' '}', id.toString());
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

    MilestoneAuditDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MilestoneAuditDTO, MilestoneAuditDTO>(rawData, 'MilestoneAuditDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MilestoneAuditDTO>(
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

  /// partialUpdateMilestoneAudit
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [milestoneAuditDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MilestoneAuditDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MilestoneAuditDTO>> partialUpdateMilestoneAudit({ 
    required int id,
    required MilestoneAuditDTO milestoneAuditDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/milestone-audits/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(milestoneAuditDTO);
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

    MilestoneAuditDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MilestoneAuditDTO, MilestoneAuditDTO>(rawData, 'MilestoneAuditDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MilestoneAuditDTO>(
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

  /// updateMilestoneAudit
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [milestoneAuditDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [MilestoneAuditDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MilestoneAuditDTO>> updateMilestoneAudit({ 
    required int id,
    required MilestoneAuditDTO milestoneAuditDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/milestone-audits/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(milestoneAuditDTO);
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

    MilestoneAuditDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<MilestoneAuditDTO, MilestoneAuditDTO>(rawData, 'MilestoneAuditDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MilestoneAuditDTO>(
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
