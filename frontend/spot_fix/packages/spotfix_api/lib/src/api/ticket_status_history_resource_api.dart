//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/ticket_status_history_dto.dart';

class TicketStatusHistoryResourceApi {

  final Dio _dio;

  const TicketStatusHistoryResourceApi(this._dio);

  /// countTicketStatusHistories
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
  /// * [oldStatusPeriodEquals] 
  /// * [oldStatusPeriodNotEquals] 
  /// * [oldStatusPeriodSpecified] 
  /// * [oldStatusPeriodIn] 
  /// * [oldStatusPeriodNotIn] 
  /// * [newStatusPeriodEquals] 
  /// * [newStatusPeriodNotEquals] 
  /// * [newStatusPeriodSpecified] 
  /// * [newStatusPeriodIn] 
  /// * [newStatusPeriodNotIn] 
  /// * [changedDatePeriodGreaterThan] 
  /// * [changedDatePeriodLessThan] 
  /// * [changedDatePeriodGreaterThanOrEqual] 
  /// * [changedDatePeriodLessThanOrEqual] 
  /// * [changedDatePeriodEquals] 
  /// * [changedDatePeriodNotEquals] 
  /// * [changedDatePeriodSpecified] 
  /// * [changedDatePeriodIn] 
  /// * [changedDatePeriodNotIn] 
  /// * [ticketIdPeriodGreaterThan] 
  /// * [ticketIdPeriodLessThan] 
  /// * [ticketIdPeriodGreaterThanOrEqual] 
  /// * [ticketIdPeriodLessThanOrEqual] 
  /// * [ticketIdPeriodEquals] 
  /// * [ticketIdPeriodNotEquals] 
  /// * [ticketIdPeriodSpecified] 
  /// * [ticketIdPeriodIn] 
  /// * [ticketIdPeriodNotIn] 
  /// * [changedByIdPeriodGreaterThan] 
  /// * [changedByIdPeriodLessThan] 
  /// * [changedByIdPeriodGreaterThanOrEqual] 
  /// * [changedByIdPeriodLessThanOrEqual] 
  /// * [changedByIdPeriodEquals] 
  /// * [changedByIdPeriodNotEquals] 
  /// * [changedByIdPeriodSpecified] 
  /// * [changedByIdPeriodIn] 
  /// * [changedByIdPeriodNotIn] 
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
  Future<Response<int>> countTicketStatusHistories({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? oldStatusPeriodEquals,
    String? oldStatusPeriodNotEquals,
    bool? oldStatusPeriodSpecified,
    List<String>? oldStatusPeriodIn,
    List<String>? oldStatusPeriodNotIn,
    String? newStatusPeriodEquals,
    String? newStatusPeriodNotEquals,
    bool? newStatusPeriodSpecified,
    List<String>? newStatusPeriodIn,
    List<String>? newStatusPeriodNotIn,
    DateTime? changedDatePeriodGreaterThan,
    DateTime? changedDatePeriodLessThan,
    DateTime? changedDatePeriodGreaterThanOrEqual,
    DateTime? changedDatePeriodLessThanOrEqual,
    DateTime? changedDatePeriodEquals,
    DateTime? changedDatePeriodNotEquals,
    bool? changedDatePeriodSpecified,
    List<DateTime>? changedDatePeriodIn,
    List<DateTime>? changedDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    List<int>? ticketIdPeriodIn,
    List<int>? ticketIdPeriodNotIn,
    int? changedByIdPeriodGreaterThan,
    int? changedByIdPeriodLessThan,
    int? changedByIdPeriodGreaterThanOrEqual,
    int? changedByIdPeriodLessThanOrEqual,
    int? changedByIdPeriodEquals,
    int? changedByIdPeriodNotEquals,
    bool? changedByIdPeriodSpecified,
    List<int>? changedByIdPeriodIn,
    List<int>? changedByIdPeriodNotIn,
    bool? distinct,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ticket-status-histories/count';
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
      if (oldStatusPeriodEquals != null) r'oldStatus.equals': oldStatusPeriodEquals,
      if (oldStatusPeriodNotEquals != null) r'oldStatus.notEquals': oldStatusPeriodNotEquals,
      if (oldStatusPeriodSpecified != null) r'oldStatus.specified': oldStatusPeriodSpecified,
      if (oldStatusPeriodIn != null) r'oldStatus.in': oldStatusPeriodIn,
      if (oldStatusPeriodNotIn != null) r'oldStatus.notIn': oldStatusPeriodNotIn,
      if (newStatusPeriodEquals != null) r'newStatus.equals': newStatusPeriodEquals,
      if (newStatusPeriodNotEquals != null) r'newStatus.notEquals': newStatusPeriodNotEquals,
      if (newStatusPeriodSpecified != null) r'newStatus.specified': newStatusPeriodSpecified,
      if (newStatusPeriodIn != null) r'newStatus.in': newStatusPeriodIn,
      if (newStatusPeriodNotIn != null) r'newStatus.notIn': newStatusPeriodNotIn,
      if (changedDatePeriodGreaterThan != null) r'changedDate.greaterThan': changedDatePeriodGreaterThan,
      if (changedDatePeriodLessThan != null) r'changedDate.lessThan': changedDatePeriodLessThan,
      if (changedDatePeriodGreaterThanOrEqual != null) r'changedDate.greaterThanOrEqual': changedDatePeriodGreaterThanOrEqual,
      if (changedDatePeriodLessThanOrEqual != null) r'changedDate.lessThanOrEqual': changedDatePeriodLessThanOrEqual,
      if (changedDatePeriodEquals != null) r'changedDate.equals': changedDatePeriodEquals,
      if (changedDatePeriodNotEquals != null) r'changedDate.notEquals': changedDatePeriodNotEquals,
      if (changedDatePeriodSpecified != null) r'changedDate.specified': changedDatePeriodSpecified,
      if (changedDatePeriodIn != null) r'changedDate.in': changedDatePeriodIn,
      if (changedDatePeriodNotIn != null) r'changedDate.notIn': changedDatePeriodNotIn,
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': ticketIdPeriodGreaterThan,
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': ticketIdPeriodLessThan,
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': ticketIdPeriodGreaterThanOrEqual,
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': ticketIdPeriodLessThanOrEqual,
      if (ticketIdPeriodEquals != null) r'ticketId.equals': ticketIdPeriodEquals,
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': ticketIdPeriodNotEquals,
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': ticketIdPeriodSpecified,
      if (ticketIdPeriodIn != null) r'ticketId.in': ticketIdPeriodIn,
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': ticketIdPeriodNotIn,
      if (changedByIdPeriodGreaterThan != null) r'changedById.greaterThan': changedByIdPeriodGreaterThan,
      if (changedByIdPeriodLessThan != null) r'changedById.lessThan': changedByIdPeriodLessThan,
      if (changedByIdPeriodGreaterThanOrEqual != null) r'changedById.greaterThanOrEqual': changedByIdPeriodGreaterThanOrEqual,
      if (changedByIdPeriodLessThanOrEqual != null) r'changedById.lessThanOrEqual': changedByIdPeriodLessThanOrEqual,
      if (changedByIdPeriodEquals != null) r'changedById.equals': changedByIdPeriodEquals,
      if (changedByIdPeriodNotEquals != null) r'changedById.notEquals': changedByIdPeriodNotEquals,
      if (changedByIdPeriodSpecified != null) r'changedById.specified': changedByIdPeriodSpecified,
      if (changedByIdPeriodIn != null) r'changedById.in': changedByIdPeriodIn,
      if (changedByIdPeriodNotIn != null) r'changedById.notIn': changedByIdPeriodNotIn,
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

  /// createTicketStatusHistory
  /// 
  ///
  /// Parameters:
  /// * [ticketStatusHistoryDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [TicketStatusHistoryDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TicketStatusHistoryDTO>> createTicketStatusHistory({ 
    required TicketStatusHistoryDTO ticketStatusHistoryDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ticket-status-histories';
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
_bodyData=jsonEncode(ticketStatusHistoryDTO);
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

    TicketStatusHistoryDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TicketStatusHistoryDTO, TicketStatusHistoryDTO>(rawData, 'TicketStatusHistoryDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TicketStatusHistoryDTO>(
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

  /// deleteTicketStatusHistory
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
  Future<Response<void>> deleteTicketStatusHistory({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ticket-status-histories/{id}'.replaceAll('{' r'id' '}', id.toString());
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

  /// getAllTicketStatusHistories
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
  /// * [oldStatusPeriodEquals] 
  /// * [oldStatusPeriodNotEquals] 
  /// * [oldStatusPeriodSpecified] 
  /// * [oldStatusPeriodIn] 
  /// * [oldStatusPeriodNotIn] 
  /// * [newStatusPeriodEquals] 
  /// * [newStatusPeriodNotEquals] 
  /// * [newStatusPeriodSpecified] 
  /// * [newStatusPeriodIn] 
  /// * [newStatusPeriodNotIn] 
  /// * [changedDatePeriodGreaterThan] 
  /// * [changedDatePeriodLessThan] 
  /// * [changedDatePeriodGreaterThanOrEqual] 
  /// * [changedDatePeriodLessThanOrEqual] 
  /// * [changedDatePeriodEquals] 
  /// * [changedDatePeriodNotEquals] 
  /// * [changedDatePeriodSpecified] 
  /// * [changedDatePeriodIn] 
  /// * [changedDatePeriodNotIn] 
  /// * [ticketIdPeriodGreaterThan] 
  /// * [ticketIdPeriodLessThan] 
  /// * [ticketIdPeriodGreaterThanOrEqual] 
  /// * [ticketIdPeriodLessThanOrEqual] 
  /// * [ticketIdPeriodEquals] 
  /// * [ticketIdPeriodNotEquals] 
  /// * [ticketIdPeriodSpecified] 
  /// * [ticketIdPeriodIn] 
  /// * [ticketIdPeriodNotIn] 
  /// * [changedByIdPeriodGreaterThan] 
  /// * [changedByIdPeriodLessThan] 
  /// * [changedByIdPeriodGreaterThanOrEqual] 
  /// * [changedByIdPeriodLessThanOrEqual] 
  /// * [changedByIdPeriodEquals] 
  /// * [changedByIdPeriodNotEquals] 
  /// * [changedByIdPeriodSpecified] 
  /// * [changedByIdPeriodIn] 
  /// * [changedByIdPeriodNotIn] 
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
  /// Returns a [Future] containing a [Response] with a [List<TicketStatusHistoryDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<TicketStatusHistoryDTO>>> getAllTicketStatusHistories({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? oldStatusPeriodEquals,
    String? oldStatusPeriodNotEquals,
    bool? oldStatusPeriodSpecified,
    List<String>? oldStatusPeriodIn,
    List<String>? oldStatusPeriodNotIn,
    String? newStatusPeriodEquals,
    String? newStatusPeriodNotEquals,
    bool? newStatusPeriodSpecified,
    List<String>? newStatusPeriodIn,
    List<String>? newStatusPeriodNotIn,
    DateTime? changedDatePeriodGreaterThan,
    DateTime? changedDatePeriodLessThan,
    DateTime? changedDatePeriodGreaterThanOrEqual,
    DateTime? changedDatePeriodLessThanOrEqual,
    DateTime? changedDatePeriodEquals,
    DateTime? changedDatePeriodNotEquals,
    bool? changedDatePeriodSpecified,
    List<DateTime>? changedDatePeriodIn,
    List<DateTime>? changedDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    List<int>? ticketIdPeriodIn,
    List<int>? ticketIdPeriodNotIn,
    int? changedByIdPeriodGreaterThan,
    int? changedByIdPeriodLessThan,
    int? changedByIdPeriodGreaterThanOrEqual,
    int? changedByIdPeriodLessThanOrEqual,
    int? changedByIdPeriodEquals,
    int? changedByIdPeriodNotEquals,
    bool? changedByIdPeriodSpecified,
    List<int>? changedByIdPeriodIn,
    List<int>? changedByIdPeriodNotIn,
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
    final _path = r'/api/ticket-status-histories';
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
      if (oldStatusPeriodEquals != null) r'oldStatus.equals': oldStatusPeriodEquals,
      if (oldStatusPeriodNotEquals != null) r'oldStatus.notEquals': oldStatusPeriodNotEquals,
      if (oldStatusPeriodSpecified != null) r'oldStatus.specified': oldStatusPeriodSpecified,
      if (oldStatusPeriodIn != null) r'oldStatus.in': oldStatusPeriodIn,
      if (oldStatusPeriodNotIn != null) r'oldStatus.notIn': oldStatusPeriodNotIn,
      if (newStatusPeriodEquals != null) r'newStatus.equals': newStatusPeriodEquals,
      if (newStatusPeriodNotEquals != null) r'newStatus.notEquals': newStatusPeriodNotEquals,
      if (newStatusPeriodSpecified != null) r'newStatus.specified': newStatusPeriodSpecified,
      if (newStatusPeriodIn != null) r'newStatus.in': newStatusPeriodIn,
      if (newStatusPeriodNotIn != null) r'newStatus.notIn': newStatusPeriodNotIn,
      if (changedDatePeriodGreaterThan != null) r'changedDate.greaterThan': changedDatePeriodGreaterThan,
      if (changedDatePeriodLessThan != null) r'changedDate.lessThan': changedDatePeriodLessThan,
      if (changedDatePeriodGreaterThanOrEqual != null) r'changedDate.greaterThanOrEqual': changedDatePeriodGreaterThanOrEqual,
      if (changedDatePeriodLessThanOrEqual != null) r'changedDate.lessThanOrEqual': changedDatePeriodLessThanOrEqual,
      if (changedDatePeriodEquals != null) r'changedDate.equals': changedDatePeriodEquals,
      if (changedDatePeriodNotEquals != null) r'changedDate.notEquals': changedDatePeriodNotEquals,
      if (changedDatePeriodSpecified != null) r'changedDate.specified': changedDatePeriodSpecified,
      if (changedDatePeriodIn != null) r'changedDate.in': changedDatePeriodIn,
      if (changedDatePeriodNotIn != null) r'changedDate.notIn': changedDatePeriodNotIn,
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': ticketIdPeriodGreaterThan,
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': ticketIdPeriodLessThan,
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': ticketIdPeriodGreaterThanOrEqual,
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': ticketIdPeriodLessThanOrEqual,
      if (ticketIdPeriodEquals != null) r'ticketId.equals': ticketIdPeriodEquals,
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': ticketIdPeriodNotEquals,
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': ticketIdPeriodSpecified,
      if (ticketIdPeriodIn != null) r'ticketId.in': ticketIdPeriodIn,
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': ticketIdPeriodNotIn,
      if (changedByIdPeriodGreaterThan != null) r'changedById.greaterThan': changedByIdPeriodGreaterThan,
      if (changedByIdPeriodLessThan != null) r'changedById.lessThan': changedByIdPeriodLessThan,
      if (changedByIdPeriodGreaterThanOrEqual != null) r'changedById.greaterThanOrEqual': changedByIdPeriodGreaterThanOrEqual,
      if (changedByIdPeriodLessThanOrEqual != null) r'changedById.lessThanOrEqual': changedByIdPeriodLessThanOrEqual,
      if (changedByIdPeriodEquals != null) r'changedById.equals': changedByIdPeriodEquals,
      if (changedByIdPeriodNotEquals != null) r'changedById.notEquals': changedByIdPeriodNotEquals,
      if (changedByIdPeriodSpecified != null) r'changedById.specified': changedByIdPeriodSpecified,
      if (changedByIdPeriodIn != null) r'changedById.in': changedByIdPeriodIn,
      if (changedByIdPeriodNotIn != null) r'changedById.notIn': changedByIdPeriodNotIn,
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

    List<TicketStatusHistoryDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<TicketStatusHistoryDTO>, TicketStatusHistoryDTO>(rawData, 'List<TicketStatusHistoryDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<TicketStatusHistoryDTO>>(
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

  /// getTicketStatusHistory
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
  /// Returns a [Future] containing a [Response] with a [TicketStatusHistoryDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TicketStatusHistoryDTO>> getTicketStatusHistory({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ticket-status-histories/{id}'.replaceAll('{' r'id' '}', id.toString());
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

    TicketStatusHistoryDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TicketStatusHistoryDTO, TicketStatusHistoryDTO>(rawData, 'TicketStatusHistoryDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TicketStatusHistoryDTO>(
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

  /// partialUpdateTicketStatusHistory
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [ticketStatusHistoryDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [TicketStatusHistoryDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TicketStatusHistoryDTO>> partialUpdateTicketStatusHistory({ 
    required int id,
    required TicketStatusHistoryDTO ticketStatusHistoryDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ticket-status-histories/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(ticketStatusHistoryDTO);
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

    TicketStatusHistoryDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TicketStatusHistoryDTO, TicketStatusHistoryDTO>(rawData, 'TicketStatusHistoryDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TicketStatusHistoryDTO>(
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

  /// updateTicketStatusHistory
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [ticketStatusHistoryDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [TicketStatusHistoryDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TicketStatusHistoryDTO>> updateTicketStatusHistory({ 
    required int id,
    required TicketStatusHistoryDTO ticketStatusHistoryDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ticket-status-histories/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(ticketStatusHistoryDTO);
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

    TicketStatusHistoryDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TicketStatusHistoryDTO, TicketStatusHistoryDTO>(rawData, 'TicketStatusHistoryDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TicketStatusHistoryDTO>(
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
