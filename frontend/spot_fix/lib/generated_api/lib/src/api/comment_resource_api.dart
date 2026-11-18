//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/comment_dto.dart';

class CommentResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const CommentResourceApi(this._dio, this._serializers);

  /// countComments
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
  /// * [titlePeriodContains] 
  /// * [titlePeriodDoesNotContain] 
  /// * [titlePeriodEquals] 
  /// * [titlePeriodNotEquals] 
  /// * [titlePeriodSpecified] 
  /// * [titlePeriodIn] 
  /// * [titlePeriodNotIn] 
  /// * [createdDatePeriodGreaterThan] 
  /// * [createdDatePeriodLessThan] 
  /// * [createdDatePeriodGreaterThanOrEqual] 
  /// * [createdDatePeriodLessThanOrEqual] 
  /// * [createdDatePeriodEquals] 
  /// * [createdDatePeriodNotEquals] 
  /// * [createdDatePeriodSpecified] 
  /// * [createdDatePeriodIn] 
  /// * [createdDatePeriodNotIn] 
  /// * [updatedDatePeriodGreaterThan] 
  /// * [updatedDatePeriodLessThan] 
  /// * [updatedDatePeriodGreaterThanOrEqual] 
  /// * [updatedDatePeriodLessThanOrEqual] 
  /// * [updatedDatePeriodEquals] 
  /// * [updatedDatePeriodNotEquals] 
  /// * [updatedDatePeriodSpecified] 
  /// * [updatedDatePeriodIn] 
  /// * [updatedDatePeriodNotIn] 
  /// * [deletedPeriodEquals] 
  /// * [deletedPeriodNotEquals] 
  /// * [deletedPeriodSpecified] 
  /// * [deletedPeriodIn] 
  /// * [deletedPeriodNotIn] 
  /// * [deletedDatePeriodGreaterThan] 
  /// * [deletedDatePeriodLessThan] 
  /// * [deletedDatePeriodGreaterThanOrEqual] 
  /// * [deletedDatePeriodLessThanOrEqual] 
  /// * [deletedDatePeriodEquals] 
  /// * [deletedDatePeriodNotEquals] 
  /// * [deletedDatePeriodSpecified] 
  /// * [deletedDatePeriodIn] 
  /// * [deletedDatePeriodNotIn] 
  /// * [ticketIdPeriodGreaterThan] 
  /// * [ticketIdPeriodLessThan] 
  /// * [ticketIdPeriodGreaterThanOrEqual] 
  /// * [ticketIdPeriodLessThanOrEqual] 
  /// * [ticketIdPeriodEquals] 
  /// * [ticketIdPeriodNotEquals] 
  /// * [ticketIdPeriodSpecified] 
  /// * [ticketIdPeriodIn] 
  /// * [ticketIdPeriodNotIn] 
  /// * [wardProposalIdPeriodGreaterThan] 
  /// * [wardProposalIdPeriodLessThan] 
  /// * [wardProposalIdPeriodGreaterThanOrEqual] 
  /// * [wardProposalIdPeriodLessThanOrEqual] 
  /// * [wardProposalIdPeriodEquals] 
  /// * [wardProposalIdPeriodNotEquals] 
  /// * [wardProposalIdPeriodSpecified] 
  /// * [wardProposalIdPeriodIn] 
  /// * [wardProposalIdPeriodNotIn] 
  /// * [userIdPeriodGreaterThan] 
  /// * [userIdPeriodLessThan] 
  /// * [userIdPeriodGreaterThanOrEqual] 
  /// * [userIdPeriodLessThanOrEqual] 
  /// * [userIdPeriodEquals] 
  /// * [userIdPeriodNotEquals] 
  /// * [userIdPeriodSpecified] 
  /// * [userIdPeriodIn] 
  /// * [userIdPeriodNotIn] 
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
  Future<Response<int>> countComments({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? titlePeriodContains,
    String? titlePeriodDoesNotContain,
    String? titlePeriodEquals,
    String? titlePeriodNotEquals,
    bool? titlePeriodSpecified,
    BuiltList<String>? titlePeriodIn,
    BuiltList<String>? titlePeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    BuiltList<DateTime>? createdDatePeriodIn,
    BuiltList<DateTime>? createdDatePeriodNotIn,
    DateTime? updatedDatePeriodGreaterThan,
    DateTime? updatedDatePeriodLessThan,
    DateTime? updatedDatePeriodGreaterThanOrEqual,
    DateTime? updatedDatePeriodLessThanOrEqual,
    DateTime? updatedDatePeriodEquals,
    DateTime? updatedDatePeriodNotEquals,
    bool? updatedDatePeriodSpecified,
    BuiltList<DateTime>? updatedDatePeriodIn,
    BuiltList<DateTime>? updatedDatePeriodNotIn,
    bool? deletedPeriodEquals,
    bool? deletedPeriodNotEquals,
    bool? deletedPeriodSpecified,
    BuiltList<bool>? deletedPeriodIn,
    BuiltList<bool>? deletedPeriodNotIn,
    DateTime? deletedDatePeriodGreaterThan,
    DateTime? deletedDatePeriodLessThan,
    DateTime? deletedDatePeriodGreaterThanOrEqual,
    DateTime? deletedDatePeriodLessThanOrEqual,
    DateTime? deletedDatePeriodEquals,
    DateTime? deletedDatePeriodNotEquals,
    bool? deletedDatePeriodSpecified,
    BuiltList<DateTime>? deletedDatePeriodIn,
    BuiltList<DateTime>? deletedDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    BuiltList<int>? ticketIdPeriodIn,
    BuiltList<int>? ticketIdPeriodNotIn,
    int? wardProposalIdPeriodGreaterThan,
    int? wardProposalIdPeriodLessThan,
    int? wardProposalIdPeriodGreaterThanOrEqual,
    int? wardProposalIdPeriodLessThanOrEqual,
    int? wardProposalIdPeriodEquals,
    int? wardProposalIdPeriodNotEquals,
    bool? wardProposalIdPeriodSpecified,
    BuiltList<int>? wardProposalIdPeriodIn,
    BuiltList<int>? wardProposalIdPeriodNotIn,
    int? userIdPeriodGreaterThan,
    int? userIdPeriodLessThan,
    int? userIdPeriodGreaterThanOrEqual,
    int? userIdPeriodLessThanOrEqual,
    int? userIdPeriodEquals,
    int? userIdPeriodNotEquals,
    bool? userIdPeriodSpecified,
    BuiltList<int>? userIdPeriodIn,
    BuiltList<int>? userIdPeriodNotIn,
    bool? distinct,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/comments/count';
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
      if (titlePeriodContains != null) r'title.contains': encodeQueryParameter(_serializers, titlePeriodContains, const FullType(String)),
      if (titlePeriodDoesNotContain != null) r'title.doesNotContain': encodeQueryParameter(_serializers, titlePeriodDoesNotContain, const FullType(String)),
      if (titlePeriodEquals != null) r'title.equals': encodeQueryParameter(_serializers, titlePeriodEquals, const FullType(String)),
      if (titlePeriodNotEquals != null) r'title.notEquals': encodeQueryParameter(_serializers, titlePeriodNotEquals, const FullType(String)),
      if (titlePeriodSpecified != null) r'title.specified': encodeQueryParameter(_serializers, titlePeriodSpecified, const FullType(bool)),
      if (titlePeriodIn != null) r'title.in': encodeCollectionQueryParameter<String>(_serializers, titlePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (titlePeriodNotIn != null) r'title.notIn': encodeCollectionQueryParameter<String>(_serializers, titlePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': encodeQueryParameter(_serializers, createdDatePeriodGreaterThan, const FullType(DateTime)),
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': encodeQueryParameter(_serializers, createdDatePeriodLessThan, const FullType(DateTime)),
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodEquals != null) r'createdDate.equals': encodeQueryParameter(_serializers, createdDatePeriodEquals, const FullType(DateTime)),
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': encodeQueryParameter(_serializers, createdDatePeriodNotEquals, const FullType(DateTime)),
      if (createdDatePeriodSpecified != null) r'createdDate.specified': encodeQueryParameter(_serializers, createdDatePeriodSpecified, const FullType(bool)),
      if (createdDatePeriodIn != null) r'createdDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (updatedDatePeriodGreaterThan != null) r'updatedDate.greaterThan': encodeQueryParameter(_serializers, updatedDatePeriodGreaterThan, const FullType(DateTime)),
      if (updatedDatePeriodLessThan != null) r'updatedDate.lessThan': encodeQueryParameter(_serializers, updatedDatePeriodLessThan, const FullType(DateTime)),
      if (updatedDatePeriodGreaterThanOrEqual != null) r'updatedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, updatedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (updatedDatePeriodLessThanOrEqual != null) r'updatedDate.lessThanOrEqual': encodeQueryParameter(_serializers, updatedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (updatedDatePeriodEquals != null) r'updatedDate.equals': encodeQueryParameter(_serializers, updatedDatePeriodEquals, const FullType(DateTime)),
      if (updatedDatePeriodNotEquals != null) r'updatedDate.notEquals': encodeQueryParameter(_serializers, updatedDatePeriodNotEquals, const FullType(DateTime)),
      if (updatedDatePeriodSpecified != null) r'updatedDate.specified': encodeQueryParameter(_serializers, updatedDatePeriodSpecified, const FullType(bool)),
      if (updatedDatePeriodIn != null) r'updatedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, updatedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (updatedDatePeriodNotIn != null) r'updatedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, updatedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deletedPeriodEquals != null) r'deleted.equals': encodeQueryParameter(_serializers, deletedPeriodEquals, const FullType(bool)),
      if (deletedPeriodNotEquals != null) r'deleted.notEquals': encodeQueryParameter(_serializers, deletedPeriodNotEquals, const FullType(bool)),
      if (deletedPeriodSpecified != null) r'deleted.specified': encodeQueryParameter(_serializers, deletedPeriodSpecified, const FullType(bool)),
      if (deletedPeriodIn != null) r'deleted.in': encodeCollectionQueryParameter<bool>(_serializers, deletedPeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (deletedPeriodNotIn != null) r'deleted.notIn': encodeCollectionQueryParameter<bool>(_serializers, deletedPeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (deletedDatePeriodGreaterThan != null) r'deletedDate.greaterThan': encodeQueryParameter(_serializers, deletedDatePeriodGreaterThan, const FullType(DateTime)),
      if (deletedDatePeriodLessThan != null) r'deletedDate.lessThan': encodeQueryParameter(_serializers, deletedDatePeriodLessThan, const FullType(DateTime)),
      if (deletedDatePeriodGreaterThanOrEqual != null) r'deletedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, deletedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (deletedDatePeriodLessThanOrEqual != null) r'deletedDate.lessThanOrEqual': encodeQueryParameter(_serializers, deletedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (deletedDatePeriodEquals != null) r'deletedDate.equals': encodeQueryParameter(_serializers, deletedDatePeriodEquals, const FullType(DateTime)),
      if (deletedDatePeriodNotEquals != null) r'deletedDate.notEquals': encodeQueryParameter(_serializers, deletedDatePeriodNotEquals, const FullType(DateTime)),
      if (deletedDatePeriodSpecified != null) r'deletedDate.specified': encodeQueryParameter(_serializers, deletedDatePeriodSpecified, const FullType(bool)),
      if (deletedDatePeriodIn != null) r'deletedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, deletedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deletedDatePeriodNotIn != null) r'deletedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, deletedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThan, const FullType(int)),
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': encodeQueryParameter(_serializers, ticketIdPeriodLessThan, const FullType(int)),
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodLessThanOrEqual, const FullType(int)),
      if (ticketIdPeriodEquals != null) r'ticketId.equals': encodeQueryParameter(_serializers, ticketIdPeriodEquals, const FullType(int)),
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': encodeQueryParameter(_serializers, ticketIdPeriodNotEquals, const FullType(int)),
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': encodeQueryParameter(_serializers, ticketIdPeriodSpecified, const FullType(bool)),
      if (ticketIdPeriodIn != null) r'ticketId.in': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardProposalIdPeriodGreaterThan != null) r'wardProposalId.greaterThan': encodeQueryParameter(_serializers, wardProposalIdPeriodGreaterThan, const FullType(int)),
      if (wardProposalIdPeriodLessThan != null) r'wardProposalId.lessThan': encodeQueryParameter(_serializers, wardProposalIdPeriodLessThan, const FullType(int)),
      if (wardProposalIdPeriodGreaterThanOrEqual != null) r'wardProposalId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardProposalIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardProposalIdPeriodLessThanOrEqual != null) r'wardProposalId.lessThanOrEqual': encodeQueryParameter(_serializers, wardProposalIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardProposalIdPeriodEquals != null) r'wardProposalId.equals': encodeQueryParameter(_serializers, wardProposalIdPeriodEquals, const FullType(int)),
      if (wardProposalIdPeriodNotEquals != null) r'wardProposalId.notEquals': encodeQueryParameter(_serializers, wardProposalIdPeriodNotEquals, const FullType(int)),
      if (wardProposalIdPeriodSpecified != null) r'wardProposalId.specified': encodeQueryParameter(_serializers, wardProposalIdPeriodSpecified, const FullType(bool)),
      if (wardProposalIdPeriodIn != null) r'wardProposalId.in': encodeCollectionQueryParameter<int>(_serializers, wardProposalIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardProposalIdPeriodNotIn != null) r'wardProposalId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardProposalIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (userIdPeriodGreaterThan != null) r'userId.greaterThan': encodeQueryParameter(_serializers, userIdPeriodGreaterThan, const FullType(int)),
      if (userIdPeriodLessThan != null) r'userId.lessThan': encodeQueryParameter(_serializers, userIdPeriodLessThan, const FullType(int)),
      if (userIdPeriodGreaterThanOrEqual != null) r'userId.greaterThanOrEqual': encodeQueryParameter(_serializers, userIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (userIdPeriodLessThanOrEqual != null) r'userId.lessThanOrEqual': encodeQueryParameter(_serializers, userIdPeriodLessThanOrEqual, const FullType(int)),
      if (userIdPeriodEquals != null) r'userId.equals': encodeQueryParameter(_serializers, userIdPeriodEquals, const FullType(int)),
      if (userIdPeriodNotEquals != null) r'userId.notEquals': encodeQueryParameter(_serializers, userIdPeriodNotEquals, const FullType(int)),
      if (userIdPeriodSpecified != null) r'userId.specified': encodeQueryParameter(_serializers, userIdPeriodSpecified, const FullType(bool)),
      if (userIdPeriodIn != null) r'userId.in': encodeCollectionQueryParameter<int>(_serializers, userIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (userIdPeriodNotIn != null) r'userId.notIn': encodeCollectionQueryParameter<int>(_serializers, userIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

  /// createComment
  /// 
  ///
  /// Parameters:
  /// * [commentDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [CommentDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<CommentDTO>> createComment({ 
    required CommentDTO commentDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/comments';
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
      const _type = FullType(CommentDTO);
      _bodyData = _serializers.serialize(commentDTO, specifiedType: _type);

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

    CommentDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(CommentDTO),
      ) as CommentDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<CommentDTO>(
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

  /// deleteComment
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
  Future<Response<void>> deleteComment({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/comments/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

  /// getAllComments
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
  /// * [titlePeriodContains] 
  /// * [titlePeriodDoesNotContain] 
  /// * [titlePeriodEquals] 
  /// * [titlePeriodNotEquals] 
  /// * [titlePeriodSpecified] 
  /// * [titlePeriodIn] 
  /// * [titlePeriodNotIn] 
  /// * [createdDatePeriodGreaterThan] 
  /// * [createdDatePeriodLessThan] 
  /// * [createdDatePeriodGreaterThanOrEqual] 
  /// * [createdDatePeriodLessThanOrEqual] 
  /// * [createdDatePeriodEquals] 
  /// * [createdDatePeriodNotEquals] 
  /// * [createdDatePeriodSpecified] 
  /// * [createdDatePeriodIn] 
  /// * [createdDatePeriodNotIn] 
  /// * [updatedDatePeriodGreaterThan] 
  /// * [updatedDatePeriodLessThan] 
  /// * [updatedDatePeriodGreaterThanOrEqual] 
  /// * [updatedDatePeriodLessThanOrEqual] 
  /// * [updatedDatePeriodEquals] 
  /// * [updatedDatePeriodNotEquals] 
  /// * [updatedDatePeriodSpecified] 
  /// * [updatedDatePeriodIn] 
  /// * [updatedDatePeriodNotIn] 
  /// * [deletedPeriodEquals] 
  /// * [deletedPeriodNotEquals] 
  /// * [deletedPeriodSpecified] 
  /// * [deletedPeriodIn] 
  /// * [deletedPeriodNotIn] 
  /// * [deletedDatePeriodGreaterThan] 
  /// * [deletedDatePeriodLessThan] 
  /// * [deletedDatePeriodGreaterThanOrEqual] 
  /// * [deletedDatePeriodLessThanOrEqual] 
  /// * [deletedDatePeriodEquals] 
  /// * [deletedDatePeriodNotEquals] 
  /// * [deletedDatePeriodSpecified] 
  /// * [deletedDatePeriodIn] 
  /// * [deletedDatePeriodNotIn] 
  /// * [ticketIdPeriodGreaterThan] 
  /// * [ticketIdPeriodLessThan] 
  /// * [ticketIdPeriodGreaterThanOrEqual] 
  /// * [ticketIdPeriodLessThanOrEqual] 
  /// * [ticketIdPeriodEquals] 
  /// * [ticketIdPeriodNotEquals] 
  /// * [ticketIdPeriodSpecified] 
  /// * [ticketIdPeriodIn] 
  /// * [ticketIdPeriodNotIn] 
  /// * [wardProposalIdPeriodGreaterThan] 
  /// * [wardProposalIdPeriodLessThan] 
  /// * [wardProposalIdPeriodGreaterThanOrEqual] 
  /// * [wardProposalIdPeriodLessThanOrEqual] 
  /// * [wardProposalIdPeriodEquals] 
  /// * [wardProposalIdPeriodNotEquals] 
  /// * [wardProposalIdPeriodSpecified] 
  /// * [wardProposalIdPeriodIn] 
  /// * [wardProposalIdPeriodNotIn] 
  /// * [userIdPeriodGreaterThan] 
  /// * [userIdPeriodLessThan] 
  /// * [userIdPeriodGreaterThanOrEqual] 
  /// * [userIdPeriodLessThanOrEqual] 
  /// * [userIdPeriodEquals] 
  /// * [userIdPeriodNotEquals] 
  /// * [userIdPeriodSpecified] 
  /// * [userIdPeriodIn] 
  /// * [userIdPeriodNotIn] 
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<CommentDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<CommentDTO>>> getAllComments({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? titlePeriodContains,
    String? titlePeriodDoesNotContain,
    String? titlePeriodEquals,
    String? titlePeriodNotEquals,
    bool? titlePeriodSpecified,
    BuiltList<String>? titlePeriodIn,
    BuiltList<String>? titlePeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    BuiltList<DateTime>? createdDatePeriodIn,
    BuiltList<DateTime>? createdDatePeriodNotIn,
    DateTime? updatedDatePeriodGreaterThan,
    DateTime? updatedDatePeriodLessThan,
    DateTime? updatedDatePeriodGreaterThanOrEqual,
    DateTime? updatedDatePeriodLessThanOrEqual,
    DateTime? updatedDatePeriodEquals,
    DateTime? updatedDatePeriodNotEquals,
    bool? updatedDatePeriodSpecified,
    BuiltList<DateTime>? updatedDatePeriodIn,
    BuiltList<DateTime>? updatedDatePeriodNotIn,
    bool? deletedPeriodEquals,
    bool? deletedPeriodNotEquals,
    bool? deletedPeriodSpecified,
    BuiltList<bool>? deletedPeriodIn,
    BuiltList<bool>? deletedPeriodNotIn,
    DateTime? deletedDatePeriodGreaterThan,
    DateTime? deletedDatePeriodLessThan,
    DateTime? deletedDatePeriodGreaterThanOrEqual,
    DateTime? deletedDatePeriodLessThanOrEqual,
    DateTime? deletedDatePeriodEquals,
    DateTime? deletedDatePeriodNotEquals,
    bool? deletedDatePeriodSpecified,
    BuiltList<DateTime>? deletedDatePeriodIn,
    BuiltList<DateTime>? deletedDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    BuiltList<int>? ticketIdPeriodIn,
    BuiltList<int>? ticketIdPeriodNotIn,
    int? wardProposalIdPeriodGreaterThan,
    int? wardProposalIdPeriodLessThan,
    int? wardProposalIdPeriodGreaterThanOrEqual,
    int? wardProposalIdPeriodLessThanOrEqual,
    int? wardProposalIdPeriodEquals,
    int? wardProposalIdPeriodNotEquals,
    bool? wardProposalIdPeriodSpecified,
    BuiltList<int>? wardProposalIdPeriodIn,
    BuiltList<int>? wardProposalIdPeriodNotIn,
    int? userIdPeriodGreaterThan,
    int? userIdPeriodLessThan,
    int? userIdPeriodGreaterThanOrEqual,
    int? userIdPeriodLessThanOrEqual,
    int? userIdPeriodEquals,
    int? userIdPeriodNotEquals,
    bool? userIdPeriodSpecified,
    BuiltList<int>? userIdPeriodIn,
    BuiltList<int>? userIdPeriodNotIn,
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
    final _path = r'/api/comments';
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
      if (titlePeriodContains != null) r'title.contains': encodeQueryParameter(_serializers, titlePeriodContains, const FullType(String)),
      if (titlePeriodDoesNotContain != null) r'title.doesNotContain': encodeQueryParameter(_serializers, titlePeriodDoesNotContain, const FullType(String)),
      if (titlePeriodEquals != null) r'title.equals': encodeQueryParameter(_serializers, titlePeriodEquals, const FullType(String)),
      if (titlePeriodNotEquals != null) r'title.notEquals': encodeQueryParameter(_serializers, titlePeriodNotEquals, const FullType(String)),
      if (titlePeriodSpecified != null) r'title.specified': encodeQueryParameter(_serializers, titlePeriodSpecified, const FullType(bool)),
      if (titlePeriodIn != null) r'title.in': encodeCollectionQueryParameter<String>(_serializers, titlePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (titlePeriodNotIn != null) r'title.notIn': encodeCollectionQueryParameter<String>(_serializers, titlePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': encodeQueryParameter(_serializers, createdDatePeriodGreaterThan, const FullType(DateTime)),
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': encodeQueryParameter(_serializers, createdDatePeriodLessThan, const FullType(DateTime)),
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodEquals != null) r'createdDate.equals': encodeQueryParameter(_serializers, createdDatePeriodEquals, const FullType(DateTime)),
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': encodeQueryParameter(_serializers, createdDatePeriodNotEquals, const FullType(DateTime)),
      if (createdDatePeriodSpecified != null) r'createdDate.specified': encodeQueryParameter(_serializers, createdDatePeriodSpecified, const FullType(bool)),
      if (createdDatePeriodIn != null) r'createdDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (updatedDatePeriodGreaterThan != null) r'updatedDate.greaterThan': encodeQueryParameter(_serializers, updatedDatePeriodGreaterThan, const FullType(DateTime)),
      if (updatedDatePeriodLessThan != null) r'updatedDate.lessThan': encodeQueryParameter(_serializers, updatedDatePeriodLessThan, const FullType(DateTime)),
      if (updatedDatePeriodGreaterThanOrEqual != null) r'updatedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, updatedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (updatedDatePeriodLessThanOrEqual != null) r'updatedDate.lessThanOrEqual': encodeQueryParameter(_serializers, updatedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (updatedDatePeriodEquals != null) r'updatedDate.equals': encodeQueryParameter(_serializers, updatedDatePeriodEquals, const FullType(DateTime)),
      if (updatedDatePeriodNotEquals != null) r'updatedDate.notEquals': encodeQueryParameter(_serializers, updatedDatePeriodNotEquals, const FullType(DateTime)),
      if (updatedDatePeriodSpecified != null) r'updatedDate.specified': encodeQueryParameter(_serializers, updatedDatePeriodSpecified, const FullType(bool)),
      if (updatedDatePeriodIn != null) r'updatedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, updatedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (updatedDatePeriodNotIn != null) r'updatedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, updatedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deletedPeriodEquals != null) r'deleted.equals': encodeQueryParameter(_serializers, deletedPeriodEquals, const FullType(bool)),
      if (deletedPeriodNotEquals != null) r'deleted.notEquals': encodeQueryParameter(_serializers, deletedPeriodNotEquals, const FullType(bool)),
      if (deletedPeriodSpecified != null) r'deleted.specified': encodeQueryParameter(_serializers, deletedPeriodSpecified, const FullType(bool)),
      if (deletedPeriodIn != null) r'deleted.in': encodeCollectionQueryParameter<bool>(_serializers, deletedPeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (deletedPeriodNotIn != null) r'deleted.notIn': encodeCollectionQueryParameter<bool>(_serializers, deletedPeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (deletedDatePeriodGreaterThan != null) r'deletedDate.greaterThan': encodeQueryParameter(_serializers, deletedDatePeriodGreaterThan, const FullType(DateTime)),
      if (deletedDatePeriodLessThan != null) r'deletedDate.lessThan': encodeQueryParameter(_serializers, deletedDatePeriodLessThan, const FullType(DateTime)),
      if (deletedDatePeriodGreaterThanOrEqual != null) r'deletedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, deletedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (deletedDatePeriodLessThanOrEqual != null) r'deletedDate.lessThanOrEqual': encodeQueryParameter(_serializers, deletedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (deletedDatePeriodEquals != null) r'deletedDate.equals': encodeQueryParameter(_serializers, deletedDatePeriodEquals, const FullType(DateTime)),
      if (deletedDatePeriodNotEquals != null) r'deletedDate.notEquals': encodeQueryParameter(_serializers, deletedDatePeriodNotEquals, const FullType(DateTime)),
      if (deletedDatePeriodSpecified != null) r'deletedDate.specified': encodeQueryParameter(_serializers, deletedDatePeriodSpecified, const FullType(bool)),
      if (deletedDatePeriodIn != null) r'deletedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, deletedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deletedDatePeriodNotIn != null) r'deletedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, deletedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThan, const FullType(int)),
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': encodeQueryParameter(_serializers, ticketIdPeriodLessThan, const FullType(int)),
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodLessThanOrEqual, const FullType(int)),
      if (ticketIdPeriodEquals != null) r'ticketId.equals': encodeQueryParameter(_serializers, ticketIdPeriodEquals, const FullType(int)),
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': encodeQueryParameter(_serializers, ticketIdPeriodNotEquals, const FullType(int)),
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': encodeQueryParameter(_serializers, ticketIdPeriodSpecified, const FullType(bool)),
      if (ticketIdPeriodIn != null) r'ticketId.in': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardProposalIdPeriodGreaterThan != null) r'wardProposalId.greaterThan': encodeQueryParameter(_serializers, wardProposalIdPeriodGreaterThan, const FullType(int)),
      if (wardProposalIdPeriodLessThan != null) r'wardProposalId.lessThan': encodeQueryParameter(_serializers, wardProposalIdPeriodLessThan, const FullType(int)),
      if (wardProposalIdPeriodGreaterThanOrEqual != null) r'wardProposalId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardProposalIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardProposalIdPeriodLessThanOrEqual != null) r'wardProposalId.lessThanOrEqual': encodeQueryParameter(_serializers, wardProposalIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardProposalIdPeriodEquals != null) r'wardProposalId.equals': encodeQueryParameter(_serializers, wardProposalIdPeriodEquals, const FullType(int)),
      if (wardProposalIdPeriodNotEquals != null) r'wardProposalId.notEquals': encodeQueryParameter(_serializers, wardProposalIdPeriodNotEquals, const FullType(int)),
      if (wardProposalIdPeriodSpecified != null) r'wardProposalId.specified': encodeQueryParameter(_serializers, wardProposalIdPeriodSpecified, const FullType(bool)),
      if (wardProposalIdPeriodIn != null) r'wardProposalId.in': encodeCollectionQueryParameter<int>(_serializers, wardProposalIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardProposalIdPeriodNotIn != null) r'wardProposalId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardProposalIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (userIdPeriodGreaterThan != null) r'userId.greaterThan': encodeQueryParameter(_serializers, userIdPeriodGreaterThan, const FullType(int)),
      if (userIdPeriodLessThan != null) r'userId.lessThan': encodeQueryParameter(_serializers, userIdPeriodLessThan, const FullType(int)),
      if (userIdPeriodGreaterThanOrEqual != null) r'userId.greaterThanOrEqual': encodeQueryParameter(_serializers, userIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (userIdPeriodLessThanOrEqual != null) r'userId.lessThanOrEqual': encodeQueryParameter(_serializers, userIdPeriodLessThanOrEqual, const FullType(int)),
      if (userIdPeriodEquals != null) r'userId.equals': encodeQueryParameter(_serializers, userIdPeriodEquals, const FullType(int)),
      if (userIdPeriodNotEquals != null) r'userId.notEquals': encodeQueryParameter(_serializers, userIdPeriodNotEquals, const FullType(int)),
      if (userIdPeriodSpecified != null) r'userId.specified': encodeQueryParameter(_serializers, userIdPeriodSpecified, const FullType(bool)),
      if (userIdPeriodIn != null) r'userId.in': encodeCollectionQueryParameter<int>(_serializers, userIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (userIdPeriodNotIn != null) r'userId.notIn': encodeCollectionQueryParameter<int>(_serializers, userIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

    BuiltList<CommentDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(CommentDTO)]),
      ) as BuiltList<CommentDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<CommentDTO>>(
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

  /// getComment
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
  /// Returns a [Future] containing a [Response] with a [CommentDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<CommentDTO>> getComment({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/comments/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

    CommentDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(CommentDTO),
      ) as CommentDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<CommentDTO>(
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

  /// partialUpdateComment
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [commentDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [CommentDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<CommentDTO>> partialUpdateComment({ 
    required int id,
    required CommentDTO commentDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/comments/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(CommentDTO);
      _bodyData = _serializers.serialize(commentDTO, specifiedType: _type);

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

    CommentDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(CommentDTO),
      ) as CommentDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<CommentDTO>(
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

  /// updateComment
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [commentDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [CommentDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<CommentDTO>> updateComment({ 
    required int id,
    required CommentDTO commentDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/comments/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(CommentDTO);
      _bodyData = _serializers.serialize(commentDTO, specifiedType: _type);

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

    CommentDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(CommentDTO),
      ) as CommentDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<CommentDTO>(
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
