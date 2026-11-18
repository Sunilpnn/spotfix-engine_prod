//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/ticket_vote_dto.dart';

class TicketVoteResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const TicketVoteResourceApi(this._dio, this._serializers);

  /// countTicketVotes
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
  /// * [voteTypePeriodEquals] 
  /// * [voteTypePeriodNotEquals] 
  /// * [voteTypePeriodSpecified] 
  /// * [voteTypePeriodIn] 
  /// * [voteTypePeriodNotIn] 
  /// * [createdDatePeriodGreaterThan] 
  /// * [createdDatePeriodLessThan] 
  /// * [createdDatePeriodGreaterThanOrEqual] 
  /// * [createdDatePeriodLessThanOrEqual] 
  /// * [createdDatePeriodEquals] 
  /// * [createdDatePeriodNotEquals] 
  /// * [createdDatePeriodSpecified] 
  /// * [createdDatePeriodIn] 
  /// * [createdDatePeriodNotIn] 
  /// * [ticketIdPeriodGreaterThan] 
  /// * [ticketIdPeriodLessThan] 
  /// * [ticketIdPeriodGreaterThanOrEqual] 
  /// * [ticketIdPeriodLessThanOrEqual] 
  /// * [ticketIdPeriodEquals] 
  /// * [ticketIdPeriodNotEquals] 
  /// * [ticketIdPeriodSpecified] 
  /// * [ticketIdPeriodIn] 
  /// * [ticketIdPeriodNotIn] 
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
  Future<Response<int>> countTicketVotes({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? voteTypePeriodEquals,
    String? voteTypePeriodNotEquals,
    bool? voteTypePeriodSpecified,
    BuiltList<String>? voteTypePeriodIn,
    BuiltList<String>? voteTypePeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    BuiltList<DateTime>? createdDatePeriodIn,
    BuiltList<DateTime>? createdDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    BuiltList<int>? ticketIdPeriodIn,
    BuiltList<int>? ticketIdPeriodNotIn,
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
    final _path = r'/api/ticket-votes/count';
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
      if (voteTypePeriodEquals != null) r'voteType.equals': encodeQueryParameter(_serializers, voteTypePeriodEquals, const FullType(String)),
      if (voteTypePeriodNotEquals != null) r'voteType.notEquals': encodeQueryParameter(_serializers, voteTypePeriodNotEquals, const FullType(String)),
      if (voteTypePeriodSpecified != null) r'voteType.specified': encodeQueryParameter(_serializers, voteTypePeriodSpecified, const FullType(bool)),
      if (voteTypePeriodIn != null) r'voteType.in': encodeCollectionQueryParameter<String>(_serializers, voteTypePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (voteTypePeriodNotIn != null) r'voteType.notIn': encodeCollectionQueryParameter<String>(_serializers, voteTypePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': encodeQueryParameter(_serializers, createdDatePeriodGreaterThan, const FullType(DateTime)),
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': encodeQueryParameter(_serializers, createdDatePeriodLessThan, const FullType(DateTime)),
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodEquals != null) r'createdDate.equals': encodeQueryParameter(_serializers, createdDatePeriodEquals, const FullType(DateTime)),
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': encodeQueryParameter(_serializers, createdDatePeriodNotEquals, const FullType(DateTime)),
      if (createdDatePeriodSpecified != null) r'createdDate.specified': encodeQueryParameter(_serializers, createdDatePeriodSpecified, const FullType(bool)),
      if (createdDatePeriodIn != null) r'createdDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThan, const FullType(int)),
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': encodeQueryParameter(_serializers, ticketIdPeriodLessThan, const FullType(int)),
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodLessThanOrEqual, const FullType(int)),
      if (ticketIdPeriodEquals != null) r'ticketId.equals': encodeQueryParameter(_serializers, ticketIdPeriodEquals, const FullType(int)),
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': encodeQueryParameter(_serializers, ticketIdPeriodNotEquals, const FullType(int)),
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': encodeQueryParameter(_serializers, ticketIdPeriodSpecified, const FullType(bool)),
      if (ticketIdPeriodIn != null) r'ticketId.in': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

  /// createTicketVote
  /// 
  ///
  /// Parameters:
  /// * [ticketVoteDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [TicketVoteDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TicketVoteDTO>> createTicketVote({ 
    required TicketVoteDTO ticketVoteDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ticket-votes';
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
      const _type = FullType(TicketVoteDTO);
      _bodyData = _serializers.serialize(ticketVoteDTO, specifiedType: _type);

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

    TicketVoteDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(TicketVoteDTO),
      ) as TicketVoteDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TicketVoteDTO>(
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

  /// deleteTicketVote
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
  Future<Response<void>> deleteTicketVote({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ticket-votes/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

  /// getAllTicketVotes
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
  /// * [voteTypePeriodEquals] 
  /// * [voteTypePeriodNotEquals] 
  /// * [voteTypePeriodSpecified] 
  /// * [voteTypePeriodIn] 
  /// * [voteTypePeriodNotIn] 
  /// * [createdDatePeriodGreaterThan] 
  /// * [createdDatePeriodLessThan] 
  /// * [createdDatePeriodGreaterThanOrEqual] 
  /// * [createdDatePeriodLessThanOrEqual] 
  /// * [createdDatePeriodEquals] 
  /// * [createdDatePeriodNotEquals] 
  /// * [createdDatePeriodSpecified] 
  /// * [createdDatePeriodIn] 
  /// * [createdDatePeriodNotIn] 
  /// * [ticketIdPeriodGreaterThan] 
  /// * [ticketIdPeriodLessThan] 
  /// * [ticketIdPeriodGreaterThanOrEqual] 
  /// * [ticketIdPeriodLessThanOrEqual] 
  /// * [ticketIdPeriodEquals] 
  /// * [ticketIdPeriodNotEquals] 
  /// * [ticketIdPeriodSpecified] 
  /// * [ticketIdPeriodIn] 
  /// * [ticketIdPeriodNotIn] 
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<TicketVoteDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<TicketVoteDTO>>> getAllTicketVotes({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? voteTypePeriodEquals,
    String? voteTypePeriodNotEquals,
    bool? voteTypePeriodSpecified,
    BuiltList<String>? voteTypePeriodIn,
    BuiltList<String>? voteTypePeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    BuiltList<DateTime>? createdDatePeriodIn,
    BuiltList<DateTime>? createdDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    BuiltList<int>? ticketIdPeriodIn,
    BuiltList<int>? ticketIdPeriodNotIn,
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
    final _path = r'/api/ticket-votes';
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
      if (voteTypePeriodEquals != null) r'voteType.equals': encodeQueryParameter(_serializers, voteTypePeriodEquals, const FullType(String)),
      if (voteTypePeriodNotEquals != null) r'voteType.notEquals': encodeQueryParameter(_serializers, voteTypePeriodNotEquals, const FullType(String)),
      if (voteTypePeriodSpecified != null) r'voteType.specified': encodeQueryParameter(_serializers, voteTypePeriodSpecified, const FullType(bool)),
      if (voteTypePeriodIn != null) r'voteType.in': encodeCollectionQueryParameter<String>(_serializers, voteTypePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (voteTypePeriodNotIn != null) r'voteType.notIn': encodeCollectionQueryParameter<String>(_serializers, voteTypePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': encodeQueryParameter(_serializers, createdDatePeriodGreaterThan, const FullType(DateTime)),
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': encodeQueryParameter(_serializers, createdDatePeriodLessThan, const FullType(DateTime)),
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodEquals != null) r'createdDate.equals': encodeQueryParameter(_serializers, createdDatePeriodEquals, const FullType(DateTime)),
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': encodeQueryParameter(_serializers, createdDatePeriodNotEquals, const FullType(DateTime)),
      if (createdDatePeriodSpecified != null) r'createdDate.specified': encodeQueryParameter(_serializers, createdDatePeriodSpecified, const FullType(bool)),
      if (createdDatePeriodIn != null) r'createdDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThan, const FullType(int)),
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': encodeQueryParameter(_serializers, ticketIdPeriodLessThan, const FullType(int)),
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodLessThanOrEqual, const FullType(int)),
      if (ticketIdPeriodEquals != null) r'ticketId.equals': encodeQueryParameter(_serializers, ticketIdPeriodEquals, const FullType(int)),
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': encodeQueryParameter(_serializers, ticketIdPeriodNotEquals, const FullType(int)),
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': encodeQueryParameter(_serializers, ticketIdPeriodSpecified, const FullType(bool)),
      if (ticketIdPeriodIn != null) r'ticketId.in': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

    BuiltList<TicketVoteDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(TicketVoteDTO)]),
      ) as BuiltList<TicketVoteDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<TicketVoteDTO>>(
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

  /// getTicketVote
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
  /// Returns a [Future] containing a [Response] with a [TicketVoteDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TicketVoteDTO>> getTicketVote({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ticket-votes/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

    TicketVoteDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(TicketVoteDTO),
      ) as TicketVoteDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TicketVoteDTO>(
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

  /// partialUpdateTicketVote
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [ticketVoteDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [TicketVoteDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TicketVoteDTO>> partialUpdateTicketVote({ 
    required int id,
    required TicketVoteDTO ticketVoteDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ticket-votes/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(TicketVoteDTO);
      _bodyData = _serializers.serialize(ticketVoteDTO, specifiedType: _type);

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

    TicketVoteDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(TicketVoteDTO),
      ) as TicketVoteDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TicketVoteDTO>(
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

  /// updateTicketVote
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [ticketVoteDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [TicketVoteDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TicketVoteDTO>> updateTicketVote({ 
    required int id,
    required TicketVoteDTO ticketVoteDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ticket-votes/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(TicketVoteDTO);
      _bodyData = _serializers.serialize(ticketVoteDTO, specifiedType: _type);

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

    TicketVoteDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(TicketVoteDTO),
      ) as TicketVoteDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TicketVoteDTO>(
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
