//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/location_dto.dart';

class LocationResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const LocationResourceApi(this._dio, this._serializers);

  /// countLocations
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
  /// * [addressTextPeriodContains] 
  /// * [addressTextPeriodDoesNotContain] 
  /// * [addressTextPeriodEquals] 
  /// * [addressTextPeriodNotEquals] 
  /// * [addressTextPeriodSpecified] 
  /// * [addressTextPeriodIn] 
  /// * [addressTextPeriodNotIn] 
  /// * [landmarkPeriodContains] 
  /// * [landmarkPeriodDoesNotContain] 
  /// * [landmarkPeriodEquals] 
  /// * [landmarkPeriodNotEquals] 
  /// * [landmarkPeriodSpecified] 
  /// * [landmarkPeriodIn] 
  /// * [landmarkPeriodNotIn] 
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
  /// * [wardIdPeriodGreaterThan] 
  /// * [wardIdPeriodLessThan] 
  /// * [wardIdPeriodGreaterThanOrEqual] 
  /// * [wardIdPeriodLessThanOrEqual] 
  /// * [wardIdPeriodEquals] 
  /// * [wardIdPeriodNotEquals] 
  /// * [wardIdPeriodSpecified] 
  /// * [wardIdPeriodIn] 
  /// * [wardIdPeriodNotIn] 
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
  Future<Response<int>> countLocations({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? addressTextPeriodContains,
    String? addressTextPeriodDoesNotContain,
    String? addressTextPeriodEquals,
    String? addressTextPeriodNotEquals,
    bool? addressTextPeriodSpecified,
    BuiltList<String>? addressTextPeriodIn,
    BuiltList<String>? addressTextPeriodNotIn,
    String? landmarkPeriodContains,
    String? landmarkPeriodDoesNotContain,
    String? landmarkPeriodEquals,
    String? landmarkPeriodNotEquals,
    bool? landmarkPeriodSpecified,
    BuiltList<String>? landmarkPeriodIn,
    BuiltList<String>? landmarkPeriodNotIn,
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
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    BuiltList<int>? wardIdPeriodIn,
    BuiltList<int>? wardIdPeriodNotIn,
    bool? distinct,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/locations/count';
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
      if (addressTextPeriodContains != null) r'addressText.contains': encodeQueryParameter(_serializers, addressTextPeriodContains, const FullType(String)),
      if (addressTextPeriodDoesNotContain != null) r'addressText.doesNotContain': encodeQueryParameter(_serializers, addressTextPeriodDoesNotContain, const FullType(String)),
      if (addressTextPeriodEquals != null) r'addressText.equals': encodeQueryParameter(_serializers, addressTextPeriodEquals, const FullType(String)),
      if (addressTextPeriodNotEquals != null) r'addressText.notEquals': encodeQueryParameter(_serializers, addressTextPeriodNotEquals, const FullType(String)),
      if (addressTextPeriodSpecified != null) r'addressText.specified': encodeQueryParameter(_serializers, addressTextPeriodSpecified, const FullType(bool)),
      if (addressTextPeriodIn != null) r'addressText.in': encodeCollectionQueryParameter<String>(_serializers, addressTextPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (addressTextPeriodNotIn != null) r'addressText.notIn': encodeCollectionQueryParameter<String>(_serializers, addressTextPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (landmarkPeriodContains != null) r'landmark.contains': encodeQueryParameter(_serializers, landmarkPeriodContains, const FullType(String)),
      if (landmarkPeriodDoesNotContain != null) r'landmark.doesNotContain': encodeQueryParameter(_serializers, landmarkPeriodDoesNotContain, const FullType(String)),
      if (landmarkPeriodEquals != null) r'landmark.equals': encodeQueryParameter(_serializers, landmarkPeriodEquals, const FullType(String)),
      if (landmarkPeriodNotEquals != null) r'landmark.notEquals': encodeQueryParameter(_serializers, landmarkPeriodNotEquals, const FullType(String)),
      if (landmarkPeriodSpecified != null) r'landmark.specified': encodeQueryParameter(_serializers, landmarkPeriodSpecified, const FullType(bool)),
      if (landmarkPeriodIn != null) r'landmark.in': encodeCollectionQueryParameter<String>(_serializers, landmarkPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (landmarkPeriodNotIn != null) r'landmark.notIn': encodeCollectionQueryParameter<String>(_serializers, landmarkPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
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
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': encodeQueryParameter(_serializers, wardIdPeriodGreaterThan, const FullType(int)),
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': encodeQueryParameter(_serializers, wardIdPeriodLessThan, const FullType(int)),
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardIdPeriodEquals != null) r'wardId.equals': encodeQueryParameter(_serializers, wardIdPeriodEquals, const FullType(int)),
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': encodeQueryParameter(_serializers, wardIdPeriodNotEquals, const FullType(int)),
      if (wardIdPeriodSpecified != null) r'wardId.specified': encodeQueryParameter(_serializers, wardIdPeriodSpecified, const FullType(bool)),
      if (wardIdPeriodIn != null) r'wardId.in': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardIdPeriodNotIn != null) r'wardId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

  /// createLocation
  /// 
  ///
  /// Parameters:
  /// * [locationDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [LocationDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<LocationDTO>> createLocation({ 
    required LocationDTO locationDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/locations';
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
      const _type = FullType(LocationDTO);
      _bodyData = _serializers.serialize(locationDTO, specifiedType: _type);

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

    LocationDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(LocationDTO),
      ) as LocationDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<LocationDTO>(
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

  /// deleteLocation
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
  Future<Response<void>> deleteLocation({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/locations/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

  /// getAllLocations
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
  /// * [addressTextPeriodContains] 
  /// * [addressTextPeriodDoesNotContain] 
  /// * [addressTextPeriodEquals] 
  /// * [addressTextPeriodNotEquals] 
  /// * [addressTextPeriodSpecified] 
  /// * [addressTextPeriodIn] 
  /// * [addressTextPeriodNotIn] 
  /// * [landmarkPeriodContains] 
  /// * [landmarkPeriodDoesNotContain] 
  /// * [landmarkPeriodEquals] 
  /// * [landmarkPeriodNotEquals] 
  /// * [landmarkPeriodSpecified] 
  /// * [landmarkPeriodIn] 
  /// * [landmarkPeriodNotIn] 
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
  /// * [wardIdPeriodGreaterThan] 
  /// * [wardIdPeriodLessThan] 
  /// * [wardIdPeriodGreaterThanOrEqual] 
  /// * [wardIdPeriodLessThanOrEqual] 
  /// * [wardIdPeriodEquals] 
  /// * [wardIdPeriodNotEquals] 
  /// * [wardIdPeriodSpecified] 
  /// * [wardIdPeriodIn] 
  /// * [wardIdPeriodNotIn] 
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<LocationDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<LocationDTO>>> getAllLocations({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? addressTextPeriodContains,
    String? addressTextPeriodDoesNotContain,
    String? addressTextPeriodEquals,
    String? addressTextPeriodNotEquals,
    bool? addressTextPeriodSpecified,
    BuiltList<String>? addressTextPeriodIn,
    BuiltList<String>? addressTextPeriodNotIn,
    String? landmarkPeriodContains,
    String? landmarkPeriodDoesNotContain,
    String? landmarkPeriodEquals,
    String? landmarkPeriodNotEquals,
    bool? landmarkPeriodSpecified,
    BuiltList<String>? landmarkPeriodIn,
    BuiltList<String>? landmarkPeriodNotIn,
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
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    BuiltList<int>? wardIdPeriodIn,
    BuiltList<int>? wardIdPeriodNotIn,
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
    final _path = r'/api/locations';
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
      if (addressTextPeriodContains != null) r'addressText.contains': encodeQueryParameter(_serializers, addressTextPeriodContains, const FullType(String)),
      if (addressTextPeriodDoesNotContain != null) r'addressText.doesNotContain': encodeQueryParameter(_serializers, addressTextPeriodDoesNotContain, const FullType(String)),
      if (addressTextPeriodEquals != null) r'addressText.equals': encodeQueryParameter(_serializers, addressTextPeriodEquals, const FullType(String)),
      if (addressTextPeriodNotEquals != null) r'addressText.notEquals': encodeQueryParameter(_serializers, addressTextPeriodNotEquals, const FullType(String)),
      if (addressTextPeriodSpecified != null) r'addressText.specified': encodeQueryParameter(_serializers, addressTextPeriodSpecified, const FullType(bool)),
      if (addressTextPeriodIn != null) r'addressText.in': encodeCollectionQueryParameter<String>(_serializers, addressTextPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (addressTextPeriodNotIn != null) r'addressText.notIn': encodeCollectionQueryParameter<String>(_serializers, addressTextPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (landmarkPeriodContains != null) r'landmark.contains': encodeQueryParameter(_serializers, landmarkPeriodContains, const FullType(String)),
      if (landmarkPeriodDoesNotContain != null) r'landmark.doesNotContain': encodeQueryParameter(_serializers, landmarkPeriodDoesNotContain, const FullType(String)),
      if (landmarkPeriodEquals != null) r'landmark.equals': encodeQueryParameter(_serializers, landmarkPeriodEquals, const FullType(String)),
      if (landmarkPeriodNotEquals != null) r'landmark.notEquals': encodeQueryParameter(_serializers, landmarkPeriodNotEquals, const FullType(String)),
      if (landmarkPeriodSpecified != null) r'landmark.specified': encodeQueryParameter(_serializers, landmarkPeriodSpecified, const FullType(bool)),
      if (landmarkPeriodIn != null) r'landmark.in': encodeCollectionQueryParameter<String>(_serializers, landmarkPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (landmarkPeriodNotIn != null) r'landmark.notIn': encodeCollectionQueryParameter<String>(_serializers, landmarkPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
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
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': encodeQueryParameter(_serializers, wardIdPeriodGreaterThan, const FullType(int)),
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': encodeQueryParameter(_serializers, wardIdPeriodLessThan, const FullType(int)),
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardIdPeriodEquals != null) r'wardId.equals': encodeQueryParameter(_serializers, wardIdPeriodEquals, const FullType(int)),
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': encodeQueryParameter(_serializers, wardIdPeriodNotEquals, const FullType(int)),
      if (wardIdPeriodSpecified != null) r'wardId.specified': encodeQueryParameter(_serializers, wardIdPeriodSpecified, const FullType(bool)),
      if (wardIdPeriodIn != null) r'wardId.in': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardIdPeriodNotIn != null) r'wardId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

    BuiltList<LocationDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(LocationDTO)]),
      ) as BuiltList<LocationDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<LocationDTO>>(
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

  /// getLocation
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
  /// Returns a [Future] containing a [Response] with a [LocationDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<LocationDTO>> getLocation({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/locations/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

    LocationDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(LocationDTO),
      ) as LocationDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<LocationDTO>(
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

  /// partialUpdateLocation
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [locationDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [LocationDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<LocationDTO>> partialUpdateLocation({ 
    required int id,
    required LocationDTO locationDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/locations/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(LocationDTO);
      _bodyData = _serializers.serialize(locationDTO, specifiedType: _type);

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

    LocationDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(LocationDTO),
      ) as LocationDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<LocationDTO>(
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

  /// updateLocation
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [locationDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [LocationDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<LocationDTO>> updateLocation({ 
    required int id,
    required LocationDTO locationDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/locations/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(LocationDTO);
      _bodyData = _serializers.serialize(locationDTO, specifiedType: _type);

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

    LocationDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(LocationDTO),
      ) as LocationDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<LocationDTO>(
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
