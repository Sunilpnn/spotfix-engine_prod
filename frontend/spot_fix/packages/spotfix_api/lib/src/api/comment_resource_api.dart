//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/comment_dto.dart';

class CommentResourceApi {

  final Dio _dio;

  const CommentResourceApi(this._dio);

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
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? titlePeriodContains,
    String? titlePeriodDoesNotContain,
    String? titlePeriodEquals,
    String? titlePeriodNotEquals,
    bool? titlePeriodSpecified,
    List<String>? titlePeriodIn,
    List<String>? titlePeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    List<DateTime>? createdDatePeriodIn,
    List<DateTime>? createdDatePeriodNotIn,
    DateTime? updatedDatePeriodGreaterThan,
    DateTime? updatedDatePeriodLessThan,
    DateTime? updatedDatePeriodGreaterThanOrEqual,
    DateTime? updatedDatePeriodLessThanOrEqual,
    DateTime? updatedDatePeriodEquals,
    DateTime? updatedDatePeriodNotEquals,
    bool? updatedDatePeriodSpecified,
    List<DateTime>? updatedDatePeriodIn,
    List<DateTime>? updatedDatePeriodNotIn,
    bool? deletedPeriodEquals,
    bool? deletedPeriodNotEquals,
    bool? deletedPeriodSpecified,
    List<bool>? deletedPeriodIn,
    List<bool>? deletedPeriodNotIn,
    DateTime? deletedDatePeriodGreaterThan,
    DateTime? deletedDatePeriodLessThan,
    DateTime? deletedDatePeriodGreaterThanOrEqual,
    DateTime? deletedDatePeriodLessThanOrEqual,
    DateTime? deletedDatePeriodEquals,
    DateTime? deletedDatePeriodNotEquals,
    bool? deletedDatePeriodSpecified,
    List<DateTime>? deletedDatePeriodIn,
    List<DateTime>? deletedDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    List<int>? ticketIdPeriodIn,
    List<int>? ticketIdPeriodNotIn,
    int? wardProposalIdPeriodGreaterThan,
    int? wardProposalIdPeriodLessThan,
    int? wardProposalIdPeriodGreaterThanOrEqual,
    int? wardProposalIdPeriodLessThanOrEqual,
    int? wardProposalIdPeriodEquals,
    int? wardProposalIdPeriodNotEquals,
    bool? wardProposalIdPeriodSpecified,
    List<int>? wardProposalIdPeriodIn,
    List<int>? wardProposalIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (titlePeriodContains != null) r'title.contains': titlePeriodContains,
      if (titlePeriodDoesNotContain != null) r'title.doesNotContain': titlePeriodDoesNotContain,
      if (titlePeriodEquals != null) r'title.equals': titlePeriodEquals,
      if (titlePeriodNotEquals != null) r'title.notEquals': titlePeriodNotEquals,
      if (titlePeriodSpecified != null) r'title.specified': titlePeriodSpecified,
      if (titlePeriodIn != null) r'title.in': titlePeriodIn,
      if (titlePeriodNotIn != null) r'title.notIn': titlePeriodNotIn,
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': createdDatePeriodGreaterThan,
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': createdDatePeriodLessThan,
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': createdDatePeriodGreaterThanOrEqual,
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': createdDatePeriodLessThanOrEqual,
      if (createdDatePeriodEquals != null) r'createdDate.equals': createdDatePeriodEquals,
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': createdDatePeriodNotEquals,
      if (createdDatePeriodSpecified != null) r'createdDate.specified': createdDatePeriodSpecified,
      if (createdDatePeriodIn != null) r'createdDate.in': createdDatePeriodIn,
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': createdDatePeriodNotIn,
      if (updatedDatePeriodGreaterThan != null) r'updatedDate.greaterThan': updatedDatePeriodGreaterThan,
      if (updatedDatePeriodLessThan != null) r'updatedDate.lessThan': updatedDatePeriodLessThan,
      if (updatedDatePeriodGreaterThanOrEqual != null) r'updatedDate.greaterThanOrEqual': updatedDatePeriodGreaterThanOrEqual,
      if (updatedDatePeriodLessThanOrEqual != null) r'updatedDate.lessThanOrEqual': updatedDatePeriodLessThanOrEqual,
      if (updatedDatePeriodEquals != null) r'updatedDate.equals': updatedDatePeriodEquals,
      if (updatedDatePeriodNotEquals != null) r'updatedDate.notEquals': updatedDatePeriodNotEquals,
      if (updatedDatePeriodSpecified != null) r'updatedDate.specified': updatedDatePeriodSpecified,
      if (updatedDatePeriodIn != null) r'updatedDate.in': updatedDatePeriodIn,
      if (updatedDatePeriodNotIn != null) r'updatedDate.notIn': updatedDatePeriodNotIn,
      if (deletedPeriodEquals != null) r'deleted.equals': deletedPeriodEquals,
      if (deletedPeriodNotEquals != null) r'deleted.notEquals': deletedPeriodNotEquals,
      if (deletedPeriodSpecified != null) r'deleted.specified': deletedPeriodSpecified,
      if (deletedPeriodIn != null) r'deleted.in': deletedPeriodIn,
      if (deletedPeriodNotIn != null) r'deleted.notIn': deletedPeriodNotIn,
      if (deletedDatePeriodGreaterThan != null) r'deletedDate.greaterThan': deletedDatePeriodGreaterThan,
      if (deletedDatePeriodLessThan != null) r'deletedDate.lessThan': deletedDatePeriodLessThan,
      if (deletedDatePeriodGreaterThanOrEqual != null) r'deletedDate.greaterThanOrEqual': deletedDatePeriodGreaterThanOrEqual,
      if (deletedDatePeriodLessThanOrEqual != null) r'deletedDate.lessThanOrEqual': deletedDatePeriodLessThanOrEqual,
      if (deletedDatePeriodEquals != null) r'deletedDate.equals': deletedDatePeriodEquals,
      if (deletedDatePeriodNotEquals != null) r'deletedDate.notEquals': deletedDatePeriodNotEquals,
      if (deletedDatePeriodSpecified != null) r'deletedDate.specified': deletedDatePeriodSpecified,
      if (deletedDatePeriodIn != null) r'deletedDate.in': deletedDatePeriodIn,
      if (deletedDatePeriodNotIn != null) r'deletedDate.notIn': deletedDatePeriodNotIn,
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': ticketIdPeriodGreaterThan,
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': ticketIdPeriodLessThan,
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': ticketIdPeriodGreaterThanOrEqual,
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': ticketIdPeriodLessThanOrEqual,
      if (ticketIdPeriodEquals != null) r'ticketId.equals': ticketIdPeriodEquals,
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': ticketIdPeriodNotEquals,
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': ticketIdPeriodSpecified,
      if (ticketIdPeriodIn != null) r'ticketId.in': ticketIdPeriodIn,
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': ticketIdPeriodNotIn,
      if (wardProposalIdPeriodGreaterThan != null) r'wardProposalId.greaterThan': wardProposalIdPeriodGreaterThan,
      if (wardProposalIdPeriodLessThan != null) r'wardProposalId.lessThan': wardProposalIdPeriodLessThan,
      if (wardProposalIdPeriodGreaterThanOrEqual != null) r'wardProposalId.greaterThanOrEqual': wardProposalIdPeriodGreaterThanOrEqual,
      if (wardProposalIdPeriodLessThanOrEqual != null) r'wardProposalId.lessThanOrEqual': wardProposalIdPeriodLessThanOrEqual,
      if (wardProposalIdPeriodEquals != null) r'wardProposalId.equals': wardProposalIdPeriodEquals,
      if (wardProposalIdPeriodNotEquals != null) r'wardProposalId.notEquals': wardProposalIdPeriodNotEquals,
      if (wardProposalIdPeriodSpecified != null) r'wardProposalId.specified': wardProposalIdPeriodSpecified,
      if (wardProposalIdPeriodIn != null) r'wardProposalId.in': wardProposalIdPeriodIn,
      if (wardProposalIdPeriodNotIn != null) r'wardProposalId.notIn': wardProposalIdPeriodNotIn,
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
_bodyData=jsonEncode(commentDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<CommentDTO, CommentDTO>(rawData, 'CommentDTO', growable: true);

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
    final _path = r'/api/comments/{id}'.replaceAll('{' r'id' '}', id.toString());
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
  /// Returns a [Future] containing a [Response] with a [List<CommentDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<CommentDTO>>> getAllComments({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? titlePeriodContains,
    String? titlePeriodDoesNotContain,
    String? titlePeriodEquals,
    String? titlePeriodNotEquals,
    bool? titlePeriodSpecified,
    List<String>? titlePeriodIn,
    List<String>? titlePeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    List<DateTime>? createdDatePeriodIn,
    List<DateTime>? createdDatePeriodNotIn,
    DateTime? updatedDatePeriodGreaterThan,
    DateTime? updatedDatePeriodLessThan,
    DateTime? updatedDatePeriodGreaterThanOrEqual,
    DateTime? updatedDatePeriodLessThanOrEqual,
    DateTime? updatedDatePeriodEquals,
    DateTime? updatedDatePeriodNotEquals,
    bool? updatedDatePeriodSpecified,
    List<DateTime>? updatedDatePeriodIn,
    List<DateTime>? updatedDatePeriodNotIn,
    bool? deletedPeriodEquals,
    bool? deletedPeriodNotEquals,
    bool? deletedPeriodSpecified,
    List<bool>? deletedPeriodIn,
    List<bool>? deletedPeriodNotIn,
    DateTime? deletedDatePeriodGreaterThan,
    DateTime? deletedDatePeriodLessThan,
    DateTime? deletedDatePeriodGreaterThanOrEqual,
    DateTime? deletedDatePeriodLessThanOrEqual,
    DateTime? deletedDatePeriodEquals,
    DateTime? deletedDatePeriodNotEquals,
    bool? deletedDatePeriodSpecified,
    List<DateTime>? deletedDatePeriodIn,
    List<DateTime>? deletedDatePeriodNotIn,
    int? ticketIdPeriodGreaterThan,
    int? ticketIdPeriodLessThan,
    int? ticketIdPeriodGreaterThanOrEqual,
    int? ticketIdPeriodLessThanOrEqual,
    int? ticketIdPeriodEquals,
    int? ticketIdPeriodNotEquals,
    bool? ticketIdPeriodSpecified,
    List<int>? ticketIdPeriodIn,
    List<int>? ticketIdPeriodNotIn,
    int? wardProposalIdPeriodGreaterThan,
    int? wardProposalIdPeriodLessThan,
    int? wardProposalIdPeriodGreaterThanOrEqual,
    int? wardProposalIdPeriodLessThanOrEqual,
    int? wardProposalIdPeriodEquals,
    int? wardProposalIdPeriodNotEquals,
    bool? wardProposalIdPeriodSpecified,
    List<int>? wardProposalIdPeriodIn,
    List<int>? wardProposalIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (titlePeriodContains != null) r'title.contains': titlePeriodContains,
      if (titlePeriodDoesNotContain != null) r'title.doesNotContain': titlePeriodDoesNotContain,
      if (titlePeriodEquals != null) r'title.equals': titlePeriodEquals,
      if (titlePeriodNotEquals != null) r'title.notEquals': titlePeriodNotEquals,
      if (titlePeriodSpecified != null) r'title.specified': titlePeriodSpecified,
      if (titlePeriodIn != null) r'title.in': titlePeriodIn,
      if (titlePeriodNotIn != null) r'title.notIn': titlePeriodNotIn,
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': createdDatePeriodGreaterThan,
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': createdDatePeriodLessThan,
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': createdDatePeriodGreaterThanOrEqual,
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': createdDatePeriodLessThanOrEqual,
      if (createdDatePeriodEquals != null) r'createdDate.equals': createdDatePeriodEquals,
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': createdDatePeriodNotEquals,
      if (createdDatePeriodSpecified != null) r'createdDate.specified': createdDatePeriodSpecified,
      if (createdDatePeriodIn != null) r'createdDate.in': createdDatePeriodIn,
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': createdDatePeriodNotIn,
      if (updatedDatePeriodGreaterThan != null) r'updatedDate.greaterThan': updatedDatePeriodGreaterThan,
      if (updatedDatePeriodLessThan != null) r'updatedDate.lessThan': updatedDatePeriodLessThan,
      if (updatedDatePeriodGreaterThanOrEqual != null) r'updatedDate.greaterThanOrEqual': updatedDatePeriodGreaterThanOrEqual,
      if (updatedDatePeriodLessThanOrEqual != null) r'updatedDate.lessThanOrEqual': updatedDatePeriodLessThanOrEqual,
      if (updatedDatePeriodEquals != null) r'updatedDate.equals': updatedDatePeriodEquals,
      if (updatedDatePeriodNotEquals != null) r'updatedDate.notEquals': updatedDatePeriodNotEquals,
      if (updatedDatePeriodSpecified != null) r'updatedDate.specified': updatedDatePeriodSpecified,
      if (updatedDatePeriodIn != null) r'updatedDate.in': updatedDatePeriodIn,
      if (updatedDatePeriodNotIn != null) r'updatedDate.notIn': updatedDatePeriodNotIn,
      if (deletedPeriodEquals != null) r'deleted.equals': deletedPeriodEquals,
      if (deletedPeriodNotEquals != null) r'deleted.notEquals': deletedPeriodNotEquals,
      if (deletedPeriodSpecified != null) r'deleted.specified': deletedPeriodSpecified,
      if (deletedPeriodIn != null) r'deleted.in': deletedPeriodIn,
      if (deletedPeriodNotIn != null) r'deleted.notIn': deletedPeriodNotIn,
      if (deletedDatePeriodGreaterThan != null) r'deletedDate.greaterThan': deletedDatePeriodGreaterThan,
      if (deletedDatePeriodLessThan != null) r'deletedDate.lessThan': deletedDatePeriodLessThan,
      if (deletedDatePeriodGreaterThanOrEqual != null) r'deletedDate.greaterThanOrEqual': deletedDatePeriodGreaterThanOrEqual,
      if (deletedDatePeriodLessThanOrEqual != null) r'deletedDate.lessThanOrEqual': deletedDatePeriodLessThanOrEqual,
      if (deletedDatePeriodEquals != null) r'deletedDate.equals': deletedDatePeriodEquals,
      if (deletedDatePeriodNotEquals != null) r'deletedDate.notEquals': deletedDatePeriodNotEquals,
      if (deletedDatePeriodSpecified != null) r'deletedDate.specified': deletedDatePeriodSpecified,
      if (deletedDatePeriodIn != null) r'deletedDate.in': deletedDatePeriodIn,
      if (deletedDatePeriodNotIn != null) r'deletedDate.notIn': deletedDatePeriodNotIn,
      if (ticketIdPeriodGreaterThan != null) r'ticketId.greaterThan': ticketIdPeriodGreaterThan,
      if (ticketIdPeriodLessThan != null) r'ticketId.lessThan': ticketIdPeriodLessThan,
      if (ticketIdPeriodGreaterThanOrEqual != null) r'ticketId.greaterThanOrEqual': ticketIdPeriodGreaterThanOrEqual,
      if (ticketIdPeriodLessThanOrEqual != null) r'ticketId.lessThanOrEqual': ticketIdPeriodLessThanOrEqual,
      if (ticketIdPeriodEquals != null) r'ticketId.equals': ticketIdPeriodEquals,
      if (ticketIdPeriodNotEquals != null) r'ticketId.notEquals': ticketIdPeriodNotEquals,
      if (ticketIdPeriodSpecified != null) r'ticketId.specified': ticketIdPeriodSpecified,
      if (ticketIdPeriodIn != null) r'ticketId.in': ticketIdPeriodIn,
      if (ticketIdPeriodNotIn != null) r'ticketId.notIn': ticketIdPeriodNotIn,
      if (wardProposalIdPeriodGreaterThan != null) r'wardProposalId.greaterThan': wardProposalIdPeriodGreaterThan,
      if (wardProposalIdPeriodLessThan != null) r'wardProposalId.lessThan': wardProposalIdPeriodLessThan,
      if (wardProposalIdPeriodGreaterThanOrEqual != null) r'wardProposalId.greaterThanOrEqual': wardProposalIdPeriodGreaterThanOrEqual,
      if (wardProposalIdPeriodLessThanOrEqual != null) r'wardProposalId.lessThanOrEqual': wardProposalIdPeriodLessThanOrEqual,
      if (wardProposalIdPeriodEquals != null) r'wardProposalId.equals': wardProposalIdPeriodEquals,
      if (wardProposalIdPeriodNotEquals != null) r'wardProposalId.notEquals': wardProposalIdPeriodNotEquals,
      if (wardProposalIdPeriodSpecified != null) r'wardProposalId.specified': wardProposalIdPeriodSpecified,
      if (wardProposalIdPeriodIn != null) r'wardProposalId.in': wardProposalIdPeriodIn,
      if (wardProposalIdPeriodNotIn != null) r'wardProposalId.notIn': wardProposalIdPeriodNotIn,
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

    List<CommentDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<CommentDTO>, CommentDTO>(rawData, 'List<CommentDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<CommentDTO>>(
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
    final _path = r'/api/comments/{id}'.replaceAll('{' r'id' '}', id.toString());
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<CommentDTO, CommentDTO>(rawData, 'CommentDTO', growable: true);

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
    final _path = r'/api/comments/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(commentDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<CommentDTO, CommentDTO>(rawData, 'CommentDTO', growable: true);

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
    final _path = r'/api/comments/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(commentDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<CommentDTO, CommentDTO>(rawData, 'CommentDTO', growable: true);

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
