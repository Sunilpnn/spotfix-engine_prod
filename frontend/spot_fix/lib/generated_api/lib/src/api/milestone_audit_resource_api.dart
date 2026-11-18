//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/milestone_audit_dto.dart';

class MilestoneAuditResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const MilestoneAuditResourceApi(this._dio, this._serializers);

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
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? verifiedMilestonePeriodContains,
    String? verifiedMilestonePeriodDoesNotContain,
    String? verifiedMilestonePeriodEquals,
    String? verifiedMilestonePeriodNotEquals,
    bool? verifiedMilestonePeriodSpecified,
    BuiltList<String>? verifiedMilestonePeriodIn,
    BuiltList<String>? verifiedMilestonePeriodNotIn,
    bool? isSatisfactoryPeriodEquals,
    bool? isSatisfactoryPeriodNotEquals,
    bool? isSatisfactoryPeriodSpecified,
    BuiltList<bool>? isSatisfactoryPeriodIn,
    BuiltList<bool>? isSatisfactoryPeriodNotIn,
    DateTime? auditDatePeriodGreaterThan,
    DateTime? auditDatePeriodLessThan,
    DateTime? auditDatePeriodGreaterThanOrEqual,
    DateTime? auditDatePeriodLessThanOrEqual,
    DateTime? auditDatePeriodEquals,
    DateTime? auditDatePeriodNotEquals,
    bool? auditDatePeriodSpecified,
    BuiltList<DateTime>? auditDatePeriodIn,
    BuiltList<DateTime>? auditDatePeriodNotIn,
    double? latitudePeriodGreaterThan,
    double? latitudePeriodLessThan,
    double? latitudePeriodGreaterThanOrEqual,
    double? latitudePeriodLessThanOrEqual,
    double? latitudePeriodEquals,
    double? latitudePeriodNotEquals,
    bool? latitudePeriodSpecified,
    BuiltList<double>? latitudePeriodIn,
    BuiltList<double>? latitudePeriodNotIn,
    double? longitudePeriodGreaterThan,
    double? longitudePeriodLessThan,
    double? longitudePeriodGreaterThanOrEqual,
    double? longitudePeriodLessThanOrEqual,
    double? longitudePeriodEquals,
    double? longitudePeriodNotEquals,
    bool? longitudePeriodSpecified,
    BuiltList<double>? longitudePeriodIn,
    BuiltList<double>? longitudePeriodNotIn,
    int? workPlanIdPeriodGreaterThan,
    int? workPlanIdPeriodLessThan,
    int? workPlanIdPeriodGreaterThanOrEqual,
    int? workPlanIdPeriodLessThanOrEqual,
    int? workPlanIdPeriodEquals,
    int? workPlanIdPeriodNotEquals,
    bool? workPlanIdPeriodSpecified,
    BuiltList<int>? workPlanIdPeriodIn,
    BuiltList<int>? workPlanIdPeriodNotIn,
    int? auditorIdPeriodGreaterThan,
    int? auditorIdPeriodLessThan,
    int? auditorIdPeriodGreaterThanOrEqual,
    int? auditorIdPeriodLessThanOrEqual,
    int? auditorIdPeriodEquals,
    int? auditorIdPeriodNotEquals,
    bool? auditorIdPeriodSpecified,
    BuiltList<int>? auditorIdPeriodIn,
    BuiltList<int>? auditorIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': encodeQueryParameter(_serializers, idPeriodGreaterThan, const FullType(int)),
      if (idPeriodLessThan != null) r'id.lessThan': encodeQueryParameter(_serializers, idPeriodLessThan, const FullType(int)),
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': encodeQueryParameter(_serializers, idPeriodGreaterThanOrEqual, const FullType(int)),
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': encodeQueryParameter(_serializers, idPeriodLessThanOrEqual, const FullType(int)),
      if (idPeriodEquals != null) r'id.equals': encodeQueryParameter(_serializers, idPeriodEquals, const FullType(int)),
      if (idPeriodNotEquals != null) r'id.notEquals': encodeQueryParameter(_serializers, idPeriodNotEquals, const FullType(int)),
      if (idPeriodSpecified != null) r'id.specified': encodeQueryParameter(_serializers, idPeriodSpecified, const FullType(bool)),
      if (idPeriodIn != null) r'id.in': encodeCollectionQueryParameter<int>(_serializers, idPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (idPeriodNotIn != null) r'id.notIn': encodeCollectionQueryParameter<int>(_serializers, idPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (verifiedMilestonePeriodContains != null) r'verifiedMilestone.contains': encodeQueryParameter(_serializers, verifiedMilestonePeriodContains, const FullType(String)),
      if (verifiedMilestonePeriodDoesNotContain != null) r'verifiedMilestone.doesNotContain': encodeQueryParameter(_serializers, verifiedMilestonePeriodDoesNotContain, const FullType(String)),
      if (verifiedMilestonePeriodEquals != null) r'verifiedMilestone.equals': encodeQueryParameter(_serializers, verifiedMilestonePeriodEquals, const FullType(String)),
      if (verifiedMilestonePeriodNotEquals != null) r'verifiedMilestone.notEquals': encodeQueryParameter(_serializers, verifiedMilestonePeriodNotEquals, const FullType(String)),
      if (verifiedMilestonePeriodSpecified != null) r'verifiedMilestone.specified': encodeQueryParameter(_serializers, verifiedMilestonePeriodSpecified, const FullType(bool)),
      if (verifiedMilestonePeriodIn != null) r'verifiedMilestone.in': encodeCollectionQueryParameter<String>(_serializers, verifiedMilestonePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (verifiedMilestonePeriodNotIn != null) r'verifiedMilestone.notIn': encodeCollectionQueryParameter<String>(_serializers, verifiedMilestonePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (isSatisfactoryPeriodEquals != null) r'isSatisfactory.equals': encodeQueryParameter(_serializers, isSatisfactoryPeriodEquals, const FullType(bool)),
      if (isSatisfactoryPeriodNotEquals != null) r'isSatisfactory.notEquals': encodeQueryParameter(_serializers, isSatisfactoryPeriodNotEquals, const FullType(bool)),
      if (isSatisfactoryPeriodSpecified != null) r'isSatisfactory.specified': encodeQueryParameter(_serializers, isSatisfactoryPeriodSpecified, const FullType(bool)),
      if (isSatisfactoryPeriodIn != null) r'isSatisfactory.in': encodeCollectionQueryParameter<bool>(_serializers, isSatisfactoryPeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (isSatisfactoryPeriodNotIn != null) r'isSatisfactory.notIn': encodeCollectionQueryParameter<bool>(_serializers, isSatisfactoryPeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (auditDatePeriodGreaterThan != null) r'auditDate.greaterThan': encodeQueryParameter(_serializers, auditDatePeriodGreaterThan, const FullType(DateTime)),
      if (auditDatePeriodLessThan != null) r'auditDate.lessThan': encodeQueryParameter(_serializers, auditDatePeriodLessThan, const FullType(DateTime)),
      if (auditDatePeriodGreaterThanOrEqual != null) r'auditDate.greaterThanOrEqual': encodeQueryParameter(_serializers, auditDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (auditDatePeriodLessThanOrEqual != null) r'auditDate.lessThanOrEqual': encodeQueryParameter(_serializers, auditDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (auditDatePeriodEquals != null) r'auditDate.equals': encodeQueryParameter(_serializers, auditDatePeriodEquals, const FullType(DateTime)),
      if (auditDatePeriodNotEquals != null) r'auditDate.notEquals': encodeQueryParameter(_serializers, auditDatePeriodNotEquals, const FullType(DateTime)),
      if (auditDatePeriodSpecified != null) r'auditDate.specified': encodeQueryParameter(_serializers, auditDatePeriodSpecified, const FullType(bool)),
      if (auditDatePeriodIn != null) r'auditDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, auditDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (auditDatePeriodNotIn != null) r'auditDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, auditDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (latitudePeriodGreaterThan != null) r'latitude.greaterThan': encodeQueryParameter(_serializers, latitudePeriodGreaterThan, const FullType(double)),
      if (latitudePeriodLessThan != null) r'latitude.lessThan': encodeQueryParameter(_serializers, latitudePeriodLessThan, const FullType(double)),
      if (latitudePeriodGreaterThanOrEqual != null) r'latitude.greaterThanOrEqual': encodeQueryParameter(_serializers, latitudePeriodGreaterThanOrEqual, const FullType(double)),
      if (latitudePeriodLessThanOrEqual != null) r'latitude.lessThanOrEqual': encodeQueryParameter(_serializers, latitudePeriodLessThanOrEqual, const FullType(double)),
      if (latitudePeriodEquals != null) r'latitude.equals': encodeQueryParameter(_serializers, latitudePeriodEquals, const FullType(double)),
      if (latitudePeriodNotEquals != null) r'latitude.notEquals': encodeQueryParameter(_serializers, latitudePeriodNotEquals, const FullType(double)),
      if (latitudePeriodSpecified != null) r'latitude.specified': encodeQueryParameter(_serializers, latitudePeriodSpecified, const FullType(bool)),
      if (latitudePeriodIn != null) r'latitude.in': encodeCollectionQueryParameter<double>(_serializers, latitudePeriodIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (latitudePeriodNotIn != null) r'latitude.notIn': encodeCollectionQueryParameter<double>(_serializers, latitudePeriodNotIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (longitudePeriodGreaterThan != null) r'longitude.greaterThan': encodeQueryParameter(_serializers, longitudePeriodGreaterThan, const FullType(double)),
      if (longitudePeriodLessThan != null) r'longitude.lessThan': encodeQueryParameter(_serializers, longitudePeriodLessThan, const FullType(double)),
      if (longitudePeriodGreaterThanOrEqual != null) r'longitude.greaterThanOrEqual': encodeQueryParameter(_serializers, longitudePeriodGreaterThanOrEqual, const FullType(double)),
      if (longitudePeriodLessThanOrEqual != null) r'longitude.lessThanOrEqual': encodeQueryParameter(_serializers, longitudePeriodLessThanOrEqual, const FullType(double)),
      if (longitudePeriodEquals != null) r'longitude.equals': encodeQueryParameter(_serializers, longitudePeriodEquals, const FullType(double)),
      if (longitudePeriodNotEquals != null) r'longitude.notEquals': encodeQueryParameter(_serializers, longitudePeriodNotEquals, const FullType(double)),
      if (longitudePeriodSpecified != null) r'longitude.specified': encodeQueryParameter(_serializers, longitudePeriodSpecified, const FullType(bool)),
      if (longitudePeriodIn != null) r'longitude.in': encodeCollectionQueryParameter<double>(_serializers, longitudePeriodIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (longitudePeriodNotIn != null) r'longitude.notIn': encodeCollectionQueryParameter<double>(_serializers, longitudePeriodNotIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (workPlanIdPeriodGreaterThan != null) r'workPlanId.greaterThan': encodeQueryParameter(_serializers, workPlanIdPeriodGreaterThan, const FullType(int)),
      if (workPlanIdPeriodLessThan != null) r'workPlanId.lessThan': encodeQueryParameter(_serializers, workPlanIdPeriodLessThan, const FullType(int)),
      if (workPlanIdPeriodGreaterThanOrEqual != null) r'workPlanId.greaterThanOrEqual': encodeQueryParameter(_serializers, workPlanIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (workPlanIdPeriodLessThanOrEqual != null) r'workPlanId.lessThanOrEqual': encodeQueryParameter(_serializers, workPlanIdPeriodLessThanOrEqual, const FullType(int)),
      if (workPlanIdPeriodEquals != null) r'workPlanId.equals': encodeQueryParameter(_serializers, workPlanIdPeriodEquals, const FullType(int)),
      if (workPlanIdPeriodNotEquals != null) r'workPlanId.notEquals': encodeQueryParameter(_serializers, workPlanIdPeriodNotEquals, const FullType(int)),
      if (workPlanIdPeriodSpecified != null) r'workPlanId.specified': encodeQueryParameter(_serializers, workPlanIdPeriodSpecified, const FullType(bool)),
      if (workPlanIdPeriodIn != null) r'workPlanId.in': encodeCollectionQueryParameter<int>(_serializers, workPlanIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (workPlanIdPeriodNotIn != null) r'workPlanId.notIn': encodeCollectionQueryParameter<int>(_serializers, workPlanIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (auditorIdPeriodGreaterThan != null) r'auditorId.greaterThan': encodeQueryParameter(_serializers, auditorIdPeriodGreaterThan, const FullType(int)),
      if (auditorIdPeriodLessThan != null) r'auditorId.lessThan': encodeQueryParameter(_serializers, auditorIdPeriodLessThan, const FullType(int)),
      if (auditorIdPeriodGreaterThanOrEqual != null) r'auditorId.greaterThanOrEqual': encodeQueryParameter(_serializers, auditorIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (auditorIdPeriodLessThanOrEqual != null) r'auditorId.lessThanOrEqual': encodeQueryParameter(_serializers, auditorIdPeriodLessThanOrEqual, const FullType(int)),
      if (auditorIdPeriodEquals != null) r'auditorId.equals': encodeQueryParameter(_serializers, auditorIdPeriodEquals, const FullType(int)),
      if (auditorIdPeriodNotEquals != null) r'auditorId.notEquals': encodeQueryParameter(_serializers, auditorIdPeriodNotEquals, const FullType(int)),
      if (auditorIdPeriodSpecified != null) r'auditorId.specified': encodeQueryParameter(_serializers, auditorIdPeriodSpecified, const FullType(bool)),
      if (auditorIdPeriodIn != null) r'auditorId.in': encodeCollectionQueryParameter<int>(_serializers, auditorIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (auditorIdPeriodNotIn != null) r'auditorId.notIn': encodeCollectionQueryParameter<int>(_serializers, auditorIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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
      const _type = FullType(MilestoneAuditDTO);
      _bodyData = _serializers.serialize(milestoneAuditDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(MilestoneAuditDTO),
      ) as MilestoneAuditDTO;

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
    final _path = r'/api/milestone-audits/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<MilestoneAuditDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<MilestoneAuditDTO>>> getAllMilestoneAudits({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? verifiedMilestonePeriodContains,
    String? verifiedMilestonePeriodDoesNotContain,
    String? verifiedMilestonePeriodEquals,
    String? verifiedMilestonePeriodNotEquals,
    bool? verifiedMilestonePeriodSpecified,
    BuiltList<String>? verifiedMilestonePeriodIn,
    BuiltList<String>? verifiedMilestonePeriodNotIn,
    bool? isSatisfactoryPeriodEquals,
    bool? isSatisfactoryPeriodNotEquals,
    bool? isSatisfactoryPeriodSpecified,
    BuiltList<bool>? isSatisfactoryPeriodIn,
    BuiltList<bool>? isSatisfactoryPeriodNotIn,
    DateTime? auditDatePeriodGreaterThan,
    DateTime? auditDatePeriodLessThan,
    DateTime? auditDatePeriodGreaterThanOrEqual,
    DateTime? auditDatePeriodLessThanOrEqual,
    DateTime? auditDatePeriodEquals,
    DateTime? auditDatePeriodNotEquals,
    bool? auditDatePeriodSpecified,
    BuiltList<DateTime>? auditDatePeriodIn,
    BuiltList<DateTime>? auditDatePeriodNotIn,
    double? latitudePeriodGreaterThan,
    double? latitudePeriodLessThan,
    double? latitudePeriodGreaterThanOrEqual,
    double? latitudePeriodLessThanOrEqual,
    double? latitudePeriodEquals,
    double? latitudePeriodNotEquals,
    bool? latitudePeriodSpecified,
    BuiltList<double>? latitudePeriodIn,
    BuiltList<double>? latitudePeriodNotIn,
    double? longitudePeriodGreaterThan,
    double? longitudePeriodLessThan,
    double? longitudePeriodGreaterThanOrEqual,
    double? longitudePeriodLessThanOrEqual,
    double? longitudePeriodEquals,
    double? longitudePeriodNotEquals,
    bool? longitudePeriodSpecified,
    BuiltList<double>? longitudePeriodIn,
    BuiltList<double>? longitudePeriodNotIn,
    int? workPlanIdPeriodGreaterThan,
    int? workPlanIdPeriodLessThan,
    int? workPlanIdPeriodGreaterThanOrEqual,
    int? workPlanIdPeriodLessThanOrEqual,
    int? workPlanIdPeriodEquals,
    int? workPlanIdPeriodNotEquals,
    bool? workPlanIdPeriodSpecified,
    BuiltList<int>? workPlanIdPeriodIn,
    BuiltList<int>? workPlanIdPeriodNotIn,
    int? auditorIdPeriodGreaterThan,
    int? auditorIdPeriodLessThan,
    int? auditorIdPeriodGreaterThanOrEqual,
    int? auditorIdPeriodLessThanOrEqual,
    int? auditorIdPeriodEquals,
    int? auditorIdPeriodNotEquals,
    bool? auditorIdPeriodSpecified,
    BuiltList<int>? auditorIdPeriodIn,
    BuiltList<int>? auditorIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': encodeQueryParameter(_serializers, idPeriodGreaterThan, const FullType(int)),
      if (idPeriodLessThan != null) r'id.lessThan': encodeQueryParameter(_serializers, idPeriodLessThan, const FullType(int)),
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': encodeQueryParameter(_serializers, idPeriodGreaterThanOrEqual, const FullType(int)),
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': encodeQueryParameter(_serializers, idPeriodLessThanOrEqual, const FullType(int)),
      if (idPeriodEquals != null) r'id.equals': encodeQueryParameter(_serializers, idPeriodEquals, const FullType(int)),
      if (idPeriodNotEquals != null) r'id.notEquals': encodeQueryParameter(_serializers, idPeriodNotEquals, const FullType(int)),
      if (idPeriodSpecified != null) r'id.specified': encodeQueryParameter(_serializers, idPeriodSpecified, const FullType(bool)),
      if (idPeriodIn != null) r'id.in': encodeCollectionQueryParameter<int>(_serializers, idPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (idPeriodNotIn != null) r'id.notIn': encodeCollectionQueryParameter<int>(_serializers, idPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (verifiedMilestonePeriodContains != null) r'verifiedMilestone.contains': encodeQueryParameter(_serializers, verifiedMilestonePeriodContains, const FullType(String)),
      if (verifiedMilestonePeriodDoesNotContain != null) r'verifiedMilestone.doesNotContain': encodeQueryParameter(_serializers, verifiedMilestonePeriodDoesNotContain, const FullType(String)),
      if (verifiedMilestonePeriodEquals != null) r'verifiedMilestone.equals': encodeQueryParameter(_serializers, verifiedMilestonePeriodEquals, const FullType(String)),
      if (verifiedMilestonePeriodNotEquals != null) r'verifiedMilestone.notEquals': encodeQueryParameter(_serializers, verifiedMilestonePeriodNotEquals, const FullType(String)),
      if (verifiedMilestonePeriodSpecified != null) r'verifiedMilestone.specified': encodeQueryParameter(_serializers, verifiedMilestonePeriodSpecified, const FullType(bool)),
      if (verifiedMilestonePeriodIn != null) r'verifiedMilestone.in': encodeCollectionQueryParameter<String>(_serializers, verifiedMilestonePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (verifiedMilestonePeriodNotIn != null) r'verifiedMilestone.notIn': encodeCollectionQueryParameter<String>(_serializers, verifiedMilestonePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (isSatisfactoryPeriodEquals != null) r'isSatisfactory.equals': encodeQueryParameter(_serializers, isSatisfactoryPeriodEquals, const FullType(bool)),
      if (isSatisfactoryPeriodNotEquals != null) r'isSatisfactory.notEquals': encodeQueryParameter(_serializers, isSatisfactoryPeriodNotEquals, const FullType(bool)),
      if (isSatisfactoryPeriodSpecified != null) r'isSatisfactory.specified': encodeQueryParameter(_serializers, isSatisfactoryPeriodSpecified, const FullType(bool)),
      if (isSatisfactoryPeriodIn != null) r'isSatisfactory.in': encodeCollectionQueryParameter<bool>(_serializers, isSatisfactoryPeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (isSatisfactoryPeriodNotIn != null) r'isSatisfactory.notIn': encodeCollectionQueryParameter<bool>(_serializers, isSatisfactoryPeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (auditDatePeriodGreaterThan != null) r'auditDate.greaterThan': encodeQueryParameter(_serializers, auditDatePeriodGreaterThan, const FullType(DateTime)),
      if (auditDatePeriodLessThan != null) r'auditDate.lessThan': encodeQueryParameter(_serializers, auditDatePeriodLessThan, const FullType(DateTime)),
      if (auditDatePeriodGreaterThanOrEqual != null) r'auditDate.greaterThanOrEqual': encodeQueryParameter(_serializers, auditDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (auditDatePeriodLessThanOrEqual != null) r'auditDate.lessThanOrEqual': encodeQueryParameter(_serializers, auditDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (auditDatePeriodEquals != null) r'auditDate.equals': encodeQueryParameter(_serializers, auditDatePeriodEquals, const FullType(DateTime)),
      if (auditDatePeriodNotEquals != null) r'auditDate.notEquals': encodeQueryParameter(_serializers, auditDatePeriodNotEquals, const FullType(DateTime)),
      if (auditDatePeriodSpecified != null) r'auditDate.specified': encodeQueryParameter(_serializers, auditDatePeriodSpecified, const FullType(bool)),
      if (auditDatePeriodIn != null) r'auditDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, auditDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (auditDatePeriodNotIn != null) r'auditDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, auditDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (latitudePeriodGreaterThan != null) r'latitude.greaterThan': encodeQueryParameter(_serializers, latitudePeriodGreaterThan, const FullType(double)),
      if (latitudePeriodLessThan != null) r'latitude.lessThan': encodeQueryParameter(_serializers, latitudePeriodLessThan, const FullType(double)),
      if (latitudePeriodGreaterThanOrEqual != null) r'latitude.greaterThanOrEqual': encodeQueryParameter(_serializers, latitudePeriodGreaterThanOrEqual, const FullType(double)),
      if (latitudePeriodLessThanOrEqual != null) r'latitude.lessThanOrEqual': encodeQueryParameter(_serializers, latitudePeriodLessThanOrEqual, const FullType(double)),
      if (latitudePeriodEquals != null) r'latitude.equals': encodeQueryParameter(_serializers, latitudePeriodEquals, const FullType(double)),
      if (latitudePeriodNotEquals != null) r'latitude.notEquals': encodeQueryParameter(_serializers, latitudePeriodNotEquals, const FullType(double)),
      if (latitudePeriodSpecified != null) r'latitude.specified': encodeQueryParameter(_serializers, latitudePeriodSpecified, const FullType(bool)),
      if (latitudePeriodIn != null) r'latitude.in': encodeCollectionQueryParameter<double>(_serializers, latitudePeriodIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (latitudePeriodNotIn != null) r'latitude.notIn': encodeCollectionQueryParameter<double>(_serializers, latitudePeriodNotIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (longitudePeriodGreaterThan != null) r'longitude.greaterThan': encodeQueryParameter(_serializers, longitudePeriodGreaterThan, const FullType(double)),
      if (longitudePeriodLessThan != null) r'longitude.lessThan': encodeQueryParameter(_serializers, longitudePeriodLessThan, const FullType(double)),
      if (longitudePeriodGreaterThanOrEqual != null) r'longitude.greaterThanOrEqual': encodeQueryParameter(_serializers, longitudePeriodGreaterThanOrEqual, const FullType(double)),
      if (longitudePeriodLessThanOrEqual != null) r'longitude.lessThanOrEqual': encodeQueryParameter(_serializers, longitudePeriodLessThanOrEqual, const FullType(double)),
      if (longitudePeriodEquals != null) r'longitude.equals': encodeQueryParameter(_serializers, longitudePeriodEquals, const FullType(double)),
      if (longitudePeriodNotEquals != null) r'longitude.notEquals': encodeQueryParameter(_serializers, longitudePeriodNotEquals, const FullType(double)),
      if (longitudePeriodSpecified != null) r'longitude.specified': encodeQueryParameter(_serializers, longitudePeriodSpecified, const FullType(bool)),
      if (longitudePeriodIn != null) r'longitude.in': encodeCollectionQueryParameter<double>(_serializers, longitudePeriodIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (longitudePeriodNotIn != null) r'longitude.notIn': encodeCollectionQueryParameter<double>(_serializers, longitudePeriodNotIn, const FullType(BuiltList, [FullType(double)]), format: ListFormat.multi,),
      if (workPlanIdPeriodGreaterThan != null) r'workPlanId.greaterThan': encodeQueryParameter(_serializers, workPlanIdPeriodGreaterThan, const FullType(int)),
      if (workPlanIdPeriodLessThan != null) r'workPlanId.lessThan': encodeQueryParameter(_serializers, workPlanIdPeriodLessThan, const FullType(int)),
      if (workPlanIdPeriodGreaterThanOrEqual != null) r'workPlanId.greaterThanOrEqual': encodeQueryParameter(_serializers, workPlanIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (workPlanIdPeriodLessThanOrEqual != null) r'workPlanId.lessThanOrEqual': encodeQueryParameter(_serializers, workPlanIdPeriodLessThanOrEqual, const FullType(int)),
      if (workPlanIdPeriodEquals != null) r'workPlanId.equals': encodeQueryParameter(_serializers, workPlanIdPeriodEquals, const FullType(int)),
      if (workPlanIdPeriodNotEquals != null) r'workPlanId.notEquals': encodeQueryParameter(_serializers, workPlanIdPeriodNotEquals, const FullType(int)),
      if (workPlanIdPeriodSpecified != null) r'workPlanId.specified': encodeQueryParameter(_serializers, workPlanIdPeriodSpecified, const FullType(bool)),
      if (workPlanIdPeriodIn != null) r'workPlanId.in': encodeCollectionQueryParameter<int>(_serializers, workPlanIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (workPlanIdPeriodNotIn != null) r'workPlanId.notIn': encodeCollectionQueryParameter<int>(_serializers, workPlanIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (auditorIdPeriodGreaterThan != null) r'auditorId.greaterThan': encodeQueryParameter(_serializers, auditorIdPeriodGreaterThan, const FullType(int)),
      if (auditorIdPeriodLessThan != null) r'auditorId.lessThan': encodeQueryParameter(_serializers, auditorIdPeriodLessThan, const FullType(int)),
      if (auditorIdPeriodGreaterThanOrEqual != null) r'auditorId.greaterThanOrEqual': encodeQueryParameter(_serializers, auditorIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (auditorIdPeriodLessThanOrEqual != null) r'auditorId.lessThanOrEqual': encodeQueryParameter(_serializers, auditorIdPeriodLessThanOrEqual, const FullType(int)),
      if (auditorIdPeriodEquals != null) r'auditorId.equals': encodeQueryParameter(_serializers, auditorIdPeriodEquals, const FullType(int)),
      if (auditorIdPeriodNotEquals != null) r'auditorId.notEquals': encodeQueryParameter(_serializers, auditorIdPeriodNotEquals, const FullType(int)),
      if (auditorIdPeriodSpecified != null) r'auditorId.specified': encodeQueryParameter(_serializers, auditorIdPeriodSpecified, const FullType(bool)),
      if (auditorIdPeriodIn != null) r'auditorId.in': encodeCollectionQueryParameter<int>(_serializers, auditorIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (auditorIdPeriodNotIn != null) r'auditorId.notIn': encodeCollectionQueryParameter<int>(_serializers, auditorIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

    BuiltList<MilestoneAuditDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(MilestoneAuditDTO)]),
      ) as BuiltList<MilestoneAuditDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<MilestoneAuditDTO>>(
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
    final _path = r'/api/milestone-audits/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(MilestoneAuditDTO),
      ) as MilestoneAuditDTO;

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
    final _path = r'/api/milestone-audits/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(MilestoneAuditDTO);
      _bodyData = _serializers.serialize(milestoneAuditDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(MilestoneAuditDTO),
      ) as MilestoneAuditDTO;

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
    final _path = r'/api/milestone-audits/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(MilestoneAuditDTO);
      _bodyData = _serializers.serialize(milestoneAuditDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(MilestoneAuditDTO),
      ) as MilestoneAuditDTO;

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
