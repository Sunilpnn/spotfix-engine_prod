//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/ticket_vote_dto.dart';

class TicketVoteResourceApi {

  final Dio _dio;

  const TicketVoteResourceApi(this._dio);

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
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? voteTypePeriodEquals,
    String? voteTypePeriodNotEquals,
    bool? voteTypePeriodSpecified,
    List<String>? voteTypePeriodIn,
    List<String>? voteTypePeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    List<DateTime>? createdDatePeriodIn,
    List<DateTime>? createdDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    List<int>? ticketIdPeriodIn,
    List<int>? ticketIdPeriodNotIn,
    int? userIdPeriodGreaterThan,
    int? userIdPeriodLessThan,
    int? userIdPeriodGreaterThanOrEqual,
    int? userIdPeriodLessThanOrEqual,
    int? userIdPeriodEquals,
    int? userIdPeriodNotEquals,
    bool? userIdPeriodSpecified,
    List<int>? userIdPeriodIn,
    List<int>? userIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (voteTypePeriodEquals != null) r'voteType.equals': voteTypePeriodEquals,
      if (voteTypePeriodNotEquals != null) r'voteType.notEquals': voteTypePeriodNotEquals,
      if (voteTypePeriodSpecified != null) r'voteType.specified': voteTypePeriodSpecified,
      if (voteTypePeriodIn != null) r'voteType.in': voteTypePeriodIn,
      if (voteTypePeriodNotIn != null) r'voteType.notIn': voteTypePeriodNotIn,
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': createdDatePeriodGreaterThan,
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': createdDatePeriodLessThan,
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': createdDatePeriodGreaterThanOrEqual,
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': createdDatePeriodLessThanOrEqual,
      if (createdDatePeriodEquals != null) r'createdDate.equals': createdDatePeriodEquals,
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': createdDatePeriodNotEquals,
      if (createdDatePeriodSpecified != null) r'createdDate.specified': createdDatePeriodSpecified,
      if (createdDatePeriodIn != null) r'createdDate.in': createdDatePeriodIn,
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': createdDatePeriodNotIn,
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': ticketIdPeriodGreaterThan,
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': ticketIdPeriodLessThan,
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': ticketIdPeriodGreaterThanOrEqual,
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': ticketIdPeriodLessThanOrEqual,
      if (ticketIdPeriodEquals != null) r'ticketId.equals': ticketIdPeriodEquals,
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': ticketIdPeriodNotEquals,
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': ticketIdPeriodSpecified,
      if (ticketIdPeriodIn != null) r'ticketId.in': ticketIdPeriodIn,
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': ticketIdPeriodNotIn,
      if (userIdPeriodGreaterThan != null) r'userId.greaterThan': userIdPeriodGreaterThan,
      if (userIdPeriodLessThan != null) r'userId.lessThan': userIdPeriodLessThan,
      if (userIdPeriodGreaterThanOrEqual != null) r'userId.greaterThanOrEqual': userIdPeriodGreaterThanOrEqual,
      if (userIdPeriodLessThanOrEqual != null) r'userId.lessThanOrEqual': userIdPeriodLessThanOrEqual,
      if (userIdPeriodEquals != null) r'userId.equals': userIdPeriodEquals,
      if (userIdPeriodNotEquals != null) r'userId.notEquals': userIdPeriodNotEquals,
      if (userIdPeriodSpecified != null) r'userId.specified': userIdPeriodSpecified,
      if (userIdPeriodIn != null) r'userId.in': userIdPeriodIn,
      if (userIdPeriodNotIn != null) r'userId.notIn': userIdPeriodNotIn,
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
_bodyData=jsonEncode(ticketVoteDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TicketVoteDTO, TicketVoteDTO>(rawData, 'TicketVoteDTO', growable: true);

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
    final _path = r'/api/ticket-votes/{id}'.replaceAll('{' r'id' '}', id.toString());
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
  /// Returns a [Future] containing a [Response] with a [List<TicketVoteDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<TicketVoteDTO>>> getAllTicketVotes({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? voteTypePeriodEquals,
    String? voteTypePeriodNotEquals,
    bool? voteTypePeriodSpecified,
    List<String>? voteTypePeriodIn,
    List<String>? voteTypePeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    List<DateTime>? createdDatePeriodIn,
    List<DateTime>? createdDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    List<int>? ticketIdPeriodIn,
    List<int>? ticketIdPeriodNotIn,
    int? userIdPeriodGreaterThan,
    int? userIdPeriodLessThan,
    int? userIdPeriodGreaterThanOrEqual,
    int? userIdPeriodLessThanOrEqual,
    int? userIdPeriodEquals,
    int? userIdPeriodNotEquals,
    bool? userIdPeriodSpecified,
    List<int>? userIdPeriodIn,
    List<int>? userIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (voteTypePeriodEquals != null) r'voteType.equals': voteTypePeriodEquals,
      if (voteTypePeriodNotEquals != null) r'voteType.notEquals': voteTypePeriodNotEquals,
      if (voteTypePeriodSpecified != null) r'voteType.specified': voteTypePeriodSpecified,
      if (voteTypePeriodIn != null) r'voteType.in': voteTypePeriodIn,
      if (voteTypePeriodNotIn != null) r'voteType.notIn': voteTypePeriodNotIn,
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': createdDatePeriodGreaterThan,
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': createdDatePeriodLessThan,
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': createdDatePeriodGreaterThanOrEqual,
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': createdDatePeriodLessThanOrEqual,
      if (createdDatePeriodEquals != null) r'createdDate.equals': createdDatePeriodEquals,
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': createdDatePeriodNotEquals,
      if (createdDatePeriodSpecified != null) r'createdDate.specified': createdDatePeriodSpecified,
      if (createdDatePeriodIn != null) r'createdDate.in': createdDatePeriodIn,
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': createdDatePeriodNotIn,
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': ticketIdPeriodGreaterThan,
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': ticketIdPeriodLessThan,
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': ticketIdPeriodGreaterThanOrEqual,
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': ticketIdPeriodLessThanOrEqual,
      if (ticketIdPeriodEquals != null) r'ticketId.equals': ticketIdPeriodEquals,
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': ticketIdPeriodNotEquals,
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': ticketIdPeriodSpecified,
      if (ticketIdPeriodIn != null) r'ticketId.in': ticketIdPeriodIn,
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': ticketIdPeriodNotIn,
      if (userIdPeriodGreaterThan != null) r'userId.greaterThan': userIdPeriodGreaterThan,
      if (userIdPeriodLessThan != null) r'userId.lessThan': userIdPeriodLessThan,
      if (userIdPeriodGreaterThanOrEqual != null) r'userId.greaterThanOrEqual': userIdPeriodGreaterThanOrEqual,
      if (userIdPeriodLessThanOrEqual != null) r'userId.lessThanOrEqual': userIdPeriodLessThanOrEqual,
      if (userIdPeriodEquals != null) r'userId.equals': userIdPeriodEquals,
      if (userIdPeriodNotEquals != null) r'userId.notEquals': userIdPeriodNotEquals,
      if (userIdPeriodSpecified != null) r'userId.specified': userIdPeriodSpecified,
      if (userIdPeriodIn != null) r'userId.in': userIdPeriodIn,
      if (userIdPeriodNotIn != null) r'userId.notIn': userIdPeriodNotIn,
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

    List<TicketVoteDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<TicketVoteDTO>, TicketVoteDTO>(rawData, 'List<TicketVoteDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<TicketVoteDTO>>(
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
    final _path = r'/api/ticket-votes/{id}'.replaceAll('{' r'id' '}', id.toString());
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TicketVoteDTO, TicketVoteDTO>(rawData, 'TicketVoteDTO', growable: true);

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
    final _path = r'/api/ticket-votes/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(ticketVoteDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TicketVoteDTO, TicketVoteDTO>(rawData, 'TicketVoteDTO', growable: true);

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
    final _path = r'/api/ticket-votes/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(ticketVoteDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TicketVoteDTO, TicketVoteDTO>(rawData, 'TicketVoteDTO', growable: true);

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
