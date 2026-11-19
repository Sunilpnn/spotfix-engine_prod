//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/ticket_status_history_dto.dart';

class TicketStatusHistoryResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const TicketStatusHistoryResourceApi(this._dio, this._serializers);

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
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? oldStatusPeriodEquals,
    String? oldStatusPeriodNotEquals,
    bool? oldStatusPeriodSpecified,
    BuiltList<String>? oldStatusPeriodIn,
    BuiltList<String>? oldStatusPeriodNotIn,
    String? newStatusPeriodEquals,
    String? newStatusPeriodNotEquals,
    bool? newStatusPeriodSpecified,
    BuiltList<String>? newStatusPeriodIn,
    BuiltList<String>? newStatusPeriodNotIn,
    DateTime? changedDatePeriodGreaterThan,
    DateTime? changedDatePeriodLessThan,
    DateTime? changedDatePeriodGreaterThanOrEqual,
    DateTime? changedDatePeriodLessThanOrEqual,
    DateTime? changedDatePeriodEquals,
    DateTime? changedDatePeriodNotEquals,
    bool? changedDatePeriodSpecified,
    BuiltList<DateTime>? changedDatePeriodIn,
    BuiltList<DateTime>? changedDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    BuiltList<int>? ticketIdPeriodIn,
    BuiltList<int>? ticketIdPeriodNotIn,
    int? changedByIdPeriodGreaterThan,
    int? changedByIdPeriodLessThan,
    int? changedByIdPeriodGreaterThanOrEqual,
    int? changedByIdPeriodLessThanOrEqual,
    int? changedByIdPeriodEquals,
    int? changedByIdPeriodNotEquals,
    bool? changedByIdPeriodSpecified,
    BuiltList<int>? changedByIdPeriodIn,
    BuiltList<int>? changedByIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': encodeQueryParameter(_serializers, idPeriodGreaterThan, const FullType(int)),
      if (idPeriodLessThan != null) r'id.lessThan': encodeQueryParameter(_serializers, idPeriodLessThan, const FullType(int)),
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': encodeQueryParameter(_serializers, idPeriodGreaterThanOrEqual, const FullType(int)),
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': encodeQueryParameter(_serializers, idPeriodLessThanOrEqual, const FullType(int)),
      if (idPeriodEquals != null) r'id.equals': encodeQueryParameter(_serializers, idPeriodEquals, const FullType(int)),
      if (idPeriodNotEquals != null) r'id.notEquals': encodeQueryParameter(_serializers, idPeriodNotEquals, const FullType(int)),
      if (idPeriodSpecified != null) r'id.specified': encodeQueryParameter(_serializers, idPeriodSpecified, const FullType(bool)),
      if (idPeriodIn != null) r'id.in': encodeCollectionQueryParameter<int>(_serializers, idPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (idPeriodNotIn != null) r'id.notIn': encodeCollectionQueryParameter<int>(_serializers, idPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (oldStatusPeriodEquals != null) r'oldStatus.equals': encodeQueryParameter(_serializers, oldStatusPeriodEquals, const FullType(String)),
      if (oldStatusPeriodNotEquals != null) r'oldStatus.notEquals': encodeQueryParameter(_serializers, oldStatusPeriodNotEquals, const FullType(String)),
      if (oldStatusPeriodSpecified != null) r'oldStatus.specified': encodeQueryParameter(_serializers, oldStatusPeriodSpecified, const FullType(bool)),
      if (oldStatusPeriodIn != null) r'oldStatus.in': encodeCollectionQueryParameter<String>(_serializers, oldStatusPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (oldStatusPeriodNotIn != null) r'oldStatus.notIn': encodeCollectionQueryParameter<String>(_serializers, oldStatusPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (newStatusPeriodEquals != null) r'newStatus.equals': encodeQueryParameter(_serializers, newStatusPeriodEquals, const FullType(String)),
      if (newStatusPeriodNotEquals != null) r'newStatus.notEquals': encodeQueryParameter(_serializers, newStatusPeriodNotEquals, const FullType(String)),
      if (newStatusPeriodSpecified != null) r'newStatus.specified': encodeQueryParameter(_serializers, newStatusPeriodSpecified, const FullType(bool)),
      if (newStatusPeriodIn != null) r'newStatus.in': encodeCollectionQueryParameter<String>(_serializers, newStatusPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (newStatusPeriodNotIn != null) r'newStatus.notIn': encodeCollectionQueryParameter<String>(_serializers, newStatusPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (changedDatePeriodGreaterThan != null) r'changedDate.greaterThan': encodeQueryParameter(_serializers, changedDatePeriodGreaterThan, const FullType(DateTime)),
      if (changedDatePeriodLessThan != null) r'changedDate.lessThan': encodeQueryParameter(_serializers, changedDatePeriodLessThan, const FullType(DateTime)),
      if (changedDatePeriodGreaterThanOrEqual != null) r'changedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, changedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (changedDatePeriodLessThanOrEqual != null) r'changedDate.lessThanOrEqual': encodeQueryParameter(_serializers, changedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (changedDatePeriodEquals != null) r'changedDate.equals': encodeQueryParameter(_serializers, changedDatePeriodEquals, const FullType(DateTime)),
      if (changedDatePeriodNotEquals != null) r'changedDate.notEquals': encodeQueryParameter(_serializers, changedDatePeriodNotEquals, const FullType(DateTime)),
      if (changedDatePeriodSpecified != null) r'changedDate.specified': encodeQueryParameter(_serializers, changedDatePeriodSpecified, const FullType(bool)),
      if (changedDatePeriodIn != null) r'changedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, changedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (changedDatePeriodNotIn != null) r'changedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, changedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThan, const FullType(int)),
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': encodeQueryParameter(_serializers, ticketIdPeriodLessThan, const FullType(int)),
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodLessThanOrEqual, const FullType(int)),
      if (ticketIdPeriodEquals != null) r'ticketId.equals': encodeQueryParameter(_serializers, ticketIdPeriodEquals, const FullType(int)),
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': encodeQueryParameter(_serializers, ticketIdPeriodNotEquals, const FullType(int)),
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': encodeQueryParameter(_serializers, ticketIdPeriodSpecified, const FullType(bool)),
      if (ticketIdPeriodIn != null) r'ticketId.in': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (changedByIdPeriodGreaterThan != null) r'changedById.greaterThan': encodeQueryParameter(_serializers, changedByIdPeriodGreaterThan, const FullType(int)),
      if (changedByIdPeriodLessThan != null) r'changedById.lessThan': encodeQueryParameter(_serializers, changedByIdPeriodLessThan, const FullType(int)),
      if (changedByIdPeriodGreaterThanOrEqual != null) r'changedById.greaterThanOrEqual': encodeQueryParameter(_serializers, changedByIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (changedByIdPeriodLessThanOrEqual != null) r'changedById.lessThanOrEqual': encodeQueryParameter(_serializers, changedByIdPeriodLessThanOrEqual, const FullType(int)),
      if (changedByIdPeriodEquals != null) r'changedById.equals': encodeQueryParameter(_serializers, changedByIdPeriodEquals, const FullType(int)),
      if (changedByIdPeriodNotEquals != null) r'changedById.notEquals': encodeQueryParameter(_serializers, changedByIdPeriodNotEquals, const FullType(int)),
      if (changedByIdPeriodSpecified != null) r'changedById.specified': encodeQueryParameter(_serializers, changedByIdPeriodSpecified, const FullType(bool)),
      if (changedByIdPeriodIn != null) r'changedById.in': encodeCollectionQueryParameter<int>(_serializers, changedByIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (changedByIdPeriodNotIn != null) r'changedById.notIn': encodeCollectionQueryParameter<int>(_serializers, changedByIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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
      const _type = FullType(TicketStatusHistoryDTO);
      _bodyData = _serializers.serialize(ticketStatusHistoryDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(TicketStatusHistoryDTO),
      ) as TicketStatusHistoryDTO;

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
    final _path = r'/api/ticket-status-histories/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<TicketStatusHistoryDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<TicketStatusHistoryDTO>>> getAllTicketStatusHistories({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? oldStatusPeriodEquals,
    String? oldStatusPeriodNotEquals,
    bool? oldStatusPeriodSpecified,
    BuiltList<String>? oldStatusPeriodIn,
    BuiltList<String>? oldStatusPeriodNotIn,
    String? newStatusPeriodEquals,
    String? newStatusPeriodNotEquals,
    bool? newStatusPeriodSpecified,
    BuiltList<String>? newStatusPeriodIn,
    BuiltList<String>? newStatusPeriodNotIn,
    DateTime? changedDatePeriodGreaterThan,
    DateTime? changedDatePeriodLessThan,
    DateTime? changedDatePeriodGreaterThanOrEqual,
    DateTime? changedDatePeriodLessThanOrEqual,
    DateTime? changedDatePeriodEquals,
    DateTime? changedDatePeriodNotEquals,
    bool? changedDatePeriodSpecified,
    BuiltList<DateTime>? changedDatePeriodIn,
    BuiltList<DateTime>? changedDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    BuiltList<int>? ticketIdPeriodIn,
    BuiltList<int>? ticketIdPeriodNotIn,
    int? changedByIdPeriodGreaterThan,
    int? changedByIdPeriodLessThan,
    int? changedByIdPeriodGreaterThanOrEqual,
    int? changedByIdPeriodLessThanOrEqual,
    int? changedByIdPeriodEquals,
    int? changedByIdPeriodNotEquals,
    bool? changedByIdPeriodSpecified,
    BuiltList<int>? changedByIdPeriodIn,
    BuiltList<int>? changedByIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': encodeQueryParameter(_serializers, idPeriodGreaterThan, const FullType(int)),
      if (idPeriodLessThan != null) r'id.lessThan': encodeQueryParameter(_serializers, idPeriodLessThan, const FullType(int)),
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': encodeQueryParameter(_serializers, idPeriodGreaterThanOrEqual, const FullType(int)),
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': encodeQueryParameter(_serializers, idPeriodLessThanOrEqual, const FullType(int)),
      if (idPeriodEquals != null) r'id.equals': encodeQueryParameter(_serializers, idPeriodEquals, const FullType(int)),
      if (idPeriodNotEquals != null) r'id.notEquals': encodeQueryParameter(_serializers, idPeriodNotEquals, const FullType(int)),
      if (idPeriodSpecified != null) r'id.specified': encodeQueryParameter(_serializers, idPeriodSpecified, const FullType(bool)),
      if (idPeriodIn != null) r'id.in': encodeCollectionQueryParameter<int>(_serializers, idPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (idPeriodNotIn != null) r'id.notIn': encodeCollectionQueryParameter<int>(_serializers, idPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (oldStatusPeriodEquals != null) r'oldStatus.equals': encodeQueryParameter(_serializers, oldStatusPeriodEquals, const FullType(String)),
      if (oldStatusPeriodNotEquals != null) r'oldStatus.notEquals': encodeQueryParameter(_serializers, oldStatusPeriodNotEquals, const FullType(String)),
      if (oldStatusPeriodSpecified != null) r'oldStatus.specified': encodeQueryParameter(_serializers, oldStatusPeriodSpecified, const FullType(bool)),
      if (oldStatusPeriodIn != null) r'oldStatus.in': encodeCollectionQueryParameter<String>(_serializers, oldStatusPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (oldStatusPeriodNotIn != null) r'oldStatus.notIn': encodeCollectionQueryParameter<String>(_serializers, oldStatusPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (newStatusPeriodEquals != null) r'newStatus.equals': encodeQueryParameter(_serializers, newStatusPeriodEquals, const FullType(String)),
      if (newStatusPeriodNotEquals != null) r'newStatus.notEquals': encodeQueryParameter(_serializers, newStatusPeriodNotEquals, const FullType(String)),
      if (newStatusPeriodSpecified != null) r'newStatus.specified': encodeQueryParameter(_serializers, newStatusPeriodSpecified, const FullType(bool)),
      if (newStatusPeriodIn != null) r'newStatus.in': encodeCollectionQueryParameter<String>(_serializers, newStatusPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (newStatusPeriodNotIn != null) r'newStatus.notIn': encodeCollectionQueryParameter<String>(_serializers, newStatusPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (changedDatePeriodGreaterThan != null) r'changedDate.greaterThan': encodeQueryParameter(_serializers, changedDatePeriodGreaterThan, const FullType(DateTime)),
      if (changedDatePeriodLessThan != null) r'changedDate.lessThan': encodeQueryParameter(_serializers, changedDatePeriodLessThan, const FullType(DateTime)),
      if (changedDatePeriodGreaterThanOrEqual != null) r'changedDate.greaterThanOrEqual': encodeQueryParameter(_serializers, changedDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (changedDatePeriodLessThanOrEqual != null) r'changedDate.lessThanOrEqual': encodeQueryParameter(_serializers, changedDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (changedDatePeriodEquals != null) r'changedDate.equals': encodeQueryParameter(_serializers, changedDatePeriodEquals, const FullType(DateTime)),
      if (changedDatePeriodNotEquals != null) r'changedDate.notEquals': encodeQueryParameter(_serializers, changedDatePeriodNotEquals, const FullType(DateTime)),
      if (changedDatePeriodSpecified != null) r'changedDate.specified': encodeQueryParameter(_serializers, changedDatePeriodSpecified, const FullType(bool)),
      if (changedDatePeriodIn != null) r'changedDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, changedDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (changedDatePeriodNotIn != null) r'changedDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, changedDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThan, const FullType(int)),
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': encodeQueryParameter(_serializers, ticketIdPeriodLessThan, const FullType(int)),
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': encodeQueryParameter(_serializers, ticketIdPeriodLessThanOrEqual, const FullType(int)),
      if (ticketIdPeriodEquals != null) r'ticketId.equals': encodeQueryParameter(_serializers, ticketIdPeriodEquals, const FullType(int)),
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': encodeQueryParameter(_serializers, ticketIdPeriodNotEquals, const FullType(int)),
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': encodeQueryParameter(_serializers, ticketIdPeriodSpecified, const FullType(bool)),
      if (ticketIdPeriodIn != null) r'ticketId.in': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': encodeCollectionQueryParameter<int>(_serializers, ticketIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (changedByIdPeriodGreaterThan != null) r'changedById.greaterThan': encodeQueryParameter(_serializers, changedByIdPeriodGreaterThan, const FullType(int)),
      if (changedByIdPeriodLessThan != null) r'changedById.lessThan': encodeQueryParameter(_serializers, changedByIdPeriodLessThan, const FullType(int)),
      if (changedByIdPeriodGreaterThanOrEqual != null) r'changedById.greaterThanOrEqual': encodeQueryParameter(_serializers, changedByIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (changedByIdPeriodLessThanOrEqual != null) r'changedById.lessThanOrEqual': encodeQueryParameter(_serializers, changedByIdPeriodLessThanOrEqual, const FullType(int)),
      if (changedByIdPeriodEquals != null) r'changedById.equals': encodeQueryParameter(_serializers, changedByIdPeriodEquals, const FullType(int)),
      if (changedByIdPeriodNotEquals != null) r'changedById.notEquals': encodeQueryParameter(_serializers, changedByIdPeriodNotEquals, const FullType(int)),
      if (changedByIdPeriodSpecified != null) r'changedById.specified': encodeQueryParameter(_serializers, changedByIdPeriodSpecified, const FullType(bool)),
      if (changedByIdPeriodIn != null) r'changedById.in': encodeCollectionQueryParameter<int>(_serializers, changedByIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (changedByIdPeriodNotIn != null) r'changedById.notIn': encodeCollectionQueryParameter<int>(_serializers, changedByIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

    BuiltList<TicketStatusHistoryDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(TicketStatusHistoryDTO)]),
      ) as BuiltList<TicketStatusHistoryDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<TicketStatusHistoryDTO>>(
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
    final _path = r'/api/ticket-status-histories/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(TicketStatusHistoryDTO),
      ) as TicketStatusHistoryDTO;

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
    final _path = r'/api/ticket-status-histories/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(TicketStatusHistoryDTO);
      _bodyData = _serializers.serialize(ticketStatusHistoryDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(TicketStatusHistoryDTO),
      ) as TicketStatusHistoryDTO;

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
    final _path = r'/api/ticket-status-histories/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(TicketStatusHistoryDTO);
      _bodyData = _serializers.serialize(ticketStatusHistoryDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(TicketStatusHistoryDTO),
      ) as TicketStatusHistoryDTO;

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
