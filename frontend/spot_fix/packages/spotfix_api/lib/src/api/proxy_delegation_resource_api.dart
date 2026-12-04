//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/proxy_delegation_dto.dart';

class ProxyDelegationResourceApi {

  final Dio _dio;

  const ProxyDelegationResourceApi(this._dio);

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
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? scopePeriodEquals,
    String? scopePeriodNotEquals,
    bool? scopePeriodSpecified,
    List<String>? scopePeriodIn,
    List<String>? scopePeriodNotIn,
    String? categoryPeriodEquals,
    String? categoryPeriodNotEquals,
    bool? categoryPeriodSpecified,
    List<String>? categoryPeriodIn,
    List<String>? categoryPeriodNotIn,
    DateTime? delegatedDatePeriodGreaterThan,
    DateTime? delegatedDatePeriodLessThan,
    DateTime? delegatedDatePeriodGreaterThanOrEqual,
    DateTime? delegatedDatePeriodLessThanOrEqual,
    DateTime? delegatedDatePeriodEquals,
    DateTime? delegatedDatePeriodNotEquals,
    bool? delegatedDatePeriodSpecified,
    List<DateTime>? delegatedDatePeriodIn,
    List<DateTime>? delegatedDatePeriodNotIn,
    DateTime? expiryDatePeriodGreaterThan,
    DateTime? expiryDatePeriodLessThan,
    DateTime? expiryDatePeriodGreaterThanOrEqual,
    DateTime? expiryDatePeriodLessThanOrEqual,
    DateTime? expiryDatePeriodEquals,
    DateTime? expiryDatePeriodNotEquals,
    bool? expiryDatePeriodSpecified,
    List<DateTime>? expiryDatePeriodIn,
    List<DateTime>? expiryDatePeriodNotIn,
    bool? activePeriodEquals,
    bool? activePeriodNotEquals,
    bool? activePeriodSpecified,
    List<bool>? activePeriodIn,
    List<bool>? activePeriodNotIn,
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    List<int>? wardIdPeriodIn,
    List<int>? wardIdPeriodNotIn,
    int? delegatorIdPeriodGreaterThan,
    int? delegatorIdPeriodLessThan,
    int? delegatorIdPeriodGreaterThanOrEqual,
    int? delegatorIdPeriodLessThanOrEqual,
    int? delegatorIdPeriodEquals,
    int? delegatorIdPeriodNotEquals,
    bool? delegatorIdPeriodSpecified,
    List<int>? delegatorIdPeriodIn,
    List<int>? delegatorIdPeriodNotIn,
    int? delegateeIdPeriodGreaterThan,
    int? delegateeIdPeriodLessThan,
    int? delegateeIdPeriodGreaterThanOrEqual,
    int? delegateeIdPeriodLessThanOrEqual,
    int? delegateeIdPeriodEquals,
    int? delegateeIdPeriodNotEquals,
    bool? delegateeIdPeriodSpecified,
    List<int>? delegateeIdPeriodIn,
    List<int>? delegateeIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (scopePeriodEquals != null) r'scope.equals': scopePeriodEquals,
      if (scopePeriodNotEquals != null) r'scope.notEquals': scopePeriodNotEquals,
      if (scopePeriodSpecified != null) r'scope.specified': scopePeriodSpecified,
      if (scopePeriodIn != null) r'scope.in': scopePeriodIn,
      if (scopePeriodNotIn != null) r'scope.notIn': scopePeriodNotIn,
      if (categoryPeriodEquals != null) r'category.equals': categoryPeriodEquals,
      if (categoryPeriodNotEquals != null) r'category.notEquals': categoryPeriodNotEquals,
      if (categoryPeriodSpecified != null) r'category.specified': categoryPeriodSpecified,
      if (categoryPeriodIn != null) r'category.in': categoryPeriodIn,
      if (categoryPeriodNotIn != null) r'category.notIn': categoryPeriodNotIn,
      if (delegatedDatePeriodGreaterThan != null) r'delegatedDate.greaterThan': delegatedDatePeriodGreaterThan,
      if (delegatedDatePeriodLessThan != null) r'delegatedDate.lessThan': delegatedDatePeriodLessThan,
      if (delegatedDatePeriodGreaterThanOrEqual != null) r'delegatedDate.greaterThanOrEqual': delegatedDatePeriodGreaterThanOrEqual,
      if (delegatedDatePeriodLessThanOrEqual != null) r'delegatedDate.lessThanOrEqual': delegatedDatePeriodLessThanOrEqual,
      if (delegatedDatePeriodEquals != null) r'delegatedDate.equals': delegatedDatePeriodEquals,
      if (delegatedDatePeriodNotEquals != null) r'delegatedDate.notEquals': delegatedDatePeriodNotEquals,
      if (delegatedDatePeriodSpecified != null) r'delegatedDate.specified': delegatedDatePeriodSpecified,
      if (delegatedDatePeriodIn != null) r'delegatedDate.in': delegatedDatePeriodIn,
      if (delegatedDatePeriodNotIn != null) r'delegatedDate.notIn': delegatedDatePeriodNotIn,
      if (expiryDatePeriodGreaterThan != null) r'expiryDate.greaterThan': expiryDatePeriodGreaterThan,
      if (expiryDatePeriodLessThan != null) r'expiryDate.lessThan': expiryDatePeriodLessThan,
      if (expiryDatePeriodGreaterThanOrEqual != null) r'expiryDate.greaterThanOrEqual': expiryDatePeriodGreaterThanOrEqual,
      if (expiryDatePeriodLessThanOrEqual != null) r'expiryDate.lessThanOrEqual': expiryDatePeriodLessThanOrEqual,
      if (expiryDatePeriodEquals != null) r'expiryDate.equals': expiryDatePeriodEquals,
      if (expiryDatePeriodNotEquals != null) r'expiryDate.notEquals': expiryDatePeriodNotEquals,
      if (expiryDatePeriodSpecified != null) r'expiryDate.specified': expiryDatePeriodSpecified,
      if (expiryDatePeriodIn != null) r'expiryDate.in': expiryDatePeriodIn,
      if (expiryDatePeriodNotIn != null) r'expiryDate.notIn': expiryDatePeriodNotIn,
      if (activePeriodEquals != null) r'active.equals': activePeriodEquals,
      if (activePeriodNotEquals != null) r'active.notEquals': activePeriodNotEquals,
      if (activePeriodSpecified != null) r'active.specified': activePeriodSpecified,
      if (activePeriodIn != null) r'active.in': activePeriodIn,
      if (activePeriodNotIn != null) r'active.notIn': activePeriodNotIn,
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': wardIdPeriodGreaterThan,
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': wardIdPeriodLessThan,
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': wardIdPeriodGreaterThanOrEqual,
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': wardIdPeriodLessThanOrEqual,
      if (wardIdPeriodEquals != null) r'wardId.equals': wardIdPeriodEquals,
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': wardIdPeriodNotEquals,
      if (wardIdPeriodSpecified != null) r'wardId.specified': wardIdPeriodSpecified,
      if (wardIdPeriodIn != null) r'wardId.in': wardIdPeriodIn,
      if (wardIdPeriodNotIn != null) r'wardId.notIn': wardIdPeriodNotIn,
      if (delegatorIdPeriodGreaterThan != null) r'delegatorId.greaterThan': delegatorIdPeriodGreaterThan,
      if (delegatorIdPeriodLessThan != null) r'delegatorId.lessThan': delegatorIdPeriodLessThan,
      if (delegatorIdPeriodGreaterThanOrEqual != null) r'delegatorId.greaterThanOrEqual': delegatorIdPeriodGreaterThanOrEqual,
      if (delegatorIdPeriodLessThanOrEqual != null) r'delegatorId.lessThanOrEqual': delegatorIdPeriodLessThanOrEqual,
      if (delegatorIdPeriodEquals != null) r'delegatorId.equals': delegatorIdPeriodEquals,
      if (delegatorIdPeriodNotEquals != null) r'delegatorId.notEquals': delegatorIdPeriodNotEquals,
      if (delegatorIdPeriodSpecified != null) r'delegatorId.specified': delegatorIdPeriodSpecified,
      if (delegatorIdPeriodIn != null) r'delegatorId.in': delegatorIdPeriodIn,
      if (delegatorIdPeriodNotIn != null) r'delegatorId.notIn': delegatorIdPeriodNotIn,
      if (delegateeIdPeriodGreaterThan != null) r'delegateeId.greaterThan': delegateeIdPeriodGreaterThan,
      if (delegateeIdPeriodLessThan != null) r'delegateeId.lessThan': delegateeIdPeriodLessThan,
      if (delegateeIdPeriodGreaterThanOrEqual != null) r'delegateeId.greaterThanOrEqual': delegateeIdPeriodGreaterThanOrEqual,
      if (delegateeIdPeriodLessThanOrEqual != null) r'delegateeId.lessThanOrEqual': delegateeIdPeriodLessThanOrEqual,
      if (delegateeIdPeriodEquals != null) r'delegateeId.equals': delegateeIdPeriodEquals,
      if (delegateeIdPeriodNotEquals != null) r'delegateeId.notEquals': delegateeIdPeriodNotEquals,
      if (delegateeIdPeriodSpecified != null) r'delegateeId.specified': delegateeIdPeriodSpecified,
      if (delegateeIdPeriodIn != null) r'delegateeId.in': delegateeIdPeriodIn,
      if (delegateeIdPeriodNotIn != null) r'delegateeId.notIn': delegateeIdPeriodNotIn,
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
_bodyData=jsonEncode(proxyDelegationDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<ProxyDelegationDTO, ProxyDelegationDTO>(rawData, 'ProxyDelegationDTO', growable: true);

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
    final _path = r'/api/proxy-delegations/{id}'.replaceAll('{' r'id' '}', id.toString());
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
  /// Returns a [Future] containing a [Response] with a [List<ProxyDelegationDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<ProxyDelegationDTO>>> getAllProxyDelegations({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? scopePeriodEquals,
    String? scopePeriodNotEquals,
    bool? scopePeriodSpecified,
    List<String>? scopePeriodIn,
    List<String>? scopePeriodNotIn,
    String? categoryPeriodEquals,
    String? categoryPeriodNotEquals,
    bool? categoryPeriodSpecified,
    List<String>? categoryPeriodIn,
    List<String>? categoryPeriodNotIn,
    DateTime? delegatedDatePeriodGreaterThan,
    DateTime? delegatedDatePeriodLessThan,
    DateTime? delegatedDatePeriodGreaterThanOrEqual,
    DateTime? delegatedDatePeriodLessThanOrEqual,
    DateTime? delegatedDatePeriodEquals,
    DateTime? delegatedDatePeriodNotEquals,
    bool? delegatedDatePeriodSpecified,
    List<DateTime>? delegatedDatePeriodIn,
    List<DateTime>? delegatedDatePeriodNotIn,
    DateTime? expiryDatePeriodGreaterThan,
    DateTime? expiryDatePeriodLessThan,
    DateTime? expiryDatePeriodGreaterThanOrEqual,
    DateTime? expiryDatePeriodLessThanOrEqual,
    DateTime? expiryDatePeriodEquals,
    DateTime? expiryDatePeriodNotEquals,
    bool? expiryDatePeriodSpecified,
    List<DateTime>? expiryDatePeriodIn,
    List<DateTime>? expiryDatePeriodNotIn,
    bool? activePeriodEquals,
    bool? activePeriodNotEquals,
    bool? activePeriodSpecified,
    List<bool>? activePeriodIn,
    List<bool>? activePeriodNotIn,
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    List<int>? wardIdPeriodIn,
    List<int>? wardIdPeriodNotIn,
    int? delegatorIdPeriodGreaterThan,
    int? delegatorIdPeriodLessThan,
    int? delegatorIdPeriodGreaterThanOrEqual,
    int? delegatorIdPeriodLessThanOrEqual,
    int? delegatorIdPeriodEquals,
    int? delegatorIdPeriodNotEquals,
    bool? delegatorIdPeriodSpecified,
    List<int>? delegatorIdPeriodIn,
    List<int>? delegatorIdPeriodNotIn,
    int? delegateeIdPeriodGreaterThan,
    int? delegateeIdPeriodLessThan,
    int? delegateeIdPeriodGreaterThanOrEqual,
    int? delegateeIdPeriodLessThanOrEqual,
    int? delegateeIdPeriodEquals,
    int? delegateeIdPeriodNotEquals,
    bool? delegateeIdPeriodSpecified,
    List<int>? delegateeIdPeriodIn,
    List<int>? delegateeIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (scopePeriodEquals != null) r'scope.equals': scopePeriodEquals,
      if (scopePeriodNotEquals != null) r'scope.notEquals': scopePeriodNotEquals,
      if (scopePeriodSpecified != null) r'scope.specified': scopePeriodSpecified,
      if (scopePeriodIn != null) r'scope.in': scopePeriodIn,
      if (scopePeriodNotIn != null) r'scope.notIn': scopePeriodNotIn,
      if (categoryPeriodEquals != null) r'category.equals': categoryPeriodEquals,
      if (categoryPeriodNotEquals != null) r'category.notEquals': categoryPeriodNotEquals,
      if (categoryPeriodSpecified != null) r'category.specified': categoryPeriodSpecified,
      if (categoryPeriodIn != null) r'category.in': categoryPeriodIn,
      if (categoryPeriodNotIn != null) r'category.notIn': categoryPeriodNotIn,
      if (delegatedDatePeriodGreaterThan != null) r'delegatedDate.greaterThan': delegatedDatePeriodGreaterThan,
      if (delegatedDatePeriodLessThan != null) r'delegatedDate.lessThan': delegatedDatePeriodLessThan,
      if (delegatedDatePeriodGreaterThanOrEqual != null) r'delegatedDate.greaterThanOrEqual': delegatedDatePeriodGreaterThanOrEqual,
      if (delegatedDatePeriodLessThanOrEqual != null) r'delegatedDate.lessThanOrEqual': delegatedDatePeriodLessThanOrEqual,
      if (delegatedDatePeriodEquals != null) r'delegatedDate.equals': delegatedDatePeriodEquals,
      if (delegatedDatePeriodNotEquals != null) r'delegatedDate.notEquals': delegatedDatePeriodNotEquals,
      if (delegatedDatePeriodSpecified != null) r'delegatedDate.specified': delegatedDatePeriodSpecified,
      if (delegatedDatePeriodIn != null) r'delegatedDate.in': delegatedDatePeriodIn,
      if (delegatedDatePeriodNotIn != null) r'delegatedDate.notIn': delegatedDatePeriodNotIn,
      if (expiryDatePeriodGreaterThan != null) r'expiryDate.greaterThan': expiryDatePeriodGreaterThan,
      if (expiryDatePeriodLessThan != null) r'expiryDate.lessThan': expiryDatePeriodLessThan,
      if (expiryDatePeriodGreaterThanOrEqual != null) r'expiryDate.greaterThanOrEqual': expiryDatePeriodGreaterThanOrEqual,
      if (expiryDatePeriodLessThanOrEqual != null) r'expiryDate.lessThanOrEqual': expiryDatePeriodLessThanOrEqual,
      if (expiryDatePeriodEquals != null) r'expiryDate.equals': expiryDatePeriodEquals,
      if (expiryDatePeriodNotEquals != null) r'expiryDate.notEquals': expiryDatePeriodNotEquals,
      if (expiryDatePeriodSpecified != null) r'expiryDate.specified': expiryDatePeriodSpecified,
      if (expiryDatePeriodIn != null) r'expiryDate.in': expiryDatePeriodIn,
      if (expiryDatePeriodNotIn != null) r'expiryDate.notIn': expiryDatePeriodNotIn,
      if (activePeriodEquals != null) r'active.equals': activePeriodEquals,
      if (activePeriodNotEquals != null) r'active.notEquals': activePeriodNotEquals,
      if (activePeriodSpecified != null) r'active.specified': activePeriodSpecified,
      if (activePeriodIn != null) r'active.in': activePeriodIn,
      if (activePeriodNotIn != null) r'active.notIn': activePeriodNotIn,
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': wardIdPeriodGreaterThan,
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': wardIdPeriodLessThan,
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': wardIdPeriodGreaterThanOrEqual,
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': wardIdPeriodLessThanOrEqual,
      if (wardIdPeriodEquals != null) r'wardId.equals': wardIdPeriodEquals,
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': wardIdPeriodNotEquals,
      if (wardIdPeriodSpecified != null) r'wardId.specified': wardIdPeriodSpecified,
      if (wardIdPeriodIn != null) r'wardId.in': wardIdPeriodIn,
      if (wardIdPeriodNotIn != null) r'wardId.notIn': wardIdPeriodNotIn,
      if (delegatorIdPeriodGreaterThan != null) r'delegatorId.greaterThan': delegatorIdPeriodGreaterThan,
      if (delegatorIdPeriodLessThan != null) r'delegatorId.lessThan': delegatorIdPeriodLessThan,
      if (delegatorIdPeriodGreaterThanOrEqual != null) r'delegatorId.greaterThanOrEqual': delegatorIdPeriodGreaterThanOrEqual,
      if (delegatorIdPeriodLessThanOrEqual != null) r'delegatorId.lessThanOrEqual': delegatorIdPeriodLessThanOrEqual,
      if (delegatorIdPeriodEquals != null) r'delegatorId.equals': delegatorIdPeriodEquals,
      if (delegatorIdPeriodNotEquals != null) r'delegatorId.notEquals': delegatorIdPeriodNotEquals,
      if (delegatorIdPeriodSpecified != null) r'delegatorId.specified': delegatorIdPeriodSpecified,
      if (delegatorIdPeriodIn != null) r'delegatorId.in': delegatorIdPeriodIn,
      if (delegatorIdPeriodNotIn != null) r'delegatorId.notIn': delegatorIdPeriodNotIn,
      if (delegateeIdPeriodGreaterThan != null) r'delegateeId.greaterThan': delegateeIdPeriodGreaterThan,
      if (delegateeIdPeriodLessThan != null) r'delegateeId.lessThan': delegateeIdPeriodLessThan,
      if (delegateeIdPeriodGreaterThanOrEqual != null) r'delegateeId.greaterThanOrEqual': delegateeIdPeriodGreaterThanOrEqual,
      if (delegateeIdPeriodLessThanOrEqual != null) r'delegateeId.lessThanOrEqual': delegateeIdPeriodLessThanOrEqual,
      if (delegateeIdPeriodEquals != null) r'delegateeId.equals': delegateeIdPeriodEquals,
      if (delegateeIdPeriodNotEquals != null) r'delegateeId.notEquals': delegateeIdPeriodNotEquals,
      if (delegateeIdPeriodSpecified != null) r'delegateeId.specified': delegateeIdPeriodSpecified,
      if (delegateeIdPeriodIn != null) r'delegateeId.in': delegateeIdPeriodIn,
      if (delegateeIdPeriodNotIn != null) r'delegateeId.notIn': delegateeIdPeriodNotIn,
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

    List<ProxyDelegationDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<ProxyDelegationDTO>, ProxyDelegationDTO>(rawData, 'List<ProxyDelegationDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<ProxyDelegationDTO>>(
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
    final _path = r'/api/proxy-delegations/{id}'.replaceAll('{' r'id' '}', id.toString());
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<ProxyDelegationDTO, ProxyDelegationDTO>(rawData, 'ProxyDelegationDTO', growable: true);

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
    final _path = r'/api/proxy-delegations/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(proxyDelegationDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<ProxyDelegationDTO, ProxyDelegationDTO>(rawData, 'ProxyDelegationDTO', growable: true);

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
    final _path = r'/api/proxy-delegations/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(proxyDelegationDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<ProxyDelegationDTO, ProxyDelegationDTO>(rawData, 'ProxyDelegationDTO', growable: true);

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
