//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/ward_member_rating_dto.dart';

class WardMemberRatingResourceApi {

  final Dio _dio;

  const WardMemberRatingResourceApi(this._dio);

  /// countWardMemberRatings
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
  /// * [ratingScorePeriodGreaterThan] 
  /// * [ratingScorePeriodLessThan] 
  /// * [ratingScorePeriodGreaterThanOrEqual] 
  /// * [ratingScorePeriodLessThanOrEqual] 
  /// * [ratingScorePeriodEquals] 
  /// * [ratingScorePeriodNotEquals] 
  /// * [ratingScorePeriodSpecified] 
  /// * [ratingScorePeriodIn] 
  /// * [ratingScorePeriodNotIn] 
  /// * [responsivenessScorePeriodGreaterThan] 
  /// * [responsivenessScorePeriodLessThan] 
  /// * [responsivenessScorePeriodGreaterThanOrEqual] 
  /// * [responsivenessScorePeriodLessThanOrEqual] 
  /// * [responsivenessScorePeriodEquals] 
  /// * [responsivenessScorePeriodNotEquals] 
  /// * [responsivenessScorePeriodSpecified] 
  /// * [responsivenessScorePeriodIn] 
  /// * [responsivenessScorePeriodNotIn] 
  /// * [executionScorePeriodGreaterThan] 
  /// * [executionScorePeriodLessThan] 
  /// * [executionScorePeriodGreaterThanOrEqual] 
  /// * [executionScorePeriodLessThanOrEqual] 
  /// * [executionScorePeriodEquals] 
  /// * [executionScorePeriodNotEquals] 
  /// * [executionScorePeriodSpecified] 
  /// * [executionScorePeriodIn] 
  /// * [executionScorePeriodNotIn] 
  /// * [createdDatePeriodGreaterThan] 
  /// * [createdDatePeriodLessThan] 
  /// * [createdDatePeriodGreaterThanOrEqual] 
  /// * [createdDatePeriodLessThanOrEqual] 
  /// * [createdDatePeriodEquals] 
  /// * [createdDatePeriodNotEquals] 
  /// * [createdDatePeriodSpecified] 
  /// * [createdDatePeriodIn] 
  /// * [createdDatePeriodNotIn] 
  /// * [wardTenureIdPeriodGreaterThan] 
  /// * [wardTenureIdPeriodLessThan] 
  /// * [wardTenureIdPeriodGreaterThanOrEqual] 
  /// * [wardTenureIdPeriodLessThanOrEqual] 
  /// * [wardTenureIdPeriodEquals] 
  /// * [wardTenureIdPeriodNotEquals] 
  /// * [wardTenureIdPeriodSpecified] 
  /// * [wardTenureIdPeriodIn] 
  /// * [wardTenureIdPeriodNotIn] 
  /// * [citizenIdPeriodGreaterThan] 
  /// * [citizenIdPeriodLessThan] 
  /// * [citizenIdPeriodGreaterThanOrEqual] 
  /// * [citizenIdPeriodLessThanOrEqual] 
  /// * [citizenIdPeriodEquals] 
  /// * [citizenIdPeriodNotEquals] 
  /// * [citizenIdPeriodSpecified] 
  /// * [citizenIdPeriodIn] 
  /// * [citizenIdPeriodNotIn] 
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
  Future<Response<int>> countWardMemberRatings({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    int? ratingScorePeriodGreaterThan,
    int? ratingScorePeriodLessThan,
    int? ratingScorePeriodGreaterThanOrEqual,
    int? ratingScorePeriodLessThanOrEqual,
    int? ratingScorePeriodEquals,
    int? ratingScorePeriodNotEquals,
    bool? ratingScorePeriodSpecified,
    List<int>? ratingScorePeriodIn,
    List<int>? ratingScorePeriodNotIn,
    int? responsivenessScorePeriodGreaterThan,
    int? responsivenessScorePeriodLessThan,
    int? responsivenessScorePeriodGreaterThanOrEqual,
    int? responsivenessScorePeriodLessThanOrEqual,
    int? responsivenessScorePeriodEquals,
    int? responsivenessScorePeriodNotEquals,
    bool? responsivenessScorePeriodSpecified,
    List<int>? responsivenessScorePeriodIn,
    List<int>? responsivenessScorePeriodNotIn,
    int? executionScorePeriodGreaterThan,
    int? executionScorePeriodLessThan,
    int? executionScorePeriodGreaterThanOrEqual,
    int? executionScorePeriodLessThanOrEqual,
    int? executionScorePeriodEquals,
    int? executionScorePeriodNotEquals,
    bool? executionScorePeriodSpecified,
    List<int>? executionScorePeriodIn,
    List<int>? executionScorePeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    List<DateTime>? createdDatePeriodIn,
    List<DateTime>? createdDatePeriodNotIn,
    int? wardTenureIdPeriodGreaterThan,
    int? wardTenureIdPeriodLessThan,
    int? wardTenureIdPeriodGreaterThanOrEqual,
    int? wardTenureIdPeriodLessThanOrEqual,
    int? wardTenureIdPeriodEquals,
    int? wardTenureIdPeriodNotEquals,
    bool? wardTenureIdPeriodSpecified,
    List<int>? wardTenureIdPeriodIn,
    List<int>? wardTenureIdPeriodNotIn,
    int? citizenIdPeriodGreaterThan,
    int? citizenIdPeriodLessThan,
    int? citizenIdPeriodGreaterThanOrEqual,
    int? citizenIdPeriodLessThanOrEqual,
    int? citizenIdPeriodEquals,
    int? citizenIdPeriodNotEquals,
    bool? citizenIdPeriodSpecified,
    List<int>? citizenIdPeriodIn,
    List<int>? citizenIdPeriodNotIn,
    bool? distinct,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ward-member-ratings/count';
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
      if (ratingScorePeriodGreaterThan != null) r'ratingScore.greaterThan': ratingScorePeriodGreaterThan,
      if (ratingScorePeriodLessThan != null) r'ratingScore.lessThan': ratingScorePeriodLessThan,
      if (ratingScorePeriodGreaterThanOrEqual != null) r'ratingScore.greaterThanOrEqual': ratingScorePeriodGreaterThanOrEqual,
      if (ratingScorePeriodLessThanOrEqual != null) r'ratingScore.lessThanOrEqual': ratingScorePeriodLessThanOrEqual,
      if (ratingScorePeriodEquals != null) r'ratingScore.equals': ratingScorePeriodEquals,
      if (ratingScorePeriodNotEquals != null) r'ratingScore.notEquals': ratingScorePeriodNotEquals,
      if (ratingScorePeriodSpecified != null) r'ratingScore.specified': ratingScorePeriodSpecified,
      if (ratingScorePeriodIn != null) r'ratingScore.in': ratingScorePeriodIn,
      if (ratingScorePeriodNotIn != null) r'ratingScore.notIn': ratingScorePeriodNotIn,
      if (responsivenessScorePeriodGreaterThan != null) r'responsivenessScore.greaterThan': responsivenessScorePeriodGreaterThan,
      if (responsivenessScorePeriodLessThan != null) r'responsivenessScore.lessThan': responsivenessScorePeriodLessThan,
      if (responsivenessScorePeriodGreaterThanOrEqual != null) r'responsivenessScore.greaterThanOrEqual': responsivenessScorePeriodGreaterThanOrEqual,
      if (responsivenessScorePeriodLessThanOrEqual != null) r'responsivenessScore.lessThanOrEqual': responsivenessScorePeriodLessThanOrEqual,
      if (responsivenessScorePeriodEquals != null) r'responsivenessScore.equals': responsivenessScorePeriodEquals,
      if (responsivenessScorePeriodNotEquals != null) r'responsivenessScore.notEquals': responsivenessScorePeriodNotEquals,
      if (responsivenessScorePeriodSpecified != null) r'responsivenessScore.specified': responsivenessScorePeriodSpecified,
      if (responsivenessScorePeriodIn != null) r'responsivenessScore.in': responsivenessScorePeriodIn,
      if (responsivenessScorePeriodNotIn != null) r'responsivenessScore.notIn': responsivenessScorePeriodNotIn,
      if (executionScorePeriodGreaterThan != null) r'executionScore.greaterThan': executionScorePeriodGreaterThan,
      if (executionScorePeriodLessThan != null) r'executionScore.lessThan': executionScorePeriodLessThan,
      if (executionScorePeriodGreaterThanOrEqual != null) r'executionScore.greaterThanOrEqual': executionScorePeriodGreaterThanOrEqual,
      if (executionScorePeriodLessThanOrEqual != null) r'executionScore.lessThanOrEqual': executionScorePeriodLessThanOrEqual,
      if (executionScorePeriodEquals != null) r'executionScore.equals': executionScorePeriodEquals,
      if (executionScorePeriodNotEquals != null) r'executionScore.notEquals': executionScorePeriodNotEquals,
      if (executionScorePeriodSpecified != null) r'executionScore.specified': executionScorePeriodSpecified,
      if (executionScorePeriodIn != null) r'executionScore.in': executionScorePeriodIn,
      if (executionScorePeriodNotIn != null) r'executionScore.notIn': executionScorePeriodNotIn,
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': createdDatePeriodGreaterThan,
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': createdDatePeriodLessThan,
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': createdDatePeriodGreaterThanOrEqual,
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': createdDatePeriodLessThanOrEqual,
      if (createdDatePeriodEquals != null) r'createdDate.equals': createdDatePeriodEquals,
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': createdDatePeriodNotEquals,
      if (createdDatePeriodSpecified != null) r'createdDate.specified': createdDatePeriodSpecified,
      if (createdDatePeriodIn != null) r'createdDate.in': createdDatePeriodIn,
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': createdDatePeriodNotIn,
      if (wardTenureIdPeriodGreaterThan != null) r'wardTenureId.greaterThan': wardTenureIdPeriodGreaterThan,
      if (wardTenureIdPeriodLessThan != null) r'wardTenureId.lessThan': wardTenureIdPeriodLessThan,
      if (wardTenureIdPeriodGreaterThanOrEqual != null) r'wardTenureId.greaterThanOrEqual': wardTenureIdPeriodGreaterThanOrEqual,
      if (wardTenureIdPeriodLessThanOrEqual != null) r'wardTenureId.lessThanOrEqual': wardTenureIdPeriodLessThanOrEqual,
      if (wardTenureIdPeriodEquals != null) r'wardTenureId.equals': wardTenureIdPeriodEquals,
      if (wardTenureIdPeriodNotEquals != null) r'wardTenureId.notEquals': wardTenureIdPeriodNotEquals,
      if (wardTenureIdPeriodSpecified != null) r'wardTenureId.specified': wardTenureIdPeriodSpecified,
      if (wardTenureIdPeriodIn != null) r'wardTenureId.in': wardTenureIdPeriodIn,
      if (wardTenureIdPeriodNotIn != null) r'wardTenureId.notIn': wardTenureIdPeriodNotIn,
      if (citizenIdPeriodGreaterThan != null) r'citizenId.greaterThan': citizenIdPeriodGreaterThan,
      if (citizenIdPeriodLessThan != null) r'citizenId.lessThan': citizenIdPeriodLessThan,
      if (citizenIdPeriodGreaterThanOrEqual != null) r'citizenId.greaterThanOrEqual': citizenIdPeriodGreaterThanOrEqual,
      if (citizenIdPeriodLessThanOrEqual != null) r'citizenId.lessThanOrEqual': citizenIdPeriodLessThanOrEqual,
      if (citizenIdPeriodEquals != null) r'citizenId.equals': citizenIdPeriodEquals,
      if (citizenIdPeriodNotEquals != null) r'citizenId.notEquals': citizenIdPeriodNotEquals,
      if (citizenIdPeriodSpecified != null) r'citizenId.specified': citizenIdPeriodSpecified,
      if (citizenIdPeriodIn != null) r'citizenId.in': citizenIdPeriodIn,
      if (citizenIdPeriodNotIn != null) r'citizenId.notIn': citizenIdPeriodNotIn,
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

  /// createWardMemberRating
  /// 
  ///
  /// Parameters:
  /// * [wardMemberRatingDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [WardMemberRatingDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WardMemberRatingDTO>> createWardMemberRating({ 
    required WardMemberRatingDTO wardMemberRatingDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ward-member-ratings';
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
_bodyData=jsonEncode(wardMemberRatingDTO);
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

    WardMemberRatingDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WardMemberRatingDTO, WardMemberRatingDTO>(rawData, 'WardMemberRatingDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WardMemberRatingDTO>(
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

  /// deleteWardMemberRating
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
  Future<Response<void>> deleteWardMemberRating({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ward-member-ratings/{id}'.replaceAll('{' r'id' '}', id.toString());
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

  /// getAllWardMemberRatings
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
  /// * [ratingScorePeriodGreaterThan] 
  /// * [ratingScorePeriodLessThan] 
  /// * [ratingScorePeriodGreaterThanOrEqual] 
  /// * [ratingScorePeriodLessThanOrEqual] 
  /// * [ratingScorePeriodEquals] 
  /// * [ratingScorePeriodNotEquals] 
  /// * [ratingScorePeriodSpecified] 
  /// * [ratingScorePeriodIn] 
  /// * [ratingScorePeriodNotIn] 
  /// * [responsivenessScorePeriodGreaterThan] 
  /// * [responsivenessScorePeriodLessThan] 
  /// * [responsivenessScorePeriodGreaterThanOrEqual] 
  /// * [responsivenessScorePeriodLessThanOrEqual] 
  /// * [responsivenessScorePeriodEquals] 
  /// * [responsivenessScorePeriodNotEquals] 
  /// * [responsivenessScorePeriodSpecified] 
  /// * [responsivenessScorePeriodIn] 
  /// * [responsivenessScorePeriodNotIn] 
  /// * [executionScorePeriodGreaterThan] 
  /// * [executionScorePeriodLessThan] 
  /// * [executionScorePeriodGreaterThanOrEqual] 
  /// * [executionScorePeriodLessThanOrEqual] 
  /// * [executionScorePeriodEquals] 
  /// * [executionScorePeriodNotEquals] 
  /// * [executionScorePeriodSpecified] 
  /// * [executionScorePeriodIn] 
  /// * [executionScorePeriodNotIn] 
  /// * [createdDatePeriodGreaterThan] 
  /// * [createdDatePeriodLessThan] 
  /// * [createdDatePeriodGreaterThanOrEqual] 
  /// * [createdDatePeriodLessThanOrEqual] 
  /// * [createdDatePeriodEquals] 
  /// * [createdDatePeriodNotEquals] 
  /// * [createdDatePeriodSpecified] 
  /// * [createdDatePeriodIn] 
  /// * [createdDatePeriodNotIn] 
  /// * [wardTenureIdPeriodGreaterThan] 
  /// * [wardTenureIdPeriodLessThan] 
  /// * [wardTenureIdPeriodGreaterThanOrEqual] 
  /// * [wardTenureIdPeriodLessThanOrEqual] 
  /// * [wardTenureIdPeriodEquals] 
  /// * [wardTenureIdPeriodNotEquals] 
  /// * [wardTenureIdPeriodSpecified] 
  /// * [wardTenureIdPeriodIn] 
  /// * [wardTenureIdPeriodNotIn] 
  /// * [citizenIdPeriodGreaterThan] 
  /// * [citizenIdPeriodLessThan] 
  /// * [citizenIdPeriodGreaterThanOrEqual] 
  /// * [citizenIdPeriodLessThanOrEqual] 
  /// * [citizenIdPeriodEquals] 
  /// * [citizenIdPeriodNotEquals] 
  /// * [citizenIdPeriodSpecified] 
  /// * [citizenIdPeriodIn] 
  /// * [citizenIdPeriodNotIn] 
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
  /// Returns a [Future] containing a [Response] with a [List<WardMemberRatingDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<WardMemberRatingDTO>>> getAllWardMemberRatings({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    int? ratingScorePeriodGreaterThan,
    int? ratingScorePeriodLessThan,
    int? ratingScorePeriodGreaterThanOrEqual,
    int? ratingScorePeriodLessThanOrEqual,
    int? ratingScorePeriodEquals,
    int? ratingScorePeriodNotEquals,
    bool? ratingScorePeriodSpecified,
    List<int>? ratingScorePeriodIn,
    List<int>? ratingScorePeriodNotIn,
    int? responsivenessScorePeriodGreaterThan,
    int? responsivenessScorePeriodLessThan,
    int? responsivenessScorePeriodGreaterThanOrEqual,
    int? responsivenessScorePeriodLessThanOrEqual,
    int? responsivenessScorePeriodEquals,
    int? responsivenessScorePeriodNotEquals,
    bool? responsivenessScorePeriodSpecified,
    List<int>? responsivenessScorePeriodIn,
    List<int>? responsivenessScorePeriodNotIn,
    int? executionScorePeriodGreaterThan,
    int? executionScorePeriodLessThan,
    int? executionScorePeriodGreaterThanOrEqual,
    int? executionScorePeriodLessThanOrEqual,
    int? executionScorePeriodEquals,
    int? executionScorePeriodNotEquals,
    bool? executionScorePeriodSpecified,
    List<int>? executionScorePeriodIn,
    List<int>? executionScorePeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    List<DateTime>? createdDatePeriodIn,
    List<DateTime>? createdDatePeriodNotIn,
    int? wardTenureIdPeriodGreaterThan,
    int? wardTenureIdPeriodLessThan,
    int? wardTenureIdPeriodGreaterThanOrEqual,
    int? wardTenureIdPeriodLessThanOrEqual,
    int? wardTenureIdPeriodEquals,
    int? wardTenureIdPeriodNotEquals,
    bool? wardTenureIdPeriodSpecified,
    List<int>? wardTenureIdPeriodIn,
    List<int>? wardTenureIdPeriodNotIn,
    int? citizenIdPeriodGreaterThan,
    int? citizenIdPeriodLessThan,
    int? citizenIdPeriodGreaterThanOrEqual,
    int? citizenIdPeriodLessThanOrEqual,
    int? citizenIdPeriodEquals,
    int? citizenIdPeriodNotEquals,
    bool? citizenIdPeriodSpecified,
    List<int>? citizenIdPeriodIn,
    List<int>? citizenIdPeriodNotIn,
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
    final _path = r'/api/ward-member-ratings';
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
      if (ratingScorePeriodGreaterThan != null) r'ratingScore.greaterThan': ratingScorePeriodGreaterThan,
      if (ratingScorePeriodLessThan != null) r'ratingScore.lessThan': ratingScorePeriodLessThan,
      if (ratingScorePeriodGreaterThanOrEqual != null) r'ratingScore.greaterThanOrEqual': ratingScorePeriodGreaterThanOrEqual,
      if (ratingScorePeriodLessThanOrEqual != null) r'ratingScore.lessThanOrEqual': ratingScorePeriodLessThanOrEqual,
      if (ratingScorePeriodEquals != null) r'ratingScore.equals': ratingScorePeriodEquals,
      if (ratingScorePeriodNotEquals != null) r'ratingScore.notEquals': ratingScorePeriodNotEquals,
      if (ratingScorePeriodSpecified != null) r'ratingScore.specified': ratingScorePeriodSpecified,
      if (ratingScorePeriodIn != null) r'ratingScore.in': ratingScorePeriodIn,
      if (ratingScorePeriodNotIn != null) r'ratingScore.notIn': ratingScorePeriodNotIn,
      if (responsivenessScorePeriodGreaterThan != null) r'responsivenessScore.greaterThan': responsivenessScorePeriodGreaterThan,
      if (responsivenessScorePeriodLessThan != null) r'responsivenessScore.lessThan': responsivenessScorePeriodLessThan,
      if (responsivenessScorePeriodGreaterThanOrEqual != null) r'responsivenessScore.greaterThanOrEqual': responsivenessScorePeriodGreaterThanOrEqual,
      if (responsivenessScorePeriodLessThanOrEqual != null) r'responsivenessScore.lessThanOrEqual': responsivenessScorePeriodLessThanOrEqual,
      if (responsivenessScorePeriodEquals != null) r'responsivenessScore.equals': responsivenessScorePeriodEquals,
      if (responsivenessScorePeriodNotEquals != null) r'responsivenessScore.notEquals': responsivenessScorePeriodNotEquals,
      if (responsivenessScorePeriodSpecified != null) r'responsivenessScore.specified': responsivenessScorePeriodSpecified,
      if (responsivenessScorePeriodIn != null) r'responsivenessScore.in': responsivenessScorePeriodIn,
      if (responsivenessScorePeriodNotIn != null) r'responsivenessScore.notIn': responsivenessScorePeriodNotIn,
      if (executionScorePeriodGreaterThan != null) r'executionScore.greaterThan': executionScorePeriodGreaterThan,
      if (executionScorePeriodLessThan != null) r'executionScore.lessThan': executionScorePeriodLessThan,
      if (executionScorePeriodGreaterThanOrEqual != null) r'executionScore.greaterThanOrEqual': executionScorePeriodGreaterThanOrEqual,
      if (executionScorePeriodLessThanOrEqual != null) r'executionScore.lessThanOrEqual': executionScorePeriodLessThanOrEqual,
      if (executionScorePeriodEquals != null) r'executionScore.equals': executionScorePeriodEquals,
      if (executionScorePeriodNotEquals != null) r'executionScore.notEquals': executionScorePeriodNotEquals,
      if (executionScorePeriodSpecified != null) r'executionScore.specified': executionScorePeriodSpecified,
      if (executionScorePeriodIn != null) r'executionScore.in': executionScorePeriodIn,
      if (executionScorePeriodNotIn != null) r'executionScore.notIn': executionScorePeriodNotIn,
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': createdDatePeriodGreaterThan,
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': createdDatePeriodLessThan,
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': createdDatePeriodGreaterThanOrEqual,
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': createdDatePeriodLessThanOrEqual,
      if (createdDatePeriodEquals != null) r'createdDate.equals': createdDatePeriodEquals,
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': createdDatePeriodNotEquals,
      if (createdDatePeriodSpecified != null) r'createdDate.specified': createdDatePeriodSpecified,
      if (createdDatePeriodIn != null) r'createdDate.in': createdDatePeriodIn,
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': createdDatePeriodNotIn,
      if (wardTenureIdPeriodGreaterThan != null) r'wardTenureId.greaterThan': wardTenureIdPeriodGreaterThan,
      if (wardTenureIdPeriodLessThan != null) r'wardTenureId.lessThan': wardTenureIdPeriodLessThan,
      if (wardTenureIdPeriodGreaterThanOrEqual != null) r'wardTenureId.greaterThanOrEqual': wardTenureIdPeriodGreaterThanOrEqual,
      if (wardTenureIdPeriodLessThanOrEqual != null) r'wardTenureId.lessThanOrEqual': wardTenureIdPeriodLessThanOrEqual,
      if (wardTenureIdPeriodEquals != null) r'wardTenureId.equals': wardTenureIdPeriodEquals,
      if (wardTenureIdPeriodNotEquals != null) r'wardTenureId.notEquals': wardTenureIdPeriodNotEquals,
      if (wardTenureIdPeriodSpecified != null) r'wardTenureId.specified': wardTenureIdPeriodSpecified,
      if (wardTenureIdPeriodIn != null) r'wardTenureId.in': wardTenureIdPeriodIn,
      if (wardTenureIdPeriodNotIn != null) r'wardTenureId.notIn': wardTenureIdPeriodNotIn,
      if (citizenIdPeriodGreaterThan != null) r'citizenId.greaterThan': citizenIdPeriodGreaterThan,
      if (citizenIdPeriodLessThan != null) r'citizenId.lessThan': citizenIdPeriodLessThan,
      if (citizenIdPeriodGreaterThanOrEqual != null) r'citizenId.greaterThanOrEqual': citizenIdPeriodGreaterThanOrEqual,
      if (citizenIdPeriodLessThanOrEqual != null) r'citizenId.lessThanOrEqual': citizenIdPeriodLessThanOrEqual,
      if (citizenIdPeriodEquals != null) r'citizenId.equals': citizenIdPeriodEquals,
      if (citizenIdPeriodNotEquals != null) r'citizenId.notEquals': citizenIdPeriodNotEquals,
      if (citizenIdPeriodSpecified != null) r'citizenId.specified': citizenIdPeriodSpecified,
      if (citizenIdPeriodIn != null) r'citizenId.in': citizenIdPeriodIn,
      if (citizenIdPeriodNotIn != null) r'citizenId.notIn': citizenIdPeriodNotIn,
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

    List<WardMemberRatingDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<WardMemberRatingDTO>, WardMemberRatingDTO>(rawData, 'List<WardMemberRatingDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<WardMemberRatingDTO>>(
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

  /// getWardMemberRating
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
  /// Returns a [Future] containing a [Response] with a [WardMemberRatingDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WardMemberRatingDTO>> getWardMemberRating({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ward-member-ratings/{id}'.replaceAll('{' r'id' '}', id.toString());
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

    WardMemberRatingDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WardMemberRatingDTO, WardMemberRatingDTO>(rawData, 'WardMemberRatingDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WardMemberRatingDTO>(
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

  /// partialUpdateWardMemberRating
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [wardMemberRatingDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [WardMemberRatingDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WardMemberRatingDTO>> partialUpdateWardMemberRating({ 
    required int id,
    required WardMemberRatingDTO wardMemberRatingDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ward-member-ratings/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(wardMemberRatingDTO);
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

    WardMemberRatingDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WardMemberRatingDTO, WardMemberRatingDTO>(rawData, 'WardMemberRatingDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WardMemberRatingDTO>(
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

  /// updateWardMemberRating
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [wardMemberRatingDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [WardMemberRatingDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WardMemberRatingDTO>> updateWardMemberRating({ 
    required int id,
    required WardMemberRatingDTO wardMemberRatingDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ward-member-ratings/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(wardMemberRatingDTO);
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

    WardMemberRatingDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WardMemberRatingDTO, WardMemberRatingDTO>(rawData, 'WardMemberRatingDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WardMemberRatingDTO>(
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
