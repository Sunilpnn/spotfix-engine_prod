//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/proxy_delegation_dto.dart';

class ProxyDelegationResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const ProxyDelegationResourceApi(this._dio, this._serializers);

  /// countProxyDelegations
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
  /// * [scopePeriodEquals] 
  /// * [scopePeriodNotEquals] 
  /// * [scopePeriodSpecified] 
  /// * [scopePeriodIn] 
  /// * [scopePeriodNotIn] 
  /// * [categoryPeriodEquals] 
  /// * [categoryPeriodNotEquals] 
  /// * [categoryPeriodSpecified] 
  /// * [categoryPeriodIn] 
  /// * [categoryPeriodNotIn] 
  /// * [delegatedDatePeriodGreaterThan] 
  /// * [delegatedDatePeriodLessThan] 
  /// * [delegatedDatePeriodGreaterThanOrEqual] 
  /// * [delegatedDatePeriodLessThanOrEqual] 
  /// * [delegatedDatePeriodEquals] 
  /// * [delegatedDatePeriodNotEquals] 
  /// * [delegatedDatePeriodSpecified] 
  /// * [delegatedDatePeriodIn] 
  /// * [delegatedDatePeriodNotIn] 
  /// * [expiryDatePeriodGreaterThan] 
  /// * [expiryDatePeriodLessThan] 
  /// * [expiryDatePeriodGreaterThanOrEqual] 
  /// * [expiryDatePeriodLessThanOrEqual] 
  /// * [expiryDatePeriodEquals] 
  /// * [expiryDatePeriodNotEquals] 
  /// * [expiryDatePeriodSpecified] 
  /// * [expiryDatePeriodIn] 
  /// * [expiryDatePeriodNotIn] 
  /// * [activePeriodEquals] 
  /// * [activePeriodNotEquals] 
  /// * [activePeriodSpecified] 
  /// * [activePeriodIn] 
  /// * [activePeriodNotIn] 
  /// * [wardIdPeriodGreaterThan] 
  /// * [wardIdPeriodLessThan] 
  /// * [wardIdPeriodGreaterThanOrEqual] 
  /// * [wardIdPeriodLessThanOrEqual] 
  /// * [wardIdPeriodEquals] 
  /// * [wardIdPeriodNotEquals] 
  /// * [wardIdPeriodSpecified] 
  /// * [wardIdPeriodIn] 
  /// * [wardIdPeriodNotIn] 
  /// * [delegatorIdPeriodGreaterThan] 
  /// * [delegatorIdPeriodLessThan] 
  /// * [delegatorIdPeriodGreaterThanOrEqual] 
  /// * [delegatorIdPeriodLessThanOrEqual] 
  /// * [delegatorIdPeriodEquals] 
  /// * [delegatorIdPeriodNotEquals] 
  /// * [delegatorIdPeriodSpecified] 
  /// * [delegatorIdPeriodIn] 
  /// * [delegatorIdPeriodNotIn] 
  /// * [delegateeIdPeriodGreaterThan] 
  /// * [delegateeIdPeriodLessThan] 
  /// * [delegateeIdPeriodGreaterThanOrEqual] 
  /// * [delegateeIdPeriodLessThanOrEqual] 
  /// * [delegateeIdPeriodEquals] 
  /// * [delegateeIdPeriodNotEquals] 
  /// * [delegateeIdPeriodSpecified] 
  /// * [delegateeIdPeriodIn] 
  /// * [delegateeIdPeriodNotIn] 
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
  Future<Response<int>> countProxyDelegations({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? scopePeriodEquals,
    String? scopePeriodNotEquals,
    bool? scopePeriodSpecified,
    BuiltList<String>? scopePeriodIn,
    BuiltList<String>? scopePeriodNotIn,
    String? categoryPeriodEquals,
    String? categoryPeriodNotEquals,
    bool? categoryPeriodSpecified,
    BuiltList<String>? categoryPeriodIn,
    BuiltList<String>? categoryPeriodNotIn,
    DateTime? delegatedDatePeriodGreaterThan,
    DateTime? delegatedDatePeriodLessThan,
    DateTime? delegatedDatePeriodGreaterThanOrEqual,
    DateTime? delegatedDatePeriodLessThanOrEqual,
    DateTime? delegatedDatePeriodEquals,
    DateTime? delegatedDatePeriodNotEquals,
    bool? delegatedDatePeriodSpecified,
    BuiltList<DateTime>? delegatedDatePeriodIn,
    BuiltList<DateTime>? delegatedDatePeriodNotIn,
    DateTime? expiryDatePeriodGreaterThan,
    DateTime? expiryDatePeriodLessThan,
    DateTime? expiryDatePeriodGreaterThanOrEqual,
    DateTime? expiryDatePeriodLessThanOrEqual,
    DateTime? expiryDatePeriodEquals,
    DateTime? expiryDatePeriodNotEquals,
    bool? expiryDatePeriodSpecified,
    BuiltList<DateTime>? expiryDatePeriodIn,
    BuiltList<DateTime>? expiryDatePeriodNotIn,
    bool? activePeriodEquals,
    bool? activePeriodNotEquals,
    bool? activePeriodSpecified,
    BuiltList<bool>? activePeriodIn,
    BuiltList<bool>? activePeriodNotIn,
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    BuiltList<int>? wardIdPeriodIn,
    BuiltList<int>? wardIdPeriodNotIn,
    int? delegatorIdPeriodGreaterThan,
    int? delegatorIdPeriodLessThan,
    int? delegatorIdPeriodGreaterThanOrEqual,
    int? delegatorIdPeriodLessThanOrEqual,
    int? delegatorIdPeriodEquals,
    int? delegatorIdPeriodNotEquals,
    bool? delegatorIdPeriodSpecified,
    BuiltList<int>? delegatorIdPeriodIn,
    BuiltList<int>? delegatorIdPeriodNotIn,
    int? delegateeIdPeriodGreaterThan,
    int? delegateeIdPeriodLessThan,
    int? delegateeIdPeriodGreaterThanOrEqual,
    int? delegateeIdPeriodLessThanOrEqual,
    int? delegateeIdPeriodEquals,
    int? delegateeIdPeriodNotEquals,
    bool? delegateeIdPeriodSpecified,
    BuiltList<int>? delegateeIdPeriodIn,
    BuiltList<int>? delegateeIdPeriodNotIn,
    bool? distinct,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/proxy-delegations/count';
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
      if (scopePeriodEquals != null) r'scope.equals': encodeQueryParameter(_serializers, scopePeriodEquals, const FullType(String)),
      if (scopePeriodNotEquals != null) r'scope.notEquals': encodeQueryParameter(_serializers, scopePeriodNotEquals, const FullType(String)),
      if (scopePeriodSpecified != null) r'scope.specified': encodeQueryParameter(_serializers, scopePeriodSpecified, const FullType(bool)),
      if (scopePeriodIn != null) r'scope.in': encodeCollectionQueryParameter<String>(_serializers, scopePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (scopePeriodNotIn != null) r'scope.notIn': encodeCollectionQueryParameter<String>(_serializers, scopePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (categoryPeriodEquals != null) r'category.equals': encodeQueryParameter(_serializers, categoryPeriodEquals, const FullType(String)),
      if (categoryPeriodNotEquals != null) r'category.notEquals': encodeQueryParameter(_serializers, categoryPeriodNotEquals, const FullType(String)),
      if (categoryPeriodSpecified != null) r'category.specified': encodeQueryParameter(_serializers, categoryPeriodSpecified, const FullType(bool)),
      if (categoryPeriodIn != null) r'category.in': encodeCollectionQueryParameter<String>(_serializers, categoryPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (categoryPeriodNotIn != null) r'category.notIn': encodeCollectionQueryParameter<String>(_serializers, categoryPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (delegatedDatePeriodGreaterThan != null) r'delegatedDate.greaterThan': encodeQueryParameter(_serializers, delegatedDatePeriodGreaterThan, const FullType(DateTime)),
      if (delegatedDatePeriodLessThan != null) r'delegatedDate.lessThan': encodeQueryParameter(_serializers, delegatedDatePeriodLessThan, const FullType(DateTime)),
      if (delegatedDatePeriodGreaterThanOrEqual != null) r'delegatedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, delegatedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (delegatedDatePeriodLessThanOrEqual != null) r'delegatedDate.lessThanOrEqual': encodeQueryParameter(_serializers, delegatedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (delegatedDatePeriodEquals != null) r'delegatedDate.equals': encodeQueryParameter(_serializers, delegatedDatePeriodEquals, const FullType(DateTime)),
      if (delegatedDatePeriodNotEquals != null) r'delegatedDate.notEquals': encodeQueryParameter(_serializers, delegatedDatePeriodNotEquals, const FullType(DateTime)),
      if (delegatedDatePeriodSpecified != null) r'delegatedDate.specified': encodeQueryParameter(_serializers, delegatedDatePeriodSpecified, const FullType(bool)),
      if (delegatedDatePeriodIn != null) r'delegatedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, delegatedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (delegatedDatePeriodNotIn != null) r'delegatedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, delegatedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (expiryDatePeriodGreaterThan != null) r'expiryDate.greaterThan': encodeQueryParameter(_serializers, expiryDatePeriodGreaterThan, const FullType(DateTime)),
      if (expiryDatePeriodLessThan != null) r'expiryDate.lessThan': encodeQueryParameter(_serializers, expiryDatePeriodLessThan, const FullType(DateTime)),
      if (expiryDatePeriodGreaterThanOrEqual != null) r'expiryDate.greaterThanOrEqual': encodeQueryParameter(_serializers, expiryDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (expiryDatePeriodLessThanOrEqual != null) r'expiryDate.lessThanOrEqual': encodeQueryParameter(_serializers, expiryDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (expiryDatePeriodEquals != null) r'expiryDate.equals': encodeQueryParameter(_serializers, expiryDatePeriodEquals, const FullType(DateTime)),
      if (expiryDatePeriodNotEquals != null) r'expiryDate.notEquals': encodeQueryParameter(_serializers, expiryDatePeriodNotEquals, const FullType(DateTime)),
      if (expiryDatePeriodSpecified != null) r'expiryDate.specified': encodeQueryParameter(_serializers, expiryDatePeriodSpecified, const FullType(bool)),
      if (expiryDatePeriodIn != null) r'expiryDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, expiryDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (expiryDatePeriodNotIn != null) r'expiryDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, expiryDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (activePeriodEquals != null) r'active.equals': encodeQueryParameter(_serializers, activePeriodEquals, const FullType(bool)),
      if (activePeriodNotEquals != null) r'active.notEquals': encodeQueryParameter(_serializers, activePeriodNotEquals, const FullType(bool)),
      if (activePeriodSpecified != null) r'active.specified': encodeQueryParameter(_serializers, activePeriodSpecified, const FullType(bool)),
      if (activePeriodIn != null) r'active.in': encodeCollectionQueryParameter<bool>(_serializers, activePeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (activePeriodNotIn != null) r'active.notIn': encodeCollectionQueryParameter<bool>(_serializers, activePeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': encodeQueryParameter(_serializers, wardIdPeriodGreaterThan, const FullType(int)),
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': encodeQueryParameter(_serializers, wardIdPeriodLessThan, const FullType(int)),
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardIdPeriodEquals != null) r'wardId.equals': encodeQueryParameter(_serializers, wardIdPeriodEquals, const FullType(int)),
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': encodeQueryParameter(_serializers, wardIdPeriodNotEquals, const FullType(int)),
      if (wardIdPeriodSpecified != null) r'wardId.specified': encodeQueryParameter(_serializers, wardIdPeriodSpecified, const FullType(bool)),
      if (wardIdPeriodIn != null) r'wardId.in': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardIdPeriodNotIn != null) r'wardId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (delegatorIdPeriodGreaterThan != null) r'delegatorId.greaterThan': encodeQueryParameter(_serializers, delegatorIdPeriodGreaterThan, const FullType(int)),
      if (delegatorIdPeriodLessThan != null) r'delegatorId.lessThan': encodeQueryParameter(_serializers, delegatorIdPeriodLessThan, const FullType(int)),
      if (delegatorIdPeriodGreaterThanOrEqual != null) r'delegatorId.greaterThanOrEqual': encodeQueryParameter(_serializers, delegatorIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (delegatorIdPeriodLessThanOrEqual != null) r'delegatorId.lessThanOrEqual': encodeQueryParameter(_serializers, delegatorIdPeriodLessThanOrEqual, const FullType(int)),
      if (delegatorIdPeriodEquals != null) r'delegatorId.equals': encodeQueryParameter(_serializers, delegatorIdPeriodEquals, const FullType(int)),
      if (delegatorIdPeriodNotEquals != null) r'delegatorId.notEquals': encodeQueryParameter(_serializers, delegatorIdPeriodNotEquals, const FullType(int)),
      if (delegatorIdPeriodSpecified != null) r'delegatorId.specified': encodeQueryParameter(_serializers, delegatorIdPeriodSpecified, const FullType(bool)),
      if (delegatorIdPeriodIn != null) r'delegatorId.in': encodeCollectionQueryParameter<int>(_serializers, delegatorIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (delegatorIdPeriodNotIn != null) r'delegatorId.notIn': encodeCollectionQueryParameter<int>(_serializers, delegatorIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (delegateeIdPeriodGreaterThan != null) r'delegateeId.greaterThan': encodeQueryParameter(_serializers, delegateeIdPeriodGreaterThan, const FullType(int)),
      if (delegateeIdPeriodLessThan != null) r'delegateeId.lessThan': encodeQueryParameter(_serializers, delegateeIdPeriodLessThan, const FullType(int)),
      if (delegateeIdPeriodGreaterThanOrEqual != null) r'delegateeId.greaterThanOrEqual': encodeQueryParameter(_serializers, delegateeIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (delegateeIdPeriodLessThanOrEqual != null) r'delegateeId.lessThanOrEqual': encodeQueryParameter(_serializers, delegateeIdPeriodLessThanOrEqual, const FullType(int)),
      if (delegateeIdPeriodEquals != null) r'delegateeId.equals': encodeQueryParameter(_serializers, delegateeIdPeriodEquals, const FullType(int)),
      if (delegateeIdPeriodNotEquals != null) r'delegateeId.notEquals': encodeQueryParameter(_serializers, delegateeIdPeriodNotEquals, const FullType(int)),
      if (delegateeIdPeriodSpecified != null) r'delegateeId.specified': encodeQueryParameter(_serializers, delegateeIdPeriodSpecified, const FullType(bool)),
      if (delegateeIdPeriodIn != null) r'delegateeId.in': encodeCollectionQueryParameter<int>(_serializers, delegateeIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (delegateeIdPeriodNotIn != null) r'delegateeId.notIn': encodeCollectionQueryParameter<int>(_serializers, delegateeIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

  /// createProxyDelegation
  /// 
  ///
  /// Parameters:
  /// * [proxyDelegationDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [ProxyDelegationDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ProxyDelegationDTO>> createProxyDelegation({ 
    required ProxyDelegationDTO proxyDelegationDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/proxy-delegations';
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
      const _type = FullType(ProxyDelegationDTO);
      _bodyData = _serializers.serialize(proxyDelegationDTO, specifiedType: _type);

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

    ProxyDelegationDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ProxyDelegationDTO),
      ) as ProxyDelegationDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ProxyDelegationDTO>(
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

  /// deleteProxyDelegation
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
  Future<Response<void>> deleteProxyDelegation({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/proxy-delegations/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

  /// getAllProxyDelegations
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
  /// * [scopePeriodEquals] 
  /// * [scopePeriodNotEquals] 
  /// * [scopePeriodSpecified] 
  /// * [scopePeriodIn] 
  /// * [scopePeriodNotIn] 
  /// * [categoryPeriodEquals] 
  /// * [categoryPeriodNotEquals] 
  /// * [categoryPeriodSpecified] 
  /// * [categoryPeriodIn] 
  /// * [categoryPeriodNotIn] 
  /// * [delegatedDatePeriodGreaterThan] 
  /// * [delegatedDatePeriodLessThan] 
  /// * [delegatedDatePeriodGreaterThanOrEqual] 
  /// * [delegatedDatePeriodLessThanOrEqual] 
  /// * [delegatedDatePeriodEquals] 
  /// * [delegatedDatePeriodNotEquals] 
  /// * [delegatedDatePeriodSpecified] 
  /// * [delegatedDatePeriodIn] 
  /// * [delegatedDatePeriodNotIn] 
  /// * [expiryDatePeriodGreaterThan] 
  /// * [expiryDatePeriodLessThan] 
  /// * [expiryDatePeriodGreaterThanOrEqual] 
  /// * [expiryDatePeriodLessThanOrEqual] 
  /// * [expiryDatePeriodEquals] 
  /// * [expiryDatePeriodNotEquals] 
  /// * [expiryDatePeriodSpecified] 
  /// * [expiryDatePeriodIn] 
  /// * [expiryDatePeriodNotIn] 
  /// * [activePeriodEquals] 
  /// * [activePeriodNotEquals] 
  /// * [activePeriodSpecified] 
  /// * [activePeriodIn] 
  /// * [activePeriodNotIn] 
  /// * [wardIdPeriodGreaterThan] 
  /// * [wardIdPeriodLessThan] 
  /// * [wardIdPeriodGreaterThanOrEqual] 
  /// * [wardIdPeriodLessThanOrEqual] 
  /// * [wardIdPeriodEquals] 
  /// * [wardIdPeriodNotEquals] 
  /// * [wardIdPeriodSpecified] 
  /// * [wardIdPeriodIn] 
  /// * [wardIdPeriodNotIn] 
  /// * [delegatorIdPeriodGreaterThan] 
  /// * [delegatorIdPeriodLessThan] 
  /// * [delegatorIdPeriodGreaterThanOrEqual] 
  /// * [delegatorIdPeriodLessThanOrEqual] 
  /// * [delegatorIdPeriodEquals] 
  /// * [delegatorIdPeriodNotEquals] 
  /// * [delegatorIdPeriodSpecified] 
  /// * [delegatorIdPeriodIn] 
  /// * [delegatorIdPeriodNotIn] 
  /// * [delegateeIdPeriodGreaterThan] 
  /// * [delegateeIdPeriodLessThan] 
  /// * [delegateeIdPeriodGreaterThanOrEqual] 
  /// * [delegateeIdPeriodLessThanOrEqual] 
  /// * [delegateeIdPeriodEquals] 
  /// * [delegateeIdPeriodNotEquals] 
  /// * [delegateeIdPeriodSpecified] 
  /// * [delegateeIdPeriodIn] 
  /// * [delegateeIdPeriodNotIn] 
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<ProxyDelegationDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<ProxyDelegationDTO>>> getAllProxyDelegations({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? scopePeriodEquals,
    String? scopePeriodNotEquals,
    bool? scopePeriodSpecified,
    BuiltList<String>? scopePeriodIn,
    BuiltList<String>? scopePeriodNotIn,
    String? categoryPeriodEquals,
    String? categoryPeriodNotEquals,
    bool? categoryPeriodSpecified,
    BuiltList<String>? categoryPeriodIn,
    BuiltList<String>? categoryPeriodNotIn,
    DateTime? delegatedDatePeriodGreaterThan,
    DateTime? delegatedDatePeriodLessThan,
    DateTime? delegatedDatePeriodGreaterThanOrEqual,
    DateTime? delegatedDatePeriodLessThanOrEqual,
    DateTime? delegatedDatePeriodEquals,
    DateTime? delegatedDatePeriodNotEquals,
    bool? delegatedDatePeriodSpecified,
    BuiltList<DateTime>? delegatedDatePeriodIn,
    BuiltList<DateTime>? delegatedDatePeriodNotIn,
    DateTime? expiryDatePeriodGreaterThan,
    DateTime? expiryDatePeriodLessThan,
    DateTime? expiryDatePeriodGreaterThanOrEqual,
    DateTime? expiryDatePeriodLessThanOrEqual,
    DateTime? expiryDatePeriodEquals,
    DateTime? expiryDatePeriodNotEquals,
    bool? expiryDatePeriodSpecified,
    BuiltList<DateTime>? expiryDatePeriodIn,
    BuiltList<DateTime>? expiryDatePeriodNotIn,
    bool? activePeriodEquals,
    bool? activePeriodNotEquals,
    bool? activePeriodSpecified,
    BuiltList<bool>? activePeriodIn,
    BuiltList<bool>? activePeriodNotIn,
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    BuiltList<int>? wardIdPeriodIn,
    BuiltList<int>? wardIdPeriodNotIn,
    int? delegatorIdPeriodGreaterThan,
    int? delegatorIdPeriodLessThan,
    int? delegatorIdPeriodGreaterThanOrEqual,
    int? delegatorIdPeriodLessThanOrEqual,
    int? delegatorIdPeriodEquals,
    int? delegatorIdPeriodNotEquals,
    bool? delegatorIdPeriodSpecified,
    BuiltList<int>? delegatorIdPeriodIn,
    BuiltList<int>? delegatorIdPeriodNotIn,
    int? delegateeIdPeriodGreaterThan,
    int? delegateeIdPeriodLessThan,
    int? delegateeIdPeriodGreaterThanOrEqual,
    int? delegateeIdPeriodLessThanOrEqual,
    int? delegateeIdPeriodEquals,
    int? delegateeIdPeriodNotEquals,
    bool? delegateeIdPeriodSpecified,
    BuiltList<int>? delegateeIdPeriodIn,
    BuiltList<int>? delegateeIdPeriodNotIn,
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
    final _path = r'/api/proxy-delegations';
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
      if (scopePeriodEquals != null) r'scope.equals': encodeQueryParameter(_serializers, scopePeriodEquals, const FullType(String)),
      if (scopePeriodNotEquals != null) r'scope.notEquals': encodeQueryParameter(_serializers, scopePeriodNotEquals, const FullType(String)),
      if (scopePeriodSpecified != null) r'scope.specified': encodeQueryParameter(_serializers, scopePeriodSpecified, const FullType(bool)),
      if (scopePeriodIn != null) r'scope.in': encodeCollectionQueryParameter<String>(_serializers, scopePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (scopePeriodNotIn != null) r'scope.notIn': encodeCollectionQueryParameter<String>(_serializers, scopePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (categoryPeriodEquals != null) r'category.equals': encodeQueryParameter(_serializers, categoryPeriodEquals, const FullType(String)),
      if (categoryPeriodNotEquals != null) r'category.notEquals': encodeQueryParameter(_serializers, categoryPeriodNotEquals, const FullType(String)),
      if (categoryPeriodSpecified != null) r'category.specified': encodeQueryParameter(_serializers, categoryPeriodSpecified, const FullType(bool)),
      if (categoryPeriodIn != null) r'category.in': encodeCollectionQueryParameter<String>(_serializers, categoryPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (categoryPeriodNotIn != null) r'category.notIn': encodeCollectionQueryParameter<String>(_serializers, categoryPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (delegatedDatePeriodGreaterThan != null) r'delegatedDate.greaterThan': encodeQueryParameter(_serializers, delegatedDatePeriodGreaterThan, const FullType(DateTime)),
      if (delegatedDatePeriodLessThan != null) r'delegatedDate.lessThan': encodeQueryParameter(_serializers, delegatedDatePeriodLessThan, const FullType(DateTime)),
      if (delegatedDatePeriodGreaterThanOrEqual != null) r'delegatedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, delegatedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (delegatedDatePeriodLessThanOrEqual != null) r'delegatedDate.lessThanOrEqual': encodeQueryParameter(_serializers, delegatedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (delegatedDatePeriodEquals != null) r'delegatedDate.equals': encodeQueryParameter(_serializers, delegatedDatePeriodEquals, const FullType(DateTime)),
      if (delegatedDatePeriodNotEquals != null) r'delegatedDate.notEquals': encodeQueryParameter(_serializers, delegatedDatePeriodNotEquals, const FullType(DateTime)),
      if (delegatedDatePeriodSpecified != null) r'delegatedDate.specified': encodeQueryParameter(_serializers, delegatedDatePeriodSpecified, const FullType(bool)),
      if (delegatedDatePeriodIn != null) r'delegatedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, delegatedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (delegatedDatePeriodNotIn != null) r'delegatedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, delegatedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (expiryDatePeriodGreaterThan != null) r'expiryDate.greaterThan': encodeQueryParameter(_serializers, expiryDatePeriodGreaterThan, const FullType(DateTime)),
      if (expiryDatePeriodLessThan != null) r'expiryDate.lessThan': encodeQueryParameter(_serializers, expiryDatePeriodLessThan, const FullType(DateTime)),
      if (expiryDatePeriodGreaterThanOrEqual != null) r'expiryDate.greaterThanOrEqual': encodeQueryParameter(_serializers, expiryDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (expiryDatePeriodLessThanOrEqual != null) r'expiryDate.lessThanOrEqual': encodeQueryParameter(_serializers, expiryDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (expiryDatePeriodEquals != null) r'expiryDate.equals': encodeQueryParameter(_serializers, expiryDatePeriodEquals, const FullType(DateTime)),
      if (expiryDatePeriodNotEquals != null) r'expiryDate.notEquals': encodeQueryParameter(_serializers, expiryDatePeriodNotEquals, const FullType(DateTime)),
      if (expiryDatePeriodSpecified != null) r'expiryDate.specified': encodeQueryParameter(_serializers, expiryDatePeriodSpecified, const FullType(bool)),
      if (expiryDatePeriodIn != null) r'expiryDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, expiryDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (expiryDatePeriodNotIn != null) r'expiryDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, expiryDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (activePeriodEquals != null) r'active.equals': encodeQueryParameter(_serializers, activePeriodEquals, const FullType(bool)),
      if (activePeriodNotEquals != null) r'active.notEquals': encodeQueryParameter(_serializers, activePeriodNotEquals, const FullType(bool)),
      if (activePeriodSpecified != null) r'active.specified': encodeQueryParameter(_serializers, activePeriodSpecified, const FullType(bool)),
      if (activePeriodIn != null) r'active.in': encodeCollectionQueryParameter<bool>(_serializers, activePeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (activePeriodNotIn != null) r'active.notIn': encodeCollectionQueryParameter<bool>(_serializers, activePeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': encodeQueryParameter(_serializers, wardIdPeriodGreaterThan, const FullType(int)),
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': encodeQueryParameter(_serializers, wardIdPeriodLessThan, const FullType(int)),
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardIdPeriodEquals != null) r'wardId.equals': encodeQueryParameter(_serializers, wardIdPeriodEquals, const FullType(int)),
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': encodeQueryParameter(_serializers, wardIdPeriodNotEquals, const FullType(int)),
      if (wardIdPeriodSpecified != null) r'wardId.specified': encodeQueryParameter(_serializers, wardIdPeriodSpecified, const FullType(bool)),
      if (wardIdPeriodIn != null) r'wardId.in': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardIdPeriodNotIn != null) r'wardId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (delegatorIdPeriodGreaterThan != null) r'delegatorId.greaterThan': encodeQueryParameter(_serializers, delegatorIdPeriodGreaterThan, const FullType(int)),
      if (delegatorIdPeriodLessThan != null) r'delegatorId.lessThan': encodeQueryParameter(_serializers, delegatorIdPeriodLessThan, const FullType(int)),
      if (delegatorIdPeriodGreaterThanOrEqual != null) r'delegatorId.greaterThanOrEqual': encodeQueryParameter(_serializers, delegatorIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (delegatorIdPeriodLessThanOrEqual != null) r'delegatorId.lessThanOrEqual': encodeQueryParameter(_serializers, delegatorIdPeriodLessThanOrEqual, const FullType(int)),
      if (delegatorIdPeriodEquals != null) r'delegatorId.equals': encodeQueryParameter(_serializers, delegatorIdPeriodEquals, const FullType(int)),
      if (delegatorIdPeriodNotEquals != null) r'delegatorId.notEquals': encodeQueryParameter(_serializers, delegatorIdPeriodNotEquals, const FullType(int)),
      if (delegatorIdPeriodSpecified != null) r'delegatorId.specified': encodeQueryParameter(_serializers, delegatorIdPeriodSpecified, const FullType(bool)),
      if (delegatorIdPeriodIn != null) r'delegatorId.in': encodeCollectionQueryParameter<int>(_serializers, delegatorIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (delegatorIdPeriodNotIn != null) r'delegatorId.notIn': encodeCollectionQueryParameter<int>(_serializers, delegatorIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (delegateeIdPeriodGreaterThan != null) r'delegateeId.greaterThan': encodeQueryParameter(_serializers, delegateeIdPeriodGreaterThan, const FullType(int)),
      if (delegateeIdPeriodLessThan != null) r'delegateeId.lessThan': encodeQueryParameter(_serializers, delegateeIdPeriodLessThan, const FullType(int)),
      if (delegateeIdPeriodGreaterThanOrEqual != null) r'delegateeId.greaterThanOrEqual': encodeQueryParameter(_serializers, delegateeIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (delegateeIdPeriodLessThanOrEqual != null) r'delegateeId.lessThanOrEqual': encodeQueryParameter(_serializers, delegateeIdPeriodLessThanOrEqual, const FullType(int)),
      if (delegateeIdPeriodEquals != null) r'delegateeId.equals': encodeQueryParameter(_serializers, delegateeIdPeriodEquals, const FullType(int)),
      if (delegateeIdPeriodNotEquals != null) r'delegateeId.notEquals': encodeQueryParameter(_serializers, delegateeIdPeriodNotEquals, const FullType(int)),
      if (delegateeIdPeriodSpecified != null) r'delegateeId.specified': encodeQueryParameter(_serializers, delegateeIdPeriodSpecified, const FullType(bool)),
      if (delegateeIdPeriodIn != null) r'delegateeId.in': encodeCollectionQueryParameter<int>(_serializers, delegateeIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (delegateeIdPeriodNotIn != null) r'delegateeId.notIn': encodeCollectionQueryParameter<int>(_serializers, delegateeIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

    BuiltList<ProxyDelegationDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(ProxyDelegationDTO)]),
      ) as BuiltList<ProxyDelegationDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<ProxyDelegationDTO>>(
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

  /// getProxyDelegation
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
  /// Returns a [Future] containing a [Response] with a [ProxyDelegationDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ProxyDelegationDTO>> getProxyDelegation({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/proxy-delegations/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

    ProxyDelegationDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ProxyDelegationDTO),
      ) as ProxyDelegationDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ProxyDelegationDTO>(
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

  /// partialUpdateProxyDelegation
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [proxyDelegationDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [ProxyDelegationDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ProxyDelegationDTO>> partialUpdateProxyDelegation({ 
    required int id,
    required ProxyDelegationDTO proxyDelegationDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/proxy-delegations/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(ProxyDelegationDTO);
      _bodyData = _serializers.serialize(proxyDelegationDTO, specifiedType: _type);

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

    ProxyDelegationDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ProxyDelegationDTO),
      ) as ProxyDelegationDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ProxyDelegationDTO>(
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

  /// updateProxyDelegation
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [proxyDelegationDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [ProxyDelegationDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ProxyDelegationDTO>> updateProxyDelegation({ 
    required int id,
    required ProxyDelegationDTO proxyDelegationDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/proxy-delegations/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(ProxyDelegationDTO);
      _bodyData = _serializers.serialize(proxyDelegationDTO, specifiedType: _type);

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

    ProxyDelegationDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ProxyDelegationDTO),
      ) as ProxyDelegationDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ProxyDelegationDTO>(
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
