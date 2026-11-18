//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/ward_dto.dart';

class WardResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const WardResourceApi(this._dio, this._serializers);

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
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    int? wardNumberPeriodGreaterThan,
    int? wardNumberPeriodLessThan,
    int? wardNumberPeriodGreaterThanOrEqual,
    int? wardNumberPeriodLessThanOrEqual,
    int? wardNumberPeriodEquals,
    int? wardNumberPeriodNotEquals,
    bool? wardNumberPeriodSpecified,
    BuiltList<int>? wardNumberPeriodIn,
    BuiltList<int>? wardNumberPeriodNotIn,
    String? namePeriodContains,
    String? namePeriodDoesNotContain,
    String? namePeriodEquals,
    String? namePeriodNotEquals,
    bool? namePeriodSpecified,
    BuiltList<String>? namePeriodIn,
    BuiltList<String>? namePeriodNotIn,
    int? delimitationYearPeriodGreaterThan,
    int? delimitationYearPeriodLessThan,
    int? delimitationYearPeriodGreaterThanOrEqual,
    int? delimitationYearPeriodLessThanOrEqual,
    int? delimitationYearPeriodEquals,
    int? delimitationYearPeriodNotEquals,
    bool? delimitationYearPeriodSpecified,
    BuiltList<int>? delimitationYearPeriodIn,
    BuiltList<int>? delimitationYearPeriodNotIn,
    int? totalVotersPeriodGreaterThan,
    int? totalVotersPeriodLessThan,
    int? totalVotersPeriodGreaterThanOrEqual,
    int? totalVotersPeriodLessThanOrEqual,
    int? totalVotersPeriodEquals,
    int? totalVotersPeriodNotEquals,
    bool? totalVotersPeriodSpecified,
    BuiltList<int>? totalVotersPeriodIn,
    BuiltList<int>? totalVotersPeriodNotIn,
    int? panchayatIdPeriodGreaterThan,
    int? panchayatIdPeriodLessThan,
    int? panchayatIdPeriodGreaterThanOrEqual,
    int? panchayatIdPeriodLessThanOrEqual,
    int? panchayatIdPeriodEquals,
    int? panchayatIdPeriodNotEquals,
    bool? panchayatIdPeriodSpecified,
    BuiltList<int>? panchayatIdPeriodIn,
    BuiltList<int>? panchayatIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': encodeQueryParameter(_serializers, idPeriodGreaterThan, const FullType(int)),
      if (idPeriodLessThan != null) r'id.lessThan': encodeQueryParameter(_serializers, idPeriodLessThan, const FullType(int)),
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': encodeQueryParameter(_serializers, idPeriodGreaterThanOrEqual, const FullType(int)),
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': encodeQueryParameter(_serializers, idPeriodLessThanOrEqual, const FullType(int)),
      if (idPeriodEquals != null) r'id.equals': encodeQueryParameter(_serializers, idPeriodEquals, const FullType(int)),
      if (idPeriodNotEquals != null) r'id.notEquals': encodeQueryParameter(_serializers, idPeriodNotEquals, const FullType(int)),
      if (idPeriodSpecified != null) r'id.specified': encodeQueryParameter(_serializers, idPeriodSpecified, const FullType(bool)),
      if (idPeriodIn != null) r'id.in': encodeCollectionQueryParameter<int>(_serializers, idPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (idPeriodNotIn != null) r'id.notIn': encodeCollectionQueryParameter<int>(_serializers, idPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardNumberPeriodGreaterThan != null) r'wardNumber.greaterThan': encodeQueryParameter(_serializers, wardNumberPeriodGreaterThan, const FullType(int)),
      if (wardNumberPeriodLessThan != null) r'wardNumber.lessThan': encodeQueryParameter(_serializers, wardNumberPeriodLessThan, const FullType(int)),
      if (wardNumberPeriodGreaterThanOrEqual != null) r'wardNumber.greaterThanOrEqual': encodeQueryParameter(_serializers, wardNumberPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardNumberPeriodLessThanOrEqual != null) r'wardNumber.lessThanOrEqual': encodeQueryParameter(_serializers, wardNumberPeriodLessThanOrEqual, const FullType(int)),
      if (wardNumberPeriodEquals != null) r'wardNumber.equals': encodeQueryParameter(_serializers, wardNumberPeriodEquals, const FullType(int)),
      if (wardNumberPeriodNotEquals != null) r'wardNumber.notEquals': encodeQueryParameter(_serializers, wardNumberPeriodNotEquals, const FullType(int)),
      if (wardNumberPeriodSpecified != null) r'wardNumber.specified': encodeQueryParameter(_serializers, wardNumberPeriodSpecified, const FullType(bool)),
      if (wardNumberPeriodIn != null) r'wardNumber.in': encodeCollectionQueryParameter<int>(_serializers, wardNumberPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardNumberPeriodNotIn != null) r'wardNumber.notIn': encodeCollectionQueryParameter<int>(_serializers, wardNumberPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (namePeriodContains != null) r'name.contains': encodeQueryParameter(_serializers, namePeriodContains, const FullType(String)),
      if (namePeriodDoesNotContain != null) r'name.doesNotContain': encodeQueryParameter(_serializers, namePeriodDoesNotContain, const FullType(String)),
      if (namePeriodEquals != null) r'name.equals': encodeQueryParameter(_serializers, namePeriodEquals, const FullType(String)),
      if (namePeriodNotEquals != null) r'name.notEquals': encodeQueryParameter(_serializers, namePeriodNotEquals, const FullType(String)),
      if (namePeriodSpecified != null) r'name.specified': encodeQueryParameter(_serializers, namePeriodSpecified, const FullType(bool)),
      if (namePeriodIn != null) r'name.in': encodeCollectionQueryParameter<String>(_serializers, namePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (namePeriodNotIn != null) r'name.notIn': encodeCollectionQueryParameter<String>(_serializers, namePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (delimitationYearPeriodGreaterThan != null) r'delimitationYear.greaterThan': encodeQueryParameter(_serializers, delimitationYearPeriodGreaterThan, const FullType(int)),
      if (delimitationYearPeriodLessThan != null) r'delimitationYear.lessThan': encodeQueryParameter(_serializers, delimitationYearPeriodLessThan, const FullType(int)),
      if (delimitationYearPeriodGreaterThanOrEqual != null) r'delimitationYear.greaterThanOrEqual': encodeQueryParameter(_serializers, delimitationYearPeriodGreaterThanOrEqual, const FullType(int)),
      if (delimitationYearPeriodLessThanOrEqual != null) r'delimitationYear.lessThanOrEqual': encodeQueryParameter(_serializers, delimitationYearPeriodLessThanOrEqual, const FullType(int)),
      if (delimitationYearPeriodEquals != null) r'delimitationYear.equals': encodeQueryParameter(_serializers, delimitationYearPeriodEquals, const FullType(int)),
      if (delimitationYearPeriodNotEquals != null) r'delimitationYear.notEquals': encodeQueryParameter(_serializers, delimitationYearPeriodNotEquals, const FullType(int)),
      if (delimitationYearPeriodSpecified != null) r'delimitationYear.specified': encodeQueryParameter(_serializers, delimitationYearPeriodSpecified, const FullType(bool)),
      if (delimitationYearPeriodIn != null) r'delimitationYear.in': encodeCollectionQueryParameter<int>(_serializers, delimitationYearPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (delimitationYearPeriodNotIn != null) r'delimitationYear.notIn': encodeCollectionQueryParameter<int>(_serializers, delimitationYearPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (totalVotersPeriodGreaterThan != null) r'totalVoters.greaterThan': encodeQueryParameter(_serializers, totalVotersPeriodGreaterThan, const FullType(int)),
      if (totalVotersPeriodLessThan != null) r'totalVoters.lessThan': encodeQueryParameter(_serializers, totalVotersPeriodLessThan, const FullType(int)),
      if (totalVotersPeriodGreaterThanOrEqual != null) r'totalVoters.greaterThanOrEqual': encodeQueryParameter(_serializers, totalVotersPeriodGreaterThanOrEqual, const FullType(int)),
      if (totalVotersPeriodLessThanOrEqual != null) r'totalVoters.lessThanOrEqual': encodeQueryParameter(_serializers, totalVotersPeriodLessThanOrEqual, const FullType(int)),
      if (totalVotersPeriodEquals != null) r'totalVoters.equals': encodeQueryParameter(_serializers, totalVotersPeriodEquals, const FullType(int)),
      if (totalVotersPeriodNotEquals != null) r'totalVoters.notEquals': encodeQueryParameter(_serializers, totalVotersPeriodNotEquals, const FullType(int)),
      if (totalVotersPeriodSpecified != null) r'totalVoters.specified': encodeQueryParameter(_serializers, totalVotersPeriodSpecified, const FullType(bool)),
      if (totalVotersPeriodIn != null) r'totalVoters.in': encodeCollectionQueryParameter<int>(_serializers, totalVotersPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (totalVotersPeriodNotIn != null) r'totalVoters.notIn': encodeCollectionQueryParameter<int>(_serializers, totalVotersPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (panchayatIdPeriodGreaterThan != null) r'panchayatId.greaterThan': encodeQueryParameter(_serializers, panchayatIdPeriodGreaterThan, const FullType(int)),
      if (panchayatIdPeriodLessThan != null) r'panchayatId.lessThan': encodeQueryParameter(_serializers, panchayatIdPeriodLessThan, const FullType(int)),
      if (panchayatIdPeriodGreaterThanOrEqual != null) r'panchayatId.greaterThanOrEqual': encodeQueryParameter(_serializers, panchayatIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (panchayatIdPeriodLessThanOrEqual != null) r'panchayatId.lessThanOrEqual': encodeQueryParameter(_serializers, panchayatIdPeriodLessThanOrEqual, const FullType(int)),
      if (panchayatIdPeriodEquals != null) r'panchayatId.equals': encodeQueryParameter(_serializers, panchayatIdPeriodEquals, const FullType(int)),
      if (panchayatIdPeriodNotEquals != null) r'panchayatId.notEquals': encodeQueryParameter(_serializers, panchayatIdPeriodNotEquals, const FullType(int)),
      if (panchayatIdPeriodSpecified != null) r'panchayatId.specified': encodeQueryParameter(_serializers, panchayatIdPeriodSpecified, const FullType(bool)),
      if (panchayatIdPeriodIn != null) r'panchayatId.in': encodeCollectionQueryParameter<int>(_serializers, panchayatIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (panchayatIdPeriodNotIn != null) r'panchayatId.notIn': encodeCollectionQueryParameter<int>(_serializers, panchayatIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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
      const _type = FullType(WardDTO);
      _bodyData = _serializers.serialize(wardDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WardDTO),
      ) as WardDTO;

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
    final _path = r'/api/wards/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<WardDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<WardDTO>>> getAllWards({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    int? wardNumberPeriodGreaterThan,
    int? wardNumberPeriodLessThan,
    int? wardNumberPeriodGreaterThanOrEqual,
    int? wardNumberPeriodLessThanOrEqual,
    int? wardNumberPeriodEquals,
    int? wardNumberPeriodNotEquals,
    bool? wardNumberPeriodSpecified,
    BuiltList<int>? wardNumberPeriodIn,
    BuiltList<int>? wardNumberPeriodNotIn,
    String? namePeriodContains,
    String? namePeriodDoesNotContain,
    String? namePeriodEquals,
    String? namePeriodNotEquals,
    bool? namePeriodSpecified,
    BuiltList<String>? namePeriodIn,
    BuiltList<String>? namePeriodNotIn,
    int? delimitationYearPeriodGreaterThan,
    int? delimitationYearPeriodLessThan,
    int? delimitationYearPeriodGreaterThanOrEqual,
    int? delimitationYearPeriodLessThanOrEqual,
    int? delimitationYearPeriodEquals,
    int? delimitationYearPeriodNotEquals,
    bool? delimitationYearPeriodSpecified,
    BuiltList<int>? delimitationYearPeriodIn,
    BuiltList<int>? delimitationYearPeriodNotIn,
    int? totalVotersPeriodGreaterThan,
    int? totalVotersPeriodLessThan,
    int? totalVotersPeriodGreaterThanOrEqual,
    int? totalVotersPeriodLessThanOrEqual,
    int? totalVotersPeriodEquals,
    int? totalVotersPeriodNotEquals,
    bool? totalVotersPeriodSpecified,
    BuiltList<int>? totalVotersPeriodIn,
    BuiltList<int>? totalVotersPeriodNotIn,
    int? panchayatIdPeriodGreaterThan,
    int? panchayatIdPeriodLessThan,
    int? panchayatIdPeriodGreaterThanOrEqual,
    int? panchayatIdPeriodLessThanOrEqual,
    int? panchayatIdPeriodEquals,
    int? panchayatIdPeriodNotEquals,
    bool? panchayatIdPeriodSpecified,
    BuiltList<int>? panchayatIdPeriodIn,
    BuiltList<int>? panchayatIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': encodeQueryParameter(_serializers, idPeriodGreaterThan, const FullType(int)),
      if (idPeriodLessThan != null) r'id.lessThan': encodeQueryParameter(_serializers, idPeriodLessThan, const FullType(int)),
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': encodeQueryParameter(_serializers, idPeriodGreaterThanOrEqual, const FullType(int)),
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': encodeQueryParameter(_serializers, idPeriodLessThanOrEqual, const FullType(int)),
      if (idPeriodEquals != null) r'id.equals': encodeQueryParameter(_serializers, idPeriodEquals, const FullType(int)),
      if (idPeriodNotEquals != null) r'id.notEquals': encodeQueryParameter(_serializers, idPeriodNotEquals, const FullType(int)),
      if (idPeriodSpecified != null) r'id.specified': encodeQueryParameter(_serializers, idPeriodSpecified, const FullType(bool)),
      if (idPeriodIn != null) r'id.in': encodeCollectionQueryParameter<int>(_serializers, idPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (idPeriodNotIn != null) r'id.notIn': encodeCollectionQueryParameter<int>(_serializers, idPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardNumberPeriodGreaterThan != null) r'wardNumber.greaterThan': encodeQueryParameter(_serializers, wardNumberPeriodGreaterThan, const FullType(int)),
      if (wardNumberPeriodLessThan != null) r'wardNumber.lessThan': encodeQueryParameter(_serializers, wardNumberPeriodLessThan, const FullType(int)),
      if (wardNumberPeriodGreaterThanOrEqual != null) r'wardNumber.greaterThanOrEqual': encodeQueryParameter(_serializers, wardNumberPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardNumberPeriodLessThanOrEqual != null) r'wardNumber.lessThanOrEqual': encodeQueryParameter(_serializers, wardNumberPeriodLessThanOrEqual, const FullType(int)),
      if (wardNumberPeriodEquals != null) r'wardNumber.equals': encodeQueryParameter(_serializers, wardNumberPeriodEquals, const FullType(int)),
      if (wardNumberPeriodNotEquals != null) r'wardNumber.notEquals': encodeQueryParameter(_serializers, wardNumberPeriodNotEquals, const FullType(int)),
      if (wardNumberPeriodSpecified != null) r'wardNumber.specified': encodeQueryParameter(_serializers, wardNumberPeriodSpecified, const FullType(bool)),
      if (wardNumberPeriodIn != null) r'wardNumber.in': encodeCollectionQueryParameter<int>(_serializers, wardNumberPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardNumberPeriodNotIn != null) r'wardNumber.notIn': encodeCollectionQueryParameter<int>(_serializers, wardNumberPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (namePeriodContains != null) r'name.contains': encodeQueryParameter(_serializers, namePeriodContains, const FullType(String)),
      if (namePeriodDoesNotContain != null) r'name.doesNotContain': encodeQueryParameter(_serializers, namePeriodDoesNotContain, const FullType(String)),
      if (namePeriodEquals != null) r'name.equals': encodeQueryParameter(_serializers, namePeriodEquals, const FullType(String)),
      if (namePeriodNotEquals != null) r'name.notEquals': encodeQueryParameter(_serializers, namePeriodNotEquals, const FullType(String)),
      if (namePeriodSpecified != null) r'name.specified': encodeQueryParameter(_serializers, namePeriodSpecified, const FullType(bool)),
      if (namePeriodIn != null) r'name.in': encodeCollectionQueryParameter<String>(_serializers, namePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (namePeriodNotIn != null) r'name.notIn': encodeCollectionQueryParameter<String>(_serializers, namePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (delimitationYearPeriodGreaterThan != null) r'delimitationYear.greaterThan': encodeQueryParameter(_serializers, delimitationYearPeriodGreaterThan, const FullType(int)),
      if (delimitationYearPeriodLessThan != null) r'delimitationYear.lessThan': encodeQueryParameter(_serializers, delimitationYearPeriodLessThan, const FullType(int)),
      if (delimitationYearPeriodGreaterThanOrEqual != null) r'delimitationYear.greaterThanOrEqual': encodeQueryParameter(_serializers, delimitationYearPeriodGreaterThanOrEqual, const FullType(int)),
      if (delimitationYearPeriodLessThanOrEqual != null) r'delimitationYear.lessThanOrEqual': encodeQueryParameter(_serializers, delimitationYearPeriodLessThanOrEqual, const FullType(int)),
      if (delimitationYearPeriodEquals != null) r'delimitationYear.equals': encodeQueryParameter(_serializers, delimitationYearPeriodEquals, const FullType(int)),
      if (delimitationYearPeriodNotEquals != null) r'delimitationYear.notEquals': encodeQueryParameter(_serializers, delimitationYearPeriodNotEquals, const FullType(int)),
      if (delimitationYearPeriodSpecified != null) r'delimitationYear.specified': encodeQueryParameter(_serializers, delimitationYearPeriodSpecified, const FullType(bool)),
      if (delimitationYearPeriodIn != null) r'delimitationYear.in': encodeCollectionQueryParameter<int>(_serializers, delimitationYearPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (delimitationYearPeriodNotIn != null) r'delimitationYear.notIn': encodeCollectionQueryParameter<int>(_serializers, delimitationYearPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (totalVotersPeriodGreaterThan != null) r'totalVoters.greaterThan': encodeQueryParameter(_serializers, totalVotersPeriodGreaterThan, const FullType(int)),
      if (totalVotersPeriodLessThan != null) r'totalVoters.lessThan': encodeQueryParameter(_serializers, totalVotersPeriodLessThan, const FullType(int)),
      if (totalVotersPeriodGreaterThanOrEqual != null) r'totalVoters.greaterThanOrEqual': encodeQueryParameter(_serializers, totalVotersPeriodGreaterThanOrEqual, const FullType(int)),
      if (totalVotersPeriodLessThanOrEqual != null) r'totalVoters.lessThanOrEqual': encodeQueryParameter(_serializers, totalVotersPeriodLessThanOrEqual, const FullType(int)),
      if (totalVotersPeriodEquals != null) r'totalVoters.equals': encodeQueryParameter(_serializers, totalVotersPeriodEquals, const FullType(int)),
      if (totalVotersPeriodNotEquals != null) r'totalVoters.notEquals': encodeQueryParameter(_serializers, totalVotersPeriodNotEquals, const FullType(int)),
      if (totalVotersPeriodSpecified != null) r'totalVoters.specified': encodeQueryParameter(_serializers, totalVotersPeriodSpecified, const FullType(bool)),
      if (totalVotersPeriodIn != null) r'totalVoters.in': encodeCollectionQueryParameter<int>(_serializers, totalVotersPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (totalVotersPeriodNotIn != null) r'totalVoters.notIn': encodeCollectionQueryParameter<int>(_serializers, totalVotersPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (panchayatIdPeriodGreaterThan != null) r'panchayatId.greaterThan': encodeQueryParameter(_serializers, panchayatIdPeriodGreaterThan, const FullType(int)),
      if (panchayatIdPeriodLessThan != null) r'panchayatId.lessThan': encodeQueryParameter(_serializers, panchayatIdPeriodLessThan, const FullType(int)),
      if (panchayatIdPeriodGreaterThanOrEqual != null) r'panchayatId.greaterThanOrEqual': encodeQueryParameter(_serializers, panchayatIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (panchayatIdPeriodLessThanOrEqual != null) r'panchayatId.lessThanOrEqual': encodeQueryParameter(_serializers, panchayatIdPeriodLessThanOrEqual, const FullType(int)),
      if (panchayatIdPeriodEquals != null) r'panchayatId.equals': encodeQueryParameter(_serializers, panchayatIdPeriodEquals, const FullType(int)),
      if (panchayatIdPeriodNotEquals != null) r'panchayatId.notEquals': encodeQueryParameter(_serializers, panchayatIdPeriodNotEquals, const FullType(int)),
      if (panchayatIdPeriodSpecified != null) r'panchayatId.specified': encodeQueryParameter(_serializers, panchayatIdPeriodSpecified, const FullType(bool)),
      if (panchayatIdPeriodIn != null) r'panchayatId.in': encodeCollectionQueryParameter<int>(_serializers, panchayatIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (panchayatIdPeriodNotIn != null) r'panchayatId.notIn': encodeCollectionQueryParameter<int>(_serializers, panchayatIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

    BuiltList<WardDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(WardDTO)]),
      ) as BuiltList<WardDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<WardDTO>>(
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
    final _path = r'/api/wards/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WardDTO),
      ) as WardDTO;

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
    final _path = r'/api/wards/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(WardDTO);
      _bodyData = _serializers.serialize(wardDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WardDTO),
      ) as WardDTO;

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
    final _path = r'/api/wards/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(WardDTO);
      _bodyData = _serializers.serialize(wardDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WardDTO),
      ) as WardDTO;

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
