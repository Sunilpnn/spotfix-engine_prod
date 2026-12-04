//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/ward_dto.dart';

class WardResourceApi {

  final Dio _dio;

  const WardResourceApi(this._dio);

  /// countWards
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
  /// * [wardNumberPeriodGreaterThan] 
  /// * [wardNumberPeriodLessThan] 
  /// * [wardNumberPeriodGreaterThanOrEqual] 
  /// * [wardNumberPeriodLessThanOrEqual] 
  /// * [wardNumberPeriodEquals] 
  /// * [wardNumberPeriodNotEquals] 
  /// * [wardNumberPeriodSpecified] 
  /// * [wardNumberPeriodIn] 
  /// * [wardNumberPeriodNotIn] 
  /// * [namePeriodContains] 
  /// * [namePeriodDoesNotContain] 
  /// * [namePeriodEquals] 
  /// * [namePeriodNotEquals] 
  /// * [namePeriodSpecified] 
  /// * [namePeriodIn] 
  /// * [namePeriodNotIn] 
  /// * [delimitationYearPeriodGreaterThan] 
  /// * [delimitationYearPeriodLessThan] 
  /// * [delimitationYearPeriodGreaterThanOrEqual] 
  /// * [delimitationYearPeriodLessThanOrEqual] 
  /// * [delimitationYearPeriodEquals] 
  /// * [delimitationYearPeriodNotEquals] 
  /// * [delimitationYearPeriodSpecified] 
  /// * [delimitationYearPeriodIn] 
  /// * [delimitationYearPeriodNotIn] 
  /// * [totalVotersPeriodGreaterThan] 
  /// * [totalVotersPeriodLessThan] 
  /// * [totalVotersPeriodGreaterThanOrEqual] 
  /// * [totalVotersPeriodLessThanOrEqual] 
  /// * [totalVotersPeriodEquals] 
  /// * [totalVotersPeriodNotEquals] 
  /// * [totalVotersPeriodSpecified] 
  /// * [totalVotersPeriodIn] 
  /// * [totalVotersPeriodNotIn] 
  /// * [panchayatIdPeriodGreaterThan] 
  /// * [panchayatIdPeriodLessThan] 
  /// * [panchayatIdPeriodGreaterThanOrEqual] 
  /// * [panchayatIdPeriodLessThanOrEqual] 
  /// * [panchayatIdPeriodEquals] 
  /// * [panchayatIdPeriodNotEquals] 
  /// * [panchayatIdPeriodSpecified] 
  /// * [panchayatIdPeriodIn] 
  /// * [panchayatIdPeriodNotIn] 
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
  Future<Response<int>> countWards({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    int? wardNumberPeriodGreaterThan,
    int? wardNumberPeriodLessThan,
    int? wardNumberPeriodGreaterThanOrEqual,
    int? wardNumberPeriodLessThanOrEqual,
    int? wardNumberPeriodEquals,
    int? wardNumberPeriodNotEquals,
    bool? wardNumberPeriodSpecified,
    List<int>? wardNumberPeriodIn,
    List<int>? wardNumberPeriodNotIn,
    String? namePeriodContains,
    String? namePeriodDoesNotContain,
    String? namePeriodEquals,
    String? namePeriodNotEquals,
    bool? namePeriodSpecified,
    List<String>? namePeriodIn,
    List<String>? namePeriodNotIn,
    int? delimitationYearPeriodGreaterThan,
    int? delimitationYearPeriodLessThan,
    int? delimitationYearPeriodGreaterThanOrEqual,
    int? delimitationYearPeriodLessThanOrEqual,
    int? delimitationYearPeriodEquals,
    int? delimitationYearPeriodNotEquals,
    bool? delimitationYearPeriodSpecified,
    List<int>? delimitationYearPeriodIn,
    List<int>? delimitationYearPeriodNotIn,
    int? totalVotersPeriodGreaterThan,
    int? totalVotersPeriodLessThan,
    int? totalVotersPeriodGreaterThanOrEqual,
    int? totalVotersPeriodLessThanOrEqual,
    int? totalVotersPeriodEquals,
    int? totalVotersPeriodNotEquals,
    bool? totalVotersPeriodSpecified,
    List<int>? totalVotersPeriodIn,
    List<int>? totalVotersPeriodNotIn,
    int? panchayatIdPeriodGreaterThan,
    int? panchayatIdPeriodLessThan,
    int? panchayatIdPeriodGreaterThanOrEqual,
    int? panchayatIdPeriodLessThanOrEqual,
    int? panchayatIdPeriodEquals,
    int? panchayatIdPeriodNotEquals,
    bool? panchayatIdPeriodSpecified,
    List<int>? panchayatIdPeriodIn,
    List<int>? panchayatIdPeriodNotIn,
    bool? distinct,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/wards/count';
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
      if (wardNumberPeriodGreaterThan != null) r'wardNumber.greaterThan': wardNumberPeriodGreaterThan,
      if (wardNumberPeriodLessThan != null) r'wardNumber.lessThan': wardNumberPeriodLessThan,
      if (wardNumberPeriodGreaterThanOrEqual != null) r'wardNumber.greaterThanOrEqual': wardNumberPeriodGreaterThanOrEqual,
      if (wardNumberPeriodLessThanOrEqual != null) r'wardNumber.lessThanOrEqual': wardNumberPeriodLessThanOrEqual,
      if (wardNumberPeriodEquals != null) r'wardNumber.equals': wardNumberPeriodEquals,
      if (wardNumberPeriodNotEquals != null) r'wardNumber.notEquals': wardNumberPeriodNotEquals,
      if (wardNumberPeriodSpecified != null) r'wardNumber.specified': wardNumberPeriodSpecified,
      if (wardNumberPeriodIn != null) r'wardNumber.in': wardNumberPeriodIn,
      if (wardNumberPeriodNotIn != null) r'wardNumber.notIn': wardNumberPeriodNotIn,
      if (namePeriodContains != null) r'name.contains': namePeriodContains,
      if (namePeriodDoesNotContain != null) r'name.doesNotContain': namePeriodDoesNotContain,
      if (namePeriodEquals != null) r'name.equals': namePeriodEquals,
      if (namePeriodNotEquals != null) r'name.notEquals': namePeriodNotEquals,
      if (namePeriodSpecified != null) r'name.specified': namePeriodSpecified,
      if (namePeriodIn != null) r'name.in': namePeriodIn,
      if (namePeriodNotIn != null) r'name.notIn': namePeriodNotIn,
      if (delimitationYearPeriodGreaterThan != null) r'delimitationYear.greaterThan': delimitationYearPeriodGreaterThan,
      if (delimitationYearPeriodLessThan != null) r'delimitationYear.lessThan': delimitationYearPeriodLessThan,
      if (delimitationYearPeriodGreaterThanOrEqual != null) r'delimitationYear.greaterThanOrEqual': delimitationYearPeriodGreaterThanOrEqual,
      if (delimitationYearPeriodLessThanOrEqual != null) r'delimitationYear.lessThanOrEqual': delimitationYearPeriodLessThanOrEqual,
      if (delimitationYearPeriodEquals != null) r'delimitationYear.equals': delimitationYearPeriodEquals,
      if (delimitationYearPeriodNotEquals != null) r'delimitationYear.notEquals': delimitationYearPeriodNotEquals,
      if (delimitationYearPeriodSpecified != null) r'delimitationYear.specified': delimitationYearPeriodSpecified,
      if (delimitationYearPeriodIn != null) r'delimitationYear.in': delimitationYearPeriodIn,
      if (delimitationYearPeriodNotIn != null) r'delimitationYear.notIn': delimitationYearPeriodNotIn,
      if (totalVotersPeriodGreaterThan != null) r'totalVoters.greaterThan': totalVotersPeriodGreaterThan,
      if (totalVotersPeriodLessThan != null) r'totalVoters.lessThan': totalVotersPeriodLessThan,
      if (totalVotersPeriodGreaterThanOrEqual != null) r'totalVoters.greaterThanOrEqual': totalVotersPeriodGreaterThanOrEqual,
      if (totalVotersPeriodLessThanOrEqual != null) r'totalVoters.lessThanOrEqual': totalVotersPeriodLessThanOrEqual,
      if (totalVotersPeriodEquals != null) r'totalVoters.equals': totalVotersPeriodEquals,
      if (totalVotersPeriodNotEquals != null) r'totalVoters.notEquals': totalVotersPeriodNotEquals,
      if (totalVotersPeriodSpecified != null) r'totalVoters.specified': totalVotersPeriodSpecified,
      if (totalVotersPeriodIn != null) r'totalVoters.in': totalVotersPeriodIn,
      if (totalVotersPeriodNotIn != null) r'totalVoters.notIn': totalVotersPeriodNotIn,
      if (panchayatIdPeriodGreaterThan != null) r'panchayatId.greaterThan': panchayatIdPeriodGreaterThan,
      if (panchayatIdPeriodLessThan != null) r'panchayatId.lessThan': panchayatIdPeriodLessThan,
      if (panchayatIdPeriodGreaterThanOrEqual != null) r'panchayatId.greaterThanOrEqual': panchayatIdPeriodGreaterThanOrEqual,
      if (panchayatIdPeriodLessThanOrEqual != null) r'panchayatId.lessThanOrEqual': panchayatIdPeriodLessThanOrEqual,
      if (panchayatIdPeriodEquals != null) r'panchayatId.equals': panchayatIdPeriodEquals,
      if (panchayatIdPeriodNotEquals != null) r'panchayatId.notEquals': panchayatIdPeriodNotEquals,
      if (panchayatIdPeriodSpecified != null) r'panchayatId.specified': panchayatIdPeriodSpecified,
      if (panchayatIdPeriodIn != null) r'panchayatId.in': panchayatIdPeriodIn,
      if (panchayatIdPeriodNotIn != null) r'panchayatId.notIn': panchayatIdPeriodNotIn,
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

  /// createWard
  /// 
  ///
  /// Parameters:
  /// * [wardDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [WardDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WardDTO>> createWard({ 
    required WardDTO wardDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/wards';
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
_bodyData=jsonEncode(wardDTO);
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

    WardDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WardDTO, WardDTO>(rawData, 'WardDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WardDTO>(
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

  /// deleteWard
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
  Future<Response<void>> deleteWard({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/wards/{id}'.replaceAll('{' r'id' '}', id.toString());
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

  /// getAllWards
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
  /// * [wardNumberPeriodGreaterThan] 
  /// * [wardNumberPeriodLessThan] 
  /// * [wardNumberPeriodGreaterThanOrEqual] 
  /// * [wardNumberPeriodLessThanOrEqual] 
  /// * [wardNumberPeriodEquals] 
  /// * [wardNumberPeriodNotEquals] 
  /// * [wardNumberPeriodSpecified] 
  /// * [wardNumberPeriodIn] 
  /// * [wardNumberPeriodNotIn] 
  /// * [namePeriodContains] 
  /// * [namePeriodDoesNotContain] 
  /// * [namePeriodEquals] 
  /// * [namePeriodNotEquals] 
  /// * [namePeriodSpecified] 
  /// * [namePeriodIn] 
  /// * [namePeriodNotIn] 
  /// * [delimitationYearPeriodGreaterThan] 
  /// * [delimitationYearPeriodLessThan] 
  /// * [delimitationYearPeriodGreaterThanOrEqual] 
  /// * [delimitationYearPeriodLessThanOrEqual] 
  /// * [delimitationYearPeriodEquals] 
  /// * [delimitationYearPeriodNotEquals] 
  /// * [delimitationYearPeriodSpecified] 
  /// * [delimitationYearPeriodIn] 
  /// * [delimitationYearPeriodNotIn] 
  /// * [totalVotersPeriodGreaterThan] 
  /// * [totalVotersPeriodLessThan] 
  /// * [totalVotersPeriodGreaterThanOrEqual] 
  /// * [totalVotersPeriodLessThanOrEqual] 
  /// * [totalVotersPeriodEquals] 
  /// * [totalVotersPeriodNotEquals] 
  /// * [totalVotersPeriodSpecified] 
  /// * [totalVotersPeriodIn] 
  /// * [totalVotersPeriodNotIn] 
  /// * [panchayatIdPeriodGreaterThan] 
  /// * [panchayatIdPeriodLessThan] 
  /// * [panchayatIdPeriodGreaterThanOrEqual] 
  /// * [panchayatIdPeriodLessThanOrEqual] 
  /// * [panchayatIdPeriodEquals] 
  /// * [panchayatIdPeriodNotEquals] 
  /// * [panchayatIdPeriodSpecified] 
  /// * [panchayatIdPeriodIn] 
  /// * [panchayatIdPeriodNotIn] 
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
  /// Returns a [Future] containing a [Response] with a [List<WardDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<WardDTO>>> getAllWards({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    int? wardNumberPeriodGreaterThan,
    int? wardNumberPeriodLessThan,
    int? wardNumberPeriodGreaterThanOrEqual,
    int? wardNumberPeriodLessThanOrEqual,
    int? wardNumberPeriodEquals,
    int? wardNumberPeriodNotEquals,
    bool? wardNumberPeriodSpecified,
    List<int>? wardNumberPeriodIn,
    List<int>? wardNumberPeriodNotIn,
    String? namePeriodContains,
    String? namePeriodDoesNotContain,
    String? namePeriodEquals,
    String? namePeriodNotEquals,
    bool? namePeriodSpecified,
    List<String>? namePeriodIn,
    List<String>? namePeriodNotIn,
    int? delimitationYearPeriodGreaterThan,
    int? delimitationYearPeriodLessThan,
    int? delimitationYearPeriodGreaterThanOrEqual,
    int? delimitationYearPeriodLessThanOrEqual,
    int? delimitationYearPeriodEquals,
    int? delimitationYearPeriodNotEquals,
    bool? delimitationYearPeriodSpecified,
    List<int>? delimitationYearPeriodIn,
    List<int>? delimitationYearPeriodNotIn,
    int? totalVotersPeriodGreaterThan,
    int? totalVotersPeriodLessThan,
    int? totalVotersPeriodGreaterThanOrEqual,
    int? totalVotersPeriodLessThanOrEqual,
    int? totalVotersPeriodEquals,
    int? totalVotersPeriodNotEquals,
    bool? totalVotersPeriodSpecified,
    List<int>? totalVotersPeriodIn,
    List<int>? totalVotersPeriodNotIn,
    int? panchayatIdPeriodGreaterThan,
    int? panchayatIdPeriodLessThan,
    int? panchayatIdPeriodGreaterThanOrEqual,
    int? panchayatIdPeriodLessThanOrEqual,
    int? panchayatIdPeriodEquals,
    int? panchayatIdPeriodNotEquals,
    bool? panchayatIdPeriodSpecified,
    List<int>? panchayatIdPeriodIn,
    List<int>? panchayatIdPeriodNotIn,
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
    final _path = r'/api/wards';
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
      if (wardNumberPeriodGreaterThan != null) r'wardNumber.greaterThan': wardNumberPeriodGreaterThan,
      if (wardNumberPeriodLessThan != null) r'wardNumber.lessThan': wardNumberPeriodLessThan,
      if (wardNumberPeriodGreaterThanOrEqual != null) r'wardNumber.greaterThanOrEqual': wardNumberPeriodGreaterThanOrEqual,
      if (wardNumberPeriodLessThanOrEqual != null) r'wardNumber.lessThanOrEqual': wardNumberPeriodLessThanOrEqual,
      if (wardNumberPeriodEquals != null) r'wardNumber.equals': wardNumberPeriodEquals,
      if (wardNumberPeriodNotEquals != null) r'wardNumber.notEquals': wardNumberPeriodNotEquals,
      if (wardNumberPeriodSpecified != null) r'wardNumber.specified': wardNumberPeriodSpecified,
      if (wardNumberPeriodIn != null) r'wardNumber.in': wardNumberPeriodIn,
      if (wardNumberPeriodNotIn != null) r'wardNumber.notIn': wardNumberPeriodNotIn,
      if (namePeriodContains != null) r'name.contains': namePeriodContains,
      if (namePeriodDoesNotContain != null) r'name.doesNotContain': namePeriodDoesNotContain,
      if (namePeriodEquals != null) r'name.equals': namePeriodEquals,
      if (namePeriodNotEquals != null) r'name.notEquals': namePeriodNotEquals,
      if (namePeriodSpecified != null) r'name.specified': namePeriodSpecified,
      if (namePeriodIn != null) r'name.in': namePeriodIn,
      if (namePeriodNotIn != null) r'name.notIn': namePeriodNotIn,
      if (delimitationYearPeriodGreaterThan != null) r'delimitationYear.greaterThan': delimitationYearPeriodGreaterThan,
      if (delimitationYearPeriodLessThan != null) r'delimitationYear.lessThan': delimitationYearPeriodLessThan,
      if (delimitationYearPeriodGreaterThanOrEqual != null) r'delimitationYear.greaterThanOrEqual': delimitationYearPeriodGreaterThanOrEqual,
      if (delimitationYearPeriodLessThanOrEqual != null) r'delimitationYear.lessThanOrEqual': delimitationYearPeriodLessThanOrEqual,
      if (delimitationYearPeriodEquals != null) r'delimitationYear.equals': delimitationYearPeriodEquals,
      if (delimitationYearPeriodNotEquals != null) r'delimitationYear.notEquals': delimitationYearPeriodNotEquals,
      if (delimitationYearPeriodSpecified != null) r'delimitationYear.specified': delimitationYearPeriodSpecified,
      if (delimitationYearPeriodIn != null) r'delimitationYear.in': delimitationYearPeriodIn,
      if (delimitationYearPeriodNotIn != null) r'delimitationYear.notIn': delimitationYearPeriodNotIn,
      if (totalVotersPeriodGreaterThan != null) r'totalVoters.greaterThan': totalVotersPeriodGreaterThan,
      if (totalVotersPeriodLessThan != null) r'totalVoters.lessThan': totalVotersPeriodLessThan,
      if (totalVotersPeriodGreaterThanOrEqual != null) r'totalVoters.greaterThanOrEqual': totalVotersPeriodGreaterThanOrEqual,
      if (totalVotersPeriodLessThanOrEqual != null) r'totalVoters.lessThanOrEqual': totalVotersPeriodLessThanOrEqual,
      if (totalVotersPeriodEquals != null) r'totalVoters.equals': totalVotersPeriodEquals,
      if (totalVotersPeriodNotEquals != null) r'totalVoters.notEquals': totalVotersPeriodNotEquals,
      if (totalVotersPeriodSpecified != null) r'totalVoters.specified': totalVotersPeriodSpecified,
      if (totalVotersPeriodIn != null) r'totalVoters.in': totalVotersPeriodIn,
      if (totalVotersPeriodNotIn != null) r'totalVoters.notIn': totalVotersPeriodNotIn,
      if (panchayatIdPeriodGreaterThan != null) r'panchayatId.greaterThan': panchayatIdPeriodGreaterThan,
      if (panchayatIdPeriodLessThan != null) r'panchayatId.lessThan': panchayatIdPeriodLessThan,
      if (panchayatIdPeriodGreaterThanOrEqual != null) r'panchayatId.greaterThanOrEqual': panchayatIdPeriodGreaterThanOrEqual,
      if (panchayatIdPeriodLessThanOrEqual != null) r'panchayatId.lessThanOrEqual': panchayatIdPeriodLessThanOrEqual,
      if (panchayatIdPeriodEquals != null) r'panchayatId.equals': panchayatIdPeriodEquals,
      if (panchayatIdPeriodNotEquals != null) r'panchayatId.notEquals': panchayatIdPeriodNotEquals,
      if (panchayatIdPeriodSpecified != null) r'panchayatId.specified': panchayatIdPeriodSpecified,
      if (panchayatIdPeriodIn != null) r'panchayatId.in': panchayatIdPeriodIn,
      if (panchayatIdPeriodNotIn != null) r'panchayatId.notIn': panchayatIdPeriodNotIn,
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

    List<WardDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<WardDTO>, WardDTO>(rawData, 'List<WardDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<WardDTO>>(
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

  /// getWard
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
  /// Returns a [Future] containing a [Response] with a [WardDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WardDTO>> getWard({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/wards/{id}'.replaceAll('{' r'id' '}', id.toString());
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

    WardDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WardDTO, WardDTO>(rawData, 'WardDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WardDTO>(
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

  /// partialUpdateWard
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [wardDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [WardDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WardDTO>> partialUpdateWard({ 
    required int id,
    required WardDTO wardDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/wards/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(wardDTO);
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

    WardDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WardDTO, WardDTO>(rawData, 'WardDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WardDTO>(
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

  /// updateWard
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [wardDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [WardDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WardDTO>> updateWard({ 
    required int id,
    required WardDTO wardDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/wards/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(wardDTO);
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

    WardDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WardDTO, WardDTO>(rawData, 'WardDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WardDTO>(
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
