//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/location_dto.dart';

class LocationResourceApi {

  final Dio _dio;

  const LocationResourceApi(this._dio);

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
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? addressTextPeriodContains,
    String? addressTextPeriodDoesNotContain,
    String? addressTextPeriodEquals,
    String? addressTextPeriodNotEquals,
    bool? addressTextPeriodSpecified,
    List<String>? addressTextPeriodIn,
    List<String>? addressTextPeriodNotIn,
    String? landmarkPeriodContains,
    String? landmarkPeriodDoesNotContain,
    String? landmarkPeriodEquals,
    String? landmarkPeriodNotEquals,
    bool? landmarkPeriodSpecified,
    List<String>? landmarkPeriodIn,
    List<String>? landmarkPeriodNotIn,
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
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    List<int>? wardIdPeriodIn,
    List<int>? wardIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (addressTextPeriodContains != null) r'addressText.contains': addressTextPeriodContains,
      if (addressTextPeriodDoesNotContain != null) r'addressText.doesNotContain': addressTextPeriodDoesNotContain,
      if (addressTextPeriodEquals != null) r'addressText.equals': addressTextPeriodEquals,
      if (addressTextPeriodNotEquals != null) r'addressText.notEquals': addressTextPeriodNotEquals,
      if (addressTextPeriodSpecified != null) r'addressText.specified': addressTextPeriodSpecified,
      if (addressTextPeriodIn != null) r'addressText.in': addressTextPeriodIn,
      if (addressTextPeriodNotIn != null) r'addressText.notIn': addressTextPeriodNotIn,
      if (landmarkPeriodContains != null) r'landmark.contains': landmarkPeriodContains,
      if (landmarkPeriodDoesNotContain != null) r'landmark.doesNotContain': landmarkPeriodDoesNotContain,
      if (landmarkPeriodEquals != null) r'landmark.equals': landmarkPeriodEquals,
      if (landmarkPeriodNotEquals != null) r'landmark.notEquals': landmarkPeriodNotEquals,
      if (landmarkPeriodSpecified != null) r'landmark.specified': landmarkPeriodSpecified,
      if (landmarkPeriodIn != null) r'landmark.in': landmarkPeriodIn,
      if (landmarkPeriodNotIn != null) r'landmark.notIn': landmarkPeriodNotIn,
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
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': wardIdPeriodGreaterThan,
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': wardIdPeriodLessThan,
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': wardIdPeriodGreaterThanOrEqual,
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': wardIdPeriodLessThanOrEqual,
      if (wardIdPeriodEquals != null) r'wardId.equals': wardIdPeriodEquals,
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': wardIdPeriodNotEquals,
      if (wardIdPeriodSpecified != null) r'wardId.specified': wardIdPeriodSpecified,
      if (wardIdPeriodIn != null) r'wardId.in': wardIdPeriodIn,
      if (wardIdPeriodNotIn != null) r'wardId.notIn': wardIdPeriodNotIn,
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
_bodyData=jsonEncode(locationDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<LocationDTO, LocationDTO>(rawData, 'LocationDTO', growable: true);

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
    final _path = r'/api/locations/{id}'.replaceAll('{' r'id' '}', id.toString());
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
  /// Returns a [Future] containing a [Response] with a [List<LocationDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<LocationDTO>>> getAllLocations({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? addressTextPeriodContains,
    String? addressTextPeriodDoesNotContain,
    String? addressTextPeriodEquals,
    String? addressTextPeriodNotEquals,
    bool? addressTextPeriodSpecified,
    List<String>? addressTextPeriodIn,
    List<String>? addressTextPeriodNotIn,
    String? landmarkPeriodContains,
    String? landmarkPeriodDoesNotContain,
    String? landmarkPeriodEquals,
    String? landmarkPeriodNotEquals,
    bool? landmarkPeriodSpecified,
    List<String>? landmarkPeriodIn,
    List<String>? landmarkPeriodNotIn,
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
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    List<int>? wardIdPeriodIn,
    List<int>? wardIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (addressTextPeriodContains != null) r'addressText.contains': addressTextPeriodContains,
      if (addressTextPeriodDoesNotContain != null) r'addressText.doesNotContain': addressTextPeriodDoesNotContain,
      if (addressTextPeriodEquals != null) r'addressText.equals': addressTextPeriodEquals,
      if (addressTextPeriodNotEquals != null) r'addressText.notEquals': addressTextPeriodNotEquals,
      if (addressTextPeriodSpecified != null) r'addressText.specified': addressTextPeriodSpecified,
      if (addressTextPeriodIn != null) r'addressText.in': addressTextPeriodIn,
      if (addressTextPeriodNotIn != null) r'addressText.notIn': addressTextPeriodNotIn,
      if (landmarkPeriodContains != null) r'landmark.contains': landmarkPeriodContains,
      if (landmarkPeriodDoesNotContain != null) r'landmark.doesNotContain': landmarkPeriodDoesNotContain,
      if (landmarkPeriodEquals != null) r'landmark.equals': landmarkPeriodEquals,
      if (landmarkPeriodNotEquals != null) r'landmark.notEquals': landmarkPeriodNotEquals,
      if (landmarkPeriodSpecified != null) r'landmark.specified': landmarkPeriodSpecified,
      if (landmarkPeriodIn != null) r'landmark.in': landmarkPeriodIn,
      if (landmarkPeriodNotIn != null) r'landmark.notIn': landmarkPeriodNotIn,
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
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': wardIdPeriodGreaterThan,
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': wardIdPeriodLessThan,
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': wardIdPeriodGreaterThanOrEqual,
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': wardIdPeriodLessThanOrEqual,
      if (wardIdPeriodEquals != null) r'wardId.equals': wardIdPeriodEquals,
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': wardIdPeriodNotEquals,
      if (wardIdPeriodSpecified != null) r'wardId.specified': wardIdPeriodSpecified,
      if (wardIdPeriodIn != null) r'wardId.in': wardIdPeriodIn,
      if (wardIdPeriodNotIn != null) r'wardId.notIn': wardIdPeriodNotIn,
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

    List<LocationDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<LocationDTO>, LocationDTO>(rawData, 'List<LocationDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<LocationDTO>>(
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
    final _path = r'/api/locations/{id}'.replaceAll('{' r'id' '}', id.toString());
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<LocationDTO, LocationDTO>(rawData, 'LocationDTO', growable: true);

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
    final _path = r'/api/locations/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(locationDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<LocationDTO, LocationDTO>(rawData, 'LocationDTO', growable: true);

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
    final _path = r'/api/locations/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(locationDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<LocationDTO, LocationDTO>(rawData, 'LocationDTO', growable: true);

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
