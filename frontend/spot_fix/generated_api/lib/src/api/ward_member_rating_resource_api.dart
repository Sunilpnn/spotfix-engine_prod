//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/ward_member_rating_dto.dart';

class WardMemberRatingResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const WardMemberRatingResourceApi(this._dio, this._serializers);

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
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    int? ratingScorePeriodGreaterThan,
    int? ratingScorePeriodLessThan,
    int? ratingScorePeriodGreaterThanOrEqual,
    int? ratingScorePeriodLessThanOrEqual,
    int? ratingScorePeriodEquals,
    int? ratingScorePeriodNotEquals,
    bool? ratingScorePeriodSpecified,
    BuiltList<int>? ratingScorePeriodIn,
    BuiltList<int>? ratingScorePeriodNotIn,
    int? responsivenessScorePeriodGreaterThan,
    int? responsivenessScorePeriodLessThan,
    int? responsivenessScorePeriodGreaterThanOrEqual,
    int? responsivenessScorePeriodLessThanOrEqual,
    int? responsivenessScorePeriodEquals,
    int? responsivenessScorePeriodNotEquals,
    bool? responsivenessScorePeriodSpecified,
    BuiltList<int>? responsivenessScorePeriodIn,
    BuiltList<int>? responsivenessScorePeriodNotIn,
    int? executionScorePeriodGreaterThan,
    int? executionScorePeriodLessThan,
    int? executionScorePeriodGreaterThanOrEqual,
    int? executionScorePeriodLessThanOrEqual,
    int? executionScorePeriodEquals,
    int? executionScorePeriodNotEquals,
    bool? executionScorePeriodSpecified,
    BuiltList<int>? executionScorePeriodIn,
    BuiltList<int>? executionScorePeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    BuiltList<DateTime>? createdDatePeriodIn,
    BuiltList<DateTime>? createdDatePeriodNotIn,
    int? wardTenureIdPeriodGreaterThan,
    int? wardTenureIdPeriodLessThan,
    int? wardTenureIdPeriodGreaterThanOrEqual,
    int? wardTenureIdPeriodLessThanOrEqual,
    int? wardTenureIdPeriodEquals,
    int? wardTenureIdPeriodNotEquals,
    bool? wardTenureIdPeriodSpecified,
    BuiltList<int>? wardTenureIdPeriodIn,
    BuiltList<int>? wardTenureIdPeriodNotIn,
    int? citizenIdPeriodGreaterThan,
    int? citizenIdPeriodLessThan,
    int? citizenIdPeriodGreaterThanOrEqual,
    int? citizenIdPeriodLessThanOrEqual,
    int? citizenIdPeriodEquals,
    int? citizenIdPeriodNotEquals,
    bool? citizenIdPeriodSpecified,
    BuiltList<int>? citizenIdPeriodIn,
    BuiltList<int>? citizenIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': encodeQueryParameter(_serializers, idPeriodGreaterThan, const FullType(int)),
      if (idPeriodLessThan != null) r'id.lessThan': encodeQueryParameter(_serializers, idPeriodLessThan, const FullType(int)),
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': encodeQueryParameter(_serializers, idPeriodGreaterThanOrEqual, const FullType(int)),
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': encodeQueryParameter(_serializers, idPeriodLessThanOrEqual, const FullType(int)),
      if (idPeriodEquals != null) r'id.equals': encodeQueryParameter(_serializers, idPeriodEquals, const FullType(int)),
      if (idPeriodNotEquals != null) r'id.notEquals': encodeQueryParameter(_serializers, idPeriodNotEquals, const FullType(int)),
      if (idPeriodSpecified != null) r'id.specified': encodeQueryParameter(_serializers, idPeriodSpecified, const FullType(bool)),
      if (idPeriodIn != null) r'id.in': encodeCollectionQueryParameter<int>(_serializers, idPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (idPeriodNotIn != null) r'id.notIn': encodeCollectionQueryParameter<int>(_serializers, idPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (ratingScorePeriodGreaterThan != null) r'ratingScore.greaterThan': encodeQueryParameter(_serializers, ratingScorePeriodGreaterThan, const FullType(int)),
      if (ratingScorePeriodLessThan != null) r'ratingScore.lessThan': encodeQueryParameter(_serializers, ratingScorePeriodLessThan, const FullType(int)),
      if (ratingScorePeriodGreaterThanOrEqual != null) r'ratingScore.greaterThanOrEqual': encodeQueryParameter(_serializers, ratingScorePeriodGreaterThanOrEqual, const FullType(int)),
      if (ratingScorePeriodLessThanOrEqual != null) r'ratingScore.lessThanOrEqual': encodeQueryParameter(_serializers, ratingScorePeriodLessThanOrEqual, const FullType(int)),
      if (ratingScorePeriodEquals != null) r'ratingScore.equals': encodeQueryParameter(_serializers, ratingScorePeriodEquals, const FullType(int)),
      if (ratingScorePeriodNotEquals != null) r'ratingScore.notEquals': encodeQueryParameter(_serializers, ratingScorePeriodNotEquals, const FullType(int)),
      if (ratingScorePeriodSpecified != null) r'ratingScore.specified': encodeQueryParameter(_serializers, ratingScorePeriodSpecified, const FullType(bool)),
      if (ratingScorePeriodIn != null) r'ratingScore.in': encodeCollectionQueryParameter<int>(_serializers, ratingScorePeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (ratingScorePeriodNotIn != null) r'ratingScore.notIn': encodeCollectionQueryParameter<int>(_serializers, ratingScorePeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (responsivenessScorePeriodGreaterThan != null) r'responsivenessScore.greaterThan': encodeQueryParameter(_serializers, responsivenessScorePeriodGreaterThan, const FullType(int)),
      if (responsivenessScorePeriodLessThan != null) r'responsivenessScore.lessThan': encodeQueryParameter(_serializers, responsivenessScorePeriodLessThan, const FullType(int)),
      if (responsivenessScorePeriodGreaterThanOrEqual != null) r'responsivenessScore.greaterThanOrEqual': encodeQueryParameter(_serializers, responsivenessScorePeriodGreaterThanOrEqual, const FullType(int)),
      if (responsivenessScorePeriodLessThanOrEqual != null) r'responsivenessScore.lessThanOrEqual': encodeQueryParameter(_serializers, responsivenessScorePeriodLessThanOrEqual, const FullType(int)),
      if (responsivenessScorePeriodEquals != null) r'responsivenessScore.equals': encodeQueryParameter(_serializers, responsivenessScorePeriodEquals, const FullType(int)),
      if (responsivenessScorePeriodNotEquals != null) r'responsivenessScore.notEquals': encodeQueryParameter(_serializers, responsivenessScorePeriodNotEquals, const FullType(int)),
      if (responsivenessScorePeriodSpecified != null) r'responsivenessScore.specified': encodeQueryParameter(_serializers, responsivenessScorePeriodSpecified, const FullType(bool)),
      if (responsivenessScorePeriodIn != null) r'responsivenessScore.in': encodeCollectionQueryParameter<int>(_serializers, responsivenessScorePeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (responsivenessScorePeriodNotIn != null) r'responsivenessScore.notIn': encodeCollectionQueryParameter<int>(_serializers, responsivenessScorePeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (executionScorePeriodGreaterThan != null) r'executionScore.greaterThan': encodeQueryParameter(_serializers, executionScorePeriodGreaterThan, const FullType(int)),
      if (executionScorePeriodLessThan != null) r'executionScore.lessThan': encodeQueryParameter(_serializers, executionScorePeriodLessThan, const FullType(int)),
      if (executionScorePeriodGreaterThanOrEqual != null) r'executionScore.greaterThanOrEqual': encodeQueryParameter(_serializers, executionScorePeriodGreaterThanOrEqual, const FullType(int)),
      if (executionScorePeriodLessThanOrEqual != null) r'executionScore.lessThanOrEqual': encodeQueryParameter(_serializers, executionScorePeriodLessThanOrEqual, const FullType(int)),
      if (executionScorePeriodEquals != null) r'executionScore.equals': encodeQueryParameter(_serializers, executionScorePeriodEquals, const FullType(int)),
      if (executionScorePeriodNotEquals != null) r'executionScore.notEquals': encodeQueryParameter(_serializers, executionScorePeriodNotEquals, const FullType(int)),
      if (executionScorePeriodSpecified != null) r'executionScore.specified': encodeQueryParameter(_serializers, executionScorePeriodSpecified, const FullType(bool)),
      if (executionScorePeriodIn != null) r'executionScore.in': encodeCollectionQueryParameter<int>(_serializers, executionScorePeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (executionScorePeriodNotIn != null) r'executionScore.notIn': encodeCollectionQueryParameter<int>(_serializers, executionScorePeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': encodeQueryParameter(_serializers, createdDatePeriodGreaterThan, const FullType(DateTime)),
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': encodeQueryParameter(_serializers, createdDatePeriodLessThan, const FullType(DateTime)),
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodEquals != null) r'createdDate.equals': encodeQueryParameter(_serializers, createdDatePeriodEquals, const FullType(DateTime)),
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': encodeQueryParameter(_serializers, createdDatePeriodNotEquals, const FullType(DateTime)),
      if (createdDatePeriodSpecified != null) r'createdDate.specified': encodeQueryParameter(_serializers, createdDatePeriodSpecified, const FullType(bool)),
      if (createdDatePeriodIn != null) r'createdDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (wardTenureIdPeriodGreaterThan != null) r'wardTenureId.greaterThan': encodeQueryParameter(_serializers, wardTenureIdPeriodGreaterThan, const FullType(int)),
      if (wardTenureIdPeriodLessThan != null) r'wardTenureId.lessThan': encodeQueryParameter(_serializers, wardTenureIdPeriodLessThan, const FullType(int)),
      if (wardTenureIdPeriodGreaterThanOrEqual != null) r'wardTenureId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardTenureIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardTenureIdPeriodLessThanOrEqual != null) r'wardTenureId.lessThanOrEqual': encodeQueryParameter(_serializers, wardTenureIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardTenureIdPeriodEquals != null) r'wardTenureId.equals': encodeQueryParameter(_serializers, wardTenureIdPeriodEquals, const FullType(int)),
      if (wardTenureIdPeriodNotEquals != null) r'wardTenureId.notEquals': encodeQueryParameter(_serializers, wardTenureIdPeriodNotEquals, const FullType(int)),
      if (wardTenureIdPeriodSpecified != null) r'wardTenureId.specified': encodeQueryParameter(_serializers, wardTenureIdPeriodSpecified, const FullType(bool)),
      if (wardTenureIdPeriodIn != null) r'wardTenureId.in': encodeCollectionQueryParameter<int>(_serializers, wardTenureIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardTenureIdPeriodNotIn != null) r'wardTenureId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardTenureIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (citizenIdPeriodGreaterThan != null) r'citizenId.greaterThan': encodeQueryParameter(_serializers, citizenIdPeriodGreaterThan, const FullType(int)),
      if (citizenIdPeriodLessThan != null) r'citizenId.lessThan': encodeQueryParameter(_serializers, citizenIdPeriodLessThan, const FullType(int)),
      if (citizenIdPeriodGreaterThanOrEqual != null) r'citizenId.greaterThanOrEqual': encodeQueryParameter(_serializers, citizenIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (citizenIdPeriodLessThanOrEqual != null) r'citizenId.lessThanOrEqual': encodeQueryParameter(_serializers, citizenIdPeriodLessThanOrEqual, const FullType(int)),
      if (citizenIdPeriodEquals != null) r'citizenId.equals': encodeQueryParameter(_serializers, citizenIdPeriodEquals, const FullType(int)),
      if (citizenIdPeriodNotEquals != null) r'citizenId.notEquals': encodeQueryParameter(_serializers, citizenIdPeriodNotEquals, const FullType(int)),
      if (citizenIdPeriodSpecified != null) r'citizenId.specified': encodeQueryParameter(_serializers, citizenIdPeriodSpecified, const FullType(bool)),
      if (citizenIdPeriodIn != null) r'citizenId.in': encodeCollectionQueryParameter<int>(_serializers, citizenIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (citizenIdPeriodNotIn != null) r'citizenId.notIn': encodeCollectionQueryParameter<int>(_serializers, citizenIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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
      const _type = FullType(WardMemberRatingDTO);
      _bodyData = _serializers.serialize(wardMemberRatingDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WardMemberRatingDTO),
      ) as WardMemberRatingDTO;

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
    final _path = r'/api/ward-member-ratings/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<WardMemberRatingDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<WardMemberRatingDTO>>> getAllWardMemberRatings({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    int? ratingScorePeriodGreaterThan,
    int? ratingScorePeriodLessThan,
    int? ratingScorePeriodGreaterThanOrEqual,
    int? ratingScorePeriodLessThanOrEqual,
    int? ratingScorePeriodEquals,
    int? ratingScorePeriodNotEquals,
    bool? ratingScorePeriodSpecified,
    BuiltList<int>? ratingScorePeriodIn,
    BuiltList<int>? ratingScorePeriodNotIn,
    int? responsivenessScorePeriodGreaterThan,
    int? responsivenessScorePeriodLessThan,
    int? responsivenessScorePeriodGreaterThanOrEqual,
    int? responsivenessScorePeriodLessThanOrEqual,
    int? responsivenessScorePeriodEquals,
    int? responsivenessScorePeriodNotEquals,
    bool? responsivenessScorePeriodSpecified,
    BuiltList<int>? responsivenessScorePeriodIn,
    BuiltList<int>? responsivenessScorePeriodNotIn,
    int? executionScorePeriodGreaterThan,
    int? executionScorePeriodLessThan,
    int? executionScorePeriodGreaterThanOrEqual,
    int? executionScorePeriodLessThanOrEqual,
    int? executionScorePeriodEquals,
    int? executionScorePeriodNotEquals,
    bool? executionScorePeriodSpecified,
    BuiltList<int>? executionScorePeriodIn,
    BuiltList<int>? executionScorePeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    BuiltList<DateTime>? createdDatePeriodIn,
    BuiltList<DateTime>? createdDatePeriodNotIn,
    int? wardTenureIdPeriodGreaterThan,
    int? wardTenureIdPeriodLessThan,
    int? wardTenureIdPeriodGreaterThanOrEqual,
    int? wardTenureIdPeriodLessThanOrEqual,
    int? wardTenureIdPeriodEquals,
    int? wardTenureIdPeriodNotEquals,
    bool? wardTenureIdPeriodSpecified,
    BuiltList<int>? wardTenureIdPeriodIn,
    BuiltList<int>? wardTenureIdPeriodNotIn,
    int? citizenIdPeriodGreaterThan,
    int? citizenIdPeriodLessThan,
    int? citizenIdPeriodGreaterThanOrEqual,
    int? citizenIdPeriodLessThanOrEqual,
    int? citizenIdPeriodEquals,
    int? citizenIdPeriodNotEquals,
    bool? citizenIdPeriodSpecified,
    BuiltList<int>? citizenIdPeriodIn,
    BuiltList<int>? citizenIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': encodeQueryParameter(_serializers, idPeriodGreaterThan, const FullType(int)),
      if (idPeriodLessThan != null) r'id.lessThan': encodeQueryParameter(_serializers, idPeriodLessThan, const FullType(int)),
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': encodeQueryParameter(_serializers, idPeriodGreaterThanOrEqual, const FullType(int)),
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': encodeQueryParameter(_serializers, idPeriodLessThanOrEqual, const FullType(int)),
      if (idPeriodEquals != null) r'id.equals': encodeQueryParameter(_serializers, idPeriodEquals, const FullType(int)),
      if (idPeriodNotEquals != null) r'id.notEquals': encodeQueryParameter(_serializers, idPeriodNotEquals, const FullType(int)),
      if (idPeriodSpecified != null) r'id.specified': encodeQueryParameter(_serializers, idPeriodSpecified, const FullType(bool)),
      if (idPeriodIn != null) r'id.in': encodeCollectionQueryParameter<int>(_serializers, idPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (idPeriodNotIn != null) r'id.notIn': encodeCollectionQueryParameter<int>(_serializers, idPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (ratingScorePeriodGreaterThan != null) r'ratingScore.greaterThan': encodeQueryParameter(_serializers, ratingScorePeriodGreaterThan, const FullType(int)),
      if (ratingScorePeriodLessThan != null) r'ratingScore.lessThan': encodeQueryParameter(_serializers, ratingScorePeriodLessThan, const FullType(int)),
      if (ratingScorePeriodGreaterThanOrEqual != null) r'ratingScore.greaterThanOrEqual': encodeQueryParameter(_serializers, ratingScorePeriodGreaterThanOrEqual, const FullType(int)),
      if (ratingScorePeriodLessThanOrEqual != null) r'ratingScore.lessThanOrEqual': encodeQueryParameter(_serializers, ratingScorePeriodLessThanOrEqual, const FullType(int)),
      if (ratingScorePeriodEquals != null) r'ratingScore.equals': encodeQueryParameter(_serializers, ratingScorePeriodEquals, const FullType(int)),
      if (ratingScorePeriodNotEquals != null) r'ratingScore.notEquals': encodeQueryParameter(_serializers, ratingScorePeriodNotEquals, const FullType(int)),
      if (ratingScorePeriodSpecified != null) r'ratingScore.specified': encodeQueryParameter(_serializers, ratingScorePeriodSpecified, const FullType(bool)),
      if (ratingScorePeriodIn != null) r'ratingScore.in': encodeCollectionQueryParameter<int>(_serializers, ratingScorePeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (ratingScorePeriodNotIn != null) r'ratingScore.notIn': encodeCollectionQueryParameter<int>(_serializers, ratingScorePeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (responsivenessScorePeriodGreaterThan != null) r'responsivenessScore.greaterThan': encodeQueryParameter(_serializers, responsivenessScorePeriodGreaterThan, const FullType(int)),
      if (responsivenessScorePeriodLessThan != null) r'responsivenessScore.lessThan': encodeQueryParameter(_serializers, responsivenessScorePeriodLessThan, const FullType(int)),
      if (responsivenessScorePeriodGreaterThanOrEqual != null) r'responsivenessScore.greaterThanOrEqual': encodeQueryParameter(_serializers, responsivenessScorePeriodGreaterThanOrEqual, const FullType(int)),
      if (responsivenessScorePeriodLessThanOrEqual != null) r'responsivenessScore.lessThanOrEqual': encodeQueryParameter(_serializers, responsivenessScorePeriodLessThanOrEqual, const FullType(int)),
      if (responsivenessScorePeriodEquals != null) r'responsivenessScore.equals': encodeQueryParameter(_serializers, responsivenessScorePeriodEquals, const FullType(int)),
      if (responsivenessScorePeriodNotEquals != null) r'responsivenessScore.notEquals': encodeQueryParameter(_serializers, responsivenessScorePeriodNotEquals, const FullType(int)),
      if (responsivenessScorePeriodSpecified != null) r'responsivenessScore.specified': encodeQueryParameter(_serializers, responsivenessScorePeriodSpecified, const FullType(bool)),
      if (responsivenessScorePeriodIn != null) r'responsivenessScore.in': encodeCollectionQueryParameter<int>(_serializers, responsivenessScorePeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (responsivenessScorePeriodNotIn != null) r'responsivenessScore.notIn': encodeCollectionQueryParameter<int>(_serializers, responsivenessScorePeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (executionScorePeriodGreaterThan != null) r'executionScore.greaterThan': encodeQueryParameter(_serializers, executionScorePeriodGreaterThan, const FullType(int)),
      if (executionScorePeriodLessThan != null) r'executionScore.lessThan': encodeQueryParameter(_serializers, executionScorePeriodLessThan, const FullType(int)),
      if (executionScorePeriodGreaterThanOrEqual != null) r'executionScore.greaterThanOrEqual': encodeQueryParameter(_serializers, executionScorePeriodGreaterThanOrEqual, const FullType(int)),
      if (executionScorePeriodLessThanOrEqual != null) r'executionScore.lessThanOrEqual': encodeQueryParameter(_serializers, executionScorePeriodLessThanOrEqual, const FullType(int)),
      if (executionScorePeriodEquals != null) r'executionScore.equals': encodeQueryParameter(_serializers, executionScorePeriodEquals, const FullType(int)),
      if (executionScorePeriodNotEquals != null) r'executionScore.notEquals': encodeQueryParameter(_serializers, executionScorePeriodNotEquals, const FullType(int)),
      if (executionScorePeriodSpecified != null) r'executionScore.specified': encodeQueryParameter(_serializers, executionScorePeriodSpecified, const FullType(bool)),
      if (executionScorePeriodIn != null) r'executionScore.in': encodeCollectionQueryParameter<int>(_serializers, executionScorePeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (executionScorePeriodNotIn != null) r'executionScore.notIn': encodeCollectionQueryParameter<int>(_serializers, executionScorePeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': encodeQueryParameter(_serializers, createdDatePeriodGreaterThan, const FullType(DateTime)),
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': encodeQueryParameter(_serializers, createdDatePeriodLessThan, const FullType(DateTime)),
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodEquals != null) r'createdDate.equals': encodeQueryParameter(_serializers, createdDatePeriodEquals, const FullType(DateTime)),
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': encodeQueryParameter(_serializers, createdDatePeriodNotEquals, const FullType(DateTime)),
      if (createdDatePeriodSpecified != null) r'createdDate.specified': encodeQueryParameter(_serializers, createdDatePeriodSpecified, const FullType(bool)),
      if (createdDatePeriodIn != null) r'createdDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (wardTenureIdPeriodGreaterThan != null) r'wardTenureId.greaterThan': encodeQueryParameter(_serializers, wardTenureIdPeriodGreaterThan, const FullType(int)),
      if (wardTenureIdPeriodLessThan != null) r'wardTenureId.lessThan': encodeQueryParameter(_serializers, wardTenureIdPeriodLessThan, const FullType(int)),
      if (wardTenureIdPeriodGreaterThanOrEqual != null) r'wardTenureId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardTenureIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardTenureIdPeriodLessThanOrEqual != null) r'wardTenureId.lessThanOrEqual': encodeQueryParameter(_serializers, wardTenureIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardTenureIdPeriodEquals != null) r'wardTenureId.equals': encodeQueryParameter(_serializers, wardTenureIdPeriodEquals, const FullType(int)),
      if (wardTenureIdPeriodNotEquals != null) r'wardTenureId.notEquals': encodeQueryParameter(_serializers, wardTenureIdPeriodNotEquals, const FullType(int)),
      if (wardTenureIdPeriodSpecified != null) r'wardTenureId.specified': encodeQueryParameter(_serializers, wardTenureIdPeriodSpecified, const FullType(bool)),
      if (wardTenureIdPeriodIn != null) r'wardTenureId.in': encodeCollectionQueryParameter<int>(_serializers, wardTenureIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardTenureIdPeriodNotIn != null) r'wardTenureId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardTenureIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (citizenIdPeriodGreaterThan != null) r'citizenId.greaterThan': encodeQueryParameter(_serializers, citizenIdPeriodGreaterThan, const FullType(int)),
      if (citizenIdPeriodLessThan != null) r'citizenId.lessThan': encodeQueryParameter(_serializers, citizenIdPeriodLessThan, const FullType(int)),
      if (citizenIdPeriodGreaterThanOrEqual != null) r'citizenId.greaterThanOrEqual': encodeQueryParameter(_serializers, citizenIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (citizenIdPeriodLessThanOrEqual != null) r'citizenId.lessThanOrEqual': encodeQueryParameter(_serializers, citizenIdPeriodLessThanOrEqual, const FullType(int)),
      if (citizenIdPeriodEquals != null) r'citizenId.equals': encodeQueryParameter(_serializers, citizenIdPeriodEquals, const FullType(int)),
      if (citizenIdPeriodNotEquals != null) r'citizenId.notEquals': encodeQueryParameter(_serializers, citizenIdPeriodNotEquals, const FullType(int)),
      if (citizenIdPeriodSpecified != null) r'citizenId.specified': encodeQueryParameter(_serializers, citizenIdPeriodSpecified, const FullType(bool)),
      if (citizenIdPeriodIn != null) r'citizenId.in': encodeCollectionQueryParameter<int>(_serializers, citizenIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (citizenIdPeriodNotIn != null) r'citizenId.notIn': encodeCollectionQueryParameter<int>(_serializers, citizenIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

    BuiltList<WardMemberRatingDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(WardMemberRatingDTO)]),
      ) as BuiltList<WardMemberRatingDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<WardMemberRatingDTO>>(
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
    final _path = r'/api/ward-member-ratings/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WardMemberRatingDTO),
      ) as WardMemberRatingDTO;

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
    final _path = r'/api/ward-member-ratings/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(WardMemberRatingDTO);
      _bodyData = _serializers.serialize(wardMemberRatingDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WardMemberRatingDTO),
      ) as WardMemberRatingDTO;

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
    final _path = r'/api/ward-member-ratings/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(WardMemberRatingDTO);
      _bodyData = _serializers.serialize(wardMemberRatingDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WardMemberRatingDTO),
      ) as WardMemberRatingDTO;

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
