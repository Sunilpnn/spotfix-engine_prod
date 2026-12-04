//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/ward_proposal_dto.dart';

class WardProposalResourceApi {

  final Dio _dio;

  const WardProposalResourceApi(this._dio);

  /// countWardProposals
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
  /// * [categoryPeriodEquals] 
  /// * [categoryPeriodNotEquals] 
  /// * [categoryPeriodSpecified] 
  /// * [categoryPeriodIn] 
  /// * [categoryPeriodNotIn] 
  /// * [estimatedCostPeriodGreaterThan] 
  /// * [estimatedCostPeriodLessThan] 
  /// * [estimatedCostPeriodGreaterThanOrEqual] 
  /// * [estimatedCostPeriodLessThanOrEqual] 
  /// * [estimatedCostPeriodEquals] 
  /// * [estimatedCostPeriodNotEquals] 
  /// * [estimatedCostPeriodSpecified] 
  /// * [estimatedCostPeriodIn] 
  /// * [estimatedCostPeriodNotIn] 
  /// * [statusPeriodEquals] 
  /// * [statusPeriodNotEquals] 
  /// * [statusPeriodSpecified] 
  /// * [statusPeriodIn] 
  /// * [statusPeriodNotIn] 
  /// * [wardSabhaEligiblePeriodEquals] 
  /// * [wardSabhaEligiblePeriodNotEquals] 
  /// * [wardSabhaEligiblePeriodSpecified] 
  /// * [wardSabhaEligiblePeriodIn] 
  /// * [wardSabhaEligiblePeriodNotIn] 
  /// * [supportCountPeriodGreaterThan] 
  /// * [supportCountPeriodLessThan] 
  /// * [supportCountPeriodGreaterThanOrEqual] 
  /// * [supportCountPeriodLessThanOrEqual] 
  /// * [supportCountPeriodEquals] 
  /// * [supportCountPeriodNotEquals] 
  /// * [supportCountPeriodSpecified] 
  /// * [supportCountPeriodIn] 
  /// * [supportCountPeriodNotIn] 
  /// * [createdDatePeriodGreaterThan] 
  /// * [createdDatePeriodLessThan] 
  /// * [createdDatePeriodGreaterThanOrEqual] 
  /// * [createdDatePeriodLessThanOrEqual] 
  /// * [createdDatePeriodEquals] 
  /// * [createdDatePeriodNotEquals] 
  /// * [createdDatePeriodSpecified] 
  /// * [createdDatePeriodIn] 
  /// * [createdDatePeriodNotIn] 
  /// * [deadlinePeriodGreaterThan] 
  /// * [deadlinePeriodLessThan] 
  /// * [deadlinePeriodGreaterThanOrEqual] 
  /// * [deadlinePeriodLessThanOrEqual] 
  /// * [deadlinePeriodEquals] 
  /// * [deadlinePeriodNotEquals] 
  /// * [deadlinePeriodSpecified] 
  /// * [deadlinePeriodIn] 
  /// * [deadlinePeriodNotIn] 
  /// * [wardIdPeriodGreaterThan] 
  /// * [wardIdPeriodLessThan] 
  /// * [wardIdPeriodGreaterThanOrEqual] 
  /// * [wardIdPeriodLessThanOrEqual] 
  /// * [wardIdPeriodEquals] 
  /// * [wardIdPeriodNotEquals] 
  /// * [wardIdPeriodSpecified] 
  /// * [wardIdPeriodIn] 
  /// * [wardIdPeriodNotIn] 
  /// * [proposerIdPeriodGreaterThan] 
  /// * [proposerIdPeriodLessThan] 
  /// * [proposerIdPeriodGreaterThanOrEqual] 
  /// * [proposerIdPeriodLessThanOrEqual] 
  /// * [proposerIdPeriodEquals] 
  /// * [proposerIdPeriodNotEquals] 
  /// * [proposerIdPeriodSpecified] 
  /// * [proposerIdPeriodIn] 
  /// * [proposerIdPeriodNotIn] 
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
  Future<Response<int>> countWardProposals({ 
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
    String? categoryPeriodEquals,
    String? categoryPeriodNotEquals,
    bool? categoryPeriodSpecified,
    List<String>? categoryPeriodIn,
    List<String>? categoryPeriodNotIn,
    num? estimatedCostPeriodGreaterThan,
    num? estimatedCostPeriodLessThan,
    num? estimatedCostPeriodGreaterThanOrEqual,
    num? estimatedCostPeriodLessThanOrEqual,
    num? estimatedCostPeriodEquals,
    num? estimatedCostPeriodNotEquals,
    bool? estimatedCostPeriodSpecified,
    List<num>? estimatedCostPeriodIn,
    List<num>? estimatedCostPeriodNotIn,
    String? statusPeriodEquals,
    String? statusPeriodNotEquals,
    bool? statusPeriodSpecified,
    List<String>? statusPeriodIn,
    List<String>? statusPeriodNotIn,
    bool? wardSabhaEligiblePeriodEquals,
    bool? wardSabhaEligiblePeriodNotEquals,
    bool? wardSabhaEligiblePeriodSpecified,
    List<bool>? wardSabhaEligiblePeriodIn,
    List<bool>? wardSabhaEligiblePeriodNotIn,
    int? supportCountPeriodGreaterThan,
    int? supportCountPeriodLessThan,
    int? supportCountPeriodGreaterThanOrEqual,
    int? supportCountPeriodLessThanOrEqual,
    int? supportCountPeriodEquals,
    int? supportCountPeriodNotEquals,
    bool? supportCountPeriodSpecified,
    List<int>? supportCountPeriodIn,
    List<int>? supportCountPeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    List<DateTime>? createdDatePeriodIn,
    List<DateTime>? createdDatePeriodNotIn,
    DateTime? deadlinePeriodGreaterThan,
    DateTime? deadlinePeriodLessThan,
    DateTime? deadlinePeriodGreaterThanOrEqual,
    DateTime? deadlinePeriodLessThanOrEqual,
    DateTime? deadlinePeriodEquals,
    DateTime? deadlinePeriodNotEquals,
    bool? deadlinePeriodSpecified,
    List<DateTime>? deadlinePeriodIn,
    List<DateTime>? deadlinePeriodNotIn,
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    List<int>? wardIdPeriodIn,
    List<int>? wardIdPeriodNotIn,
    int? proposerIdPeriodGreaterThan,
    int? proposerIdPeriodLessThan,
    int? proposerIdPeriodGreaterThanOrEqual,
    int? proposerIdPeriodLessThanOrEqual,
    int? proposerIdPeriodEquals,
    int? proposerIdPeriodNotEquals,
    bool? proposerIdPeriodSpecified,
    List<int>? proposerIdPeriodIn,
    List<int>? proposerIdPeriodNotIn,
    bool? distinct,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ward-proposals/count';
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
      if (categoryPeriodEquals != null) r'category.equals': categoryPeriodEquals,
      if (categoryPeriodNotEquals != null) r'category.notEquals': categoryPeriodNotEquals,
      if (categoryPeriodSpecified != null) r'category.specified': categoryPeriodSpecified,
      if (categoryPeriodIn != null) r'category.in': categoryPeriodIn,
      if (categoryPeriodNotIn != null) r'category.notIn': categoryPeriodNotIn,
      if (estimatedCostPeriodGreaterThan != null) r'estimatedCost.greaterThan': estimatedCostPeriodGreaterThan,
      if (estimatedCostPeriodLessThan != null) r'estimatedCost.lessThan': estimatedCostPeriodLessThan,
      if (estimatedCostPeriodGreaterThanOrEqual != null) r'estimatedCost.greaterThanOrEqual': estimatedCostPeriodGreaterThanOrEqual,
      if (estimatedCostPeriodLessThanOrEqual != null) r'estimatedCost.lessThanOrEqual': estimatedCostPeriodLessThanOrEqual,
      if (estimatedCostPeriodEquals != null) r'estimatedCost.equals': estimatedCostPeriodEquals,
      if (estimatedCostPeriodNotEquals != null) r'estimatedCost.notEquals': estimatedCostPeriodNotEquals,
      if (estimatedCostPeriodSpecified != null) r'estimatedCost.specified': estimatedCostPeriodSpecified,
      if (estimatedCostPeriodIn != null) r'estimatedCost.in': estimatedCostPeriodIn,
      if (estimatedCostPeriodNotIn != null) r'estimatedCost.notIn': estimatedCostPeriodNotIn,
      if (statusPeriodEquals != null) r'status.equals': statusPeriodEquals,
      if (statusPeriodNotEquals != null) r'status.notEquals': statusPeriodNotEquals,
      if (statusPeriodSpecified != null) r'status.specified': statusPeriodSpecified,
      if (statusPeriodIn != null) r'status.in': statusPeriodIn,
      if (statusPeriodNotIn != null) r'status.notIn': statusPeriodNotIn,
      if (wardSabhaEligiblePeriodEquals != null) r'wardSabhaEligible.equals': wardSabhaEligiblePeriodEquals,
      if (wardSabhaEligiblePeriodNotEquals != null) r'wardSabhaEligible.notEquals': wardSabhaEligiblePeriodNotEquals,
      if (wardSabhaEligiblePeriodSpecified != null) r'wardSabhaEligible.specified': wardSabhaEligiblePeriodSpecified,
      if (wardSabhaEligiblePeriodIn != null) r'wardSabhaEligible.in': wardSabhaEligiblePeriodIn,
      if (wardSabhaEligiblePeriodNotIn != null) r'wardSabhaEligible.notIn': wardSabhaEligiblePeriodNotIn,
      if (supportCountPeriodGreaterThan != null) r'supportCount.greaterThan': supportCountPeriodGreaterThan,
      if (supportCountPeriodLessThan != null) r'supportCount.lessThan': supportCountPeriodLessThan,
      if (supportCountPeriodGreaterThanOrEqual != null) r'supportCount.greaterThanOrEqual': supportCountPeriodGreaterThanOrEqual,
      if (supportCountPeriodLessThanOrEqual != null) r'supportCount.lessThanOrEqual': supportCountPeriodLessThanOrEqual,
      if (supportCountPeriodEquals != null) r'supportCount.equals': supportCountPeriodEquals,
      if (supportCountPeriodNotEquals != null) r'supportCount.notEquals': supportCountPeriodNotEquals,
      if (supportCountPeriodSpecified != null) r'supportCount.specified': supportCountPeriodSpecified,
      if (supportCountPeriodIn != null) r'supportCount.in': supportCountPeriodIn,
      if (supportCountPeriodNotIn != null) r'supportCount.notIn': supportCountPeriodNotIn,
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': createdDatePeriodGreaterThan,
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': createdDatePeriodLessThan,
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': createdDatePeriodGreaterThanOrEqual,
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': createdDatePeriodLessThanOrEqual,
      if (createdDatePeriodEquals != null) r'createdDate.equals': createdDatePeriodEquals,
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': createdDatePeriodNotEquals,
      if (createdDatePeriodSpecified != null) r'createdDate.specified': createdDatePeriodSpecified,
      if (createdDatePeriodIn != null) r'createdDate.in': createdDatePeriodIn,
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': createdDatePeriodNotIn,
      if (deadlinePeriodGreaterThan != null) r'deadline.greaterThan': deadlinePeriodGreaterThan,
      if (deadlinePeriodLessThan != null) r'deadline.lessThan': deadlinePeriodLessThan,
      if (deadlinePeriodGreaterThanOrEqual != null) r'deadline.greaterThanOrEqual': deadlinePeriodGreaterThanOrEqual,
      if (deadlinePeriodLessThanOrEqual != null) r'deadline.lessThanOrEqual': deadlinePeriodLessThanOrEqual,
      if (deadlinePeriodEquals != null) r'deadline.equals': deadlinePeriodEquals,
      if (deadlinePeriodNotEquals != null) r'deadline.notEquals': deadlinePeriodNotEquals,
      if (deadlinePeriodSpecified != null) r'deadline.specified': deadlinePeriodSpecified,
      if (deadlinePeriodIn != null) r'deadline.in': deadlinePeriodIn,
      if (deadlinePeriodNotIn != null) r'deadline.notIn': deadlinePeriodNotIn,
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': wardIdPeriodGreaterThan,
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': wardIdPeriodLessThan,
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': wardIdPeriodGreaterThanOrEqual,
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': wardIdPeriodLessThanOrEqual,
      if (wardIdPeriodEquals != null) r'wardId.equals': wardIdPeriodEquals,
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': wardIdPeriodNotEquals,
      if (wardIdPeriodSpecified != null) r'wardId.specified': wardIdPeriodSpecified,
      if (wardIdPeriodIn != null) r'wardId.in': wardIdPeriodIn,
      if (wardIdPeriodNotIn != null) r'wardId.notIn': wardIdPeriodNotIn,
      if (proposerIdPeriodGreaterThan != null) r'proposerId.greaterThan': proposerIdPeriodGreaterThan,
      if (proposerIdPeriodLessThan != null) r'proposerId.lessThan': proposerIdPeriodLessThan,
      if (proposerIdPeriodGreaterThanOrEqual != null) r'proposerId.greaterThanOrEqual': proposerIdPeriodGreaterThanOrEqual,
      if (proposerIdPeriodLessThanOrEqual != null) r'proposerId.lessThanOrEqual': proposerIdPeriodLessThanOrEqual,
      if (proposerIdPeriodEquals != null) r'proposerId.equals': proposerIdPeriodEquals,
      if (proposerIdPeriodNotEquals != null) r'proposerId.notEquals': proposerIdPeriodNotEquals,
      if (proposerIdPeriodSpecified != null) r'proposerId.specified': proposerIdPeriodSpecified,
      if (proposerIdPeriodIn != null) r'proposerId.in': proposerIdPeriodIn,
      if (proposerIdPeriodNotIn != null) r'proposerId.notIn': proposerIdPeriodNotIn,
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

  /// createWardProposal
  /// 
  ///
  /// Parameters:
  /// * [wardProposalDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [WardProposalDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WardProposalDTO>> createWardProposal({ 
    required WardProposalDTO wardProposalDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ward-proposals';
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
_bodyData=jsonEncode(wardProposalDTO);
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

    WardProposalDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WardProposalDTO, WardProposalDTO>(rawData, 'WardProposalDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WardProposalDTO>(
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

  /// deleteWardProposal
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
  Future<Response<void>> deleteWardProposal({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ward-proposals/{id}'.replaceAll('{' r'id' '}', id.toString());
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

  /// getAllWardProposals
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
  /// * [categoryPeriodEquals] 
  /// * [categoryPeriodNotEquals] 
  /// * [categoryPeriodSpecified] 
  /// * [categoryPeriodIn] 
  /// * [categoryPeriodNotIn] 
  /// * [estimatedCostPeriodGreaterThan] 
  /// * [estimatedCostPeriodLessThan] 
  /// * [estimatedCostPeriodGreaterThanOrEqual] 
  /// * [estimatedCostPeriodLessThanOrEqual] 
  /// * [estimatedCostPeriodEquals] 
  /// * [estimatedCostPeriodNotEquals] 
  /// * [estimatedCostPeriodSpecified] 
  /// * [estimatedCostPeriodIn] 
  /// * [estimatedCostPeriodNotIn] 
  /// * [statusPeriodEquals] 
  /// * [statusPeriodNotEquals] 
  /// * [statusPeriodSpecified] 
  /// * [statusPeriodIn] 
  /// * [statusPeriodNotIn] 
  /// * [wardSabhaEligiblePeriodEquals] 
  /// * [wardSabhaEligiblePeriodNotEquals] 
  /// * [wardSabhaEligiblePeriodSpecified] 
  /// * [wardSabhaEligiblePeriodIn] 
  /// * [wardSabhaEligiblePeriodNotIn] 
  /// * [supportCountPeriodGreaterThan] 
  /// * [supportCountPeriodLessThan] 
  /// * [supportCountPeriodGreaterThanOrEqual] 
  /// * [supportCountPeriodLessThanOrEqual] 
  /// * [supportCountPeriodEquals] 
  /// * [supportCountPeriodNotEquals] 
  /// * [supportCountPeriodSpecified] 
  /// * [supportCountPeriodIn] 
  /// * [supportCountPeriodNotIn] 
  /// * [createdDatePeriodGreaterThan] 
  /// * [createdDatePeriodLessThan] 
  /// * [createdDatePeriodGreaterThanOrEqual] 
  /// * [createdDatePeriodLessThanOrEqual] 
  /// * [createdDatePeriodEquals] 
  /// * [createdDatePeriodNotEquals] 
  /// * [createdDatePeriodSpecified] 
  /// * [createdDatePeriodIn] 
  /// * [createdDatePeriodNotIn] 
  /// * [deadlinePeriodGreaterThan] 
  /// * [deadlinePeriodLessThan] 
  /// * [deadlinePeriodGreaterThanOrEqual] 
  /// * [deadlinePeriodLessThanOrEqual] 
  /// * [deadlinePeriodEquals] 
  /// * [deadlinePeriodNotEquals] 
  /// * [deadlinePeriodSpecified] 
  /// * [deadlinePeriodIn] 
  /// * [deadlinePeriodNotIn] 
  /// * [wardIdPeriodGreaterThan] 
  /// * [wardIdPeriodLessThan] 
  /// * [wardIdPeriodGreaterThanOrEqual] 
  /// * [wardIdPeriodLessThanOrEqual] 
  /// * [wardIdPeriodEquals] 
  /// * [wardIdPeriodNotEquals] 
  /// * [wardIdPeriodSpecified] 
  /// * [wardIdPeriodIn] 
  /// * [wardIdPeriodNotIn] 
  /// * [proposerIdPeriodGreaterThan] 
  /// * [proposerIdPeriodLessThan] 
  /// * [proposerIdPeriodGreaterThanOrEqual] 
  /// * [proposerIdPeriodLessThanOrEqual] 
  /// * [proposerIdPeriodEquals] 
  /// * [proposerIdPeriodNotEquals] 
  /// * [proposerIdPeriodSpecified] 
  /// * [proposerIdPeriodIn] 
  /// * [proposerIdPeriodNotIn] 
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
  /// Returns a [Future] containing a [Response] with a [List<WardProposalDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<WardProposalDTO>>> getAllWardProposals({ 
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
    String? categoryPeriodEquals,
    String? categoryPeriodNotEquals,
    bool? categoryPeriodSpecified,
    List<String>? categoryPeriodIn,
    List<String>? categoryPeriodNotIn,
    num? estimatedCostPeriodGreaterThan,
    num? estimatedCostPeriodLessThan,
    num? estimatedCostPeriodGreaterThanOrEqual,
    num? estimatedCostPeriodLessThanOrEqual,
    num? estimatedCostPeriodEquals,
    num? estimatedCostPeriodNotEquals,
    bool? estimatedCostPeriodSpecified,
    List<num>? estimatedCostPeriodIn,
    List<num>? estimatedCostPeriodNotIn,
    String? statusPeriodEquals,
    String? statusPeriodNotEquals,
    bool? statusPeriodSpecified,
    List<String>? statusPeriodIn,
    List<String>? statusPeriodNotIn,
    bool? wardSabhaEligiblePeriodEquals,
    bool? wardSabhaEligiblePeriodNotEquals,
    bool? wardSabhaEligiblePeriodSpecified,
    List<bool>? wardSabhaEligiblePeriodIn,
    List<bool>? wardSabhaEligiblePeriodNotIn,
    int? supportCountPeriodGreaterThan,
    int? supportCountPeriodLessThan,
    int? supportCountPeriodGreaterThanOrEqual,
    int? supportCountPeriodLessThanOrEqual,
    int? supportCountPeriodEquals,
    int? supportCountPeriodNotEquals,
    bool? supportCountPeriodSpecified,
    List<int>? supportCountPeriodIn,
    List<int>? supportCountPeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    List<DateTime>? createdDatePeriodIn,
    List<DateTime>? createdDatePeriodNotIn,
    DateTime? deadlinePeriodGreaterThan,
    DateTime? deadlinePeriodLessThan,
    DateTime? deadlinePeriodGreaterThanOrEqual,
    DateTime? deadlinePeriodLessThanOrEqual,
    DateTime? deadlinePeriodEquals,
    DateTime? deadlinePeriodNotEquals,
    bool? deadlinePeriodSpecified,
    List<DateTime>? deadlinePeriodIn,
    List<DateTime>? deadlinePeriodNotIn,
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    List<int>? wardIdPeriodIn,
    List<int>? wardIdPeriodNotIn,
    int? proposerIdPeriodGreaterThan,
    int? proposerIdPeriodLessThan,
    int? proposerIdPeriodGreaterThanOrEqual,
    int? proposerIdPeriodLessThanOrEqual,
    int? proposerIdPeriodEquals,
    int? proposerIdPeriodNotEquals,
    bool? proposerIdPeriodSpecified,
    List<int>? proposerIdPeriodIn,
    List<int>? proposerIdPeriodNotIn,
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
    final _path = r'/api/ward-proposals';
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
      if (categoryPeriodEquals != null) r'category.equals': categoryPeriodEquals,
      if (categoryPeriodNotEquals != null) r'category.notEquals': categoryPeriodNotEquals,
      if (categoryPeriodSpecified != null) r'category.specified': categoryPeriodSpecified,
      if (categoryPeriodIn != null) r'category.in': categoryPeriodIn,
      if (categoryPeriodNotIn != null) r'category.notIn': categoryPeriodNotIn,
      if (estimatedCostPeriodGreaterThan != null) r'estimatedCost.greaterThan': estimatedCostPeriodGreaterThan,
      if (estimatedCostPeriodLessThan != null) r'estimatedCost.lessThan': estimatedCostPeriodLessThan,
      if (estimatedCostPeriodGreaterThanOrEqual != null) r'estimatedCost.greaterThanOrEqual': estimatedCostPeriodGreaterThanOrEqual,
      if (estimatedCostPeriodLessThanOrEqual != null) r'estimatedCost.lessThanOrEqual': estimatedCostPeriodLessThanOrEqual,
      if (estimatedCostPeriodEquals != null) r'estimatedCost.equals': estimatedCostPeriodEquals,
      if (estimatedCostPeriodNotEquals != null) r'estimatedCost.notEquals': estimatedCostPeriodNotEquals,
      if (estimatedCostPeriodSpecified != null) r'estimatedCost.specified': estimatedCostPeriodSpecified,
      if (estimatedCostPeriodIn != null) r'estimatedCost.in': estimatedCostPeriodIn,
      if (estimatedCostPeriodNotIn != null) r'estimatedCost.notIn': estimatedCostPeriodNotIn,
      if (statusPeriodEquals != null) r'status.equals': statusPeriodEquals,
      if (statusPeriodNotEquals != null) r'status.notEquals': statusPeriodNotEquals,
      if (statusPeriodSpecified != null) r'status.specified': statusPeriodSpecified,
      if (statusPeriodIn != null) r'status.in': statusPeriodIn,
      if (statusPeriodNotIn != null) r'status.notIn': statusPeriodNotIn,
      if (wardSabhaEligiblePeriodEquals != null) r'wardSabhaEligible.equals': wardSabhaEligiblePeriodEquals,
      if (wardSabhaEligiblePeriodNotEquals != null) r'wardSabhaEligible.notEquals': wardSabhaEligiblePeriodNotEquals,
      if (wardSabhaEligiblePeriodSpecified != null) r'wardSabhaEligible.specified': wardSabhaEligiblePeriodSpecified,
      if (wardSabhaEligiblePeriodIn != null) r'wardSabhaEligible.in': wardSabhaEligiblePeriodIn,
      if (wardSabhaEligiblePeriodNotIn != null) r'wardSabhaEligible.notIn': wardSabhaEligiblePeriodNotIn,
      if (supportCountPeriodGreaterThan != null) r'supportCount.greaterThan': supportCountPeriodGreaterThan,
      if (supportCountPeriodLessThan != null) r'supportCount.lessThan': supportCountPeriodLessThan,
      if (supportCountPeriodGreaterThanOrEqual != null) r'supportCount.greaterThanOrEqual': supportCountPeriodGreaterThanOrEqual,
      if (supportCountPeriodLessThanOrEqual != null) r'supportCount.lessThanOrEqual': supportCountPeriodLessThanOrEqual,
      if (supportCountPeriodEquals != null) r'supportCount.equals': supportCountPeriodEquals,
      if (supportCountPeriodNotEquals != null) r'supportCount.notEquals': supportCountPeriodNotEquals,
      if (supportCountPeriodSpecified != null) r'supportCount.specified': supportCountPeriodSpecified,
      if (supportCountPeriodIn != null) r'supportCount.in': supportCountPeriodIn,
      if (supportCountPeriodNotIn != null) r'supportCount.notIn': supportCountPeriodNotIn,
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': createdDatePeriodGreaterThan,
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': createdDatePeriodLessThan,
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': createdDatePeriodGreaterThanOrEqual,
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': createdDatePeriodLessThanOrEqual,
      if (createdDatePeriodEquals != null) r'createdDate.equals': createdDatePeriodEquals,
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': createdDatePeriodNotEquals,
      if (createdDatePeriodSpecified != null) r'createdDate.specified': createdDatePeriodSpecified,
      if (createdDatePeriodIn != null) r'createdDate.in': createdDatePeriodIn,
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': createdDatePeriodNotIn,
      if (deadlinePeriodGreaterThan != null) r'deadline.greaterThan': deadlinePeriodGreaterThan,
      if (deadlinePeriodLessThan != null) r'deadline.lessThan': deadlinePeriodLessThan,
      if (deadlinePeriodGreaterThanOrEqual != null) r'deadline.greaterThanOrEqual': deadlinePeriodGreaterThanOrEqual,
      if (deadlinePeriodLessThanOrEqual != null) r'deadline.lessThanOrEqual': deadlinePeriodLessThanOrEqual,
      if (deadlinePeriodEquals != null) r'deadline.equals': deadlinePeriodEquals,
      if (deadlinePeriodNotEquals != null) r'deadline.notEquals': deadlinePeriodNotEquals,
      if (deadlinePeriodSpecified != null) r'deadline.specified': deadlinePeriodSpecified,
      if (deadlinePeriodIn != null) r'deadline.in': deadlinePeriodIn,
      if (deadlinePeriodNotIn != null) r'deadline.notIn': deadlinePeriodNotIn,
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': wardIdPeriodGreaterThan,
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': wardIdPeriodLessThan,
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': wardIdPeriodGreaterThanOrEqual,
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': wardIdPeriodLessThanOrEqual,
      if (wardIdPeriodEquals != null) r'wardId.equals': wardIdPeriodEquals,
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': wardIdPeriodNotEquals,
      if (wardIdPeriodSpecified != null) r'wardId.specified': wardIdPeriodSpecified,
      if (wardIdPeriodIn != null) r'wardId.in': wardIdPeriodIn,
      if (wardIdPeriodNotIn != null) r'wardId.notIn': wardIdPeriodNotIn,
      if (proposerIdPeriodGreaterThan != null) r'proposerId.greaterThan': proposerIdPeriodGreaterThan,
      if (proposerIdPeriodLessThan != null) r'proposerId.lessThan': proposerIdPeriodLessThan,
      if (proposerIdPeriodGreaterThanOrEqual != null) r'proposerId.greaterThanOrEqual': proposerIdPeriodGreaterThanOrEqual,
      if (proposerIdPeriodLessThanOrEqual != null) r'proposerId.lessThanOrEqual': proposerIdPeriodLessThanOrEqual,
      if (proposerIdPeriodEquals != null) r'proposerId.equals': proposerIdPeriodEquals,
      if (proposerIdPeriodNotEquals != null) r'proposerId.notEquals': proposerIdPeriodNotEquals,
      if (proposerIdPeriodSpecified != null) r'proposerId.specified': proposerIdPeriodSpecified,
      if (proposerIdPeriodIn != null) r'proposerId.in': proposerIdPeriodIn,
      if (proposerIdPeriodNotIn != null) r'proposerId.notIn': proposerIdPeriodNotIn,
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

    List<WardProposalDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<WardProposalDTO>, WardProposalDTO>(rawData, 'List<WardProposalDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<WardProposalDTO>>(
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

  /// getWardProposal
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
  /// Returns a [Future] containing a [Response] with a [WardProposalDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WardProposalDTO>> getWardProposal({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ward-proposals/{id}'.replaceAll('{' r'id' '}', id.toString());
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

    WardProposalDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WardProposalDTO, WardProposalDTO>(rawData, 'WardProposalDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WardProposalDTO>(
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

  /// partialUpdateWardProposal
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [wardProposalDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [WardProposalDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WardProposalDTO>> partialUpdateWardProposal({ 
    required int id,
    required WardProposalDTO wardProposalDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ward-proposals/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(wardProposalDTO);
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

    WardProposalDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WardProposalDTO, WardProposalDTO>(rawData, 'WardProposalDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WardProposalDTO>(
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

  /// updateWardProposal
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [wardProposalDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [WardProposalDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<WardProposalDTO>> updateWardProposal({ 
    required int id,
    required WardProposalDTO wardProposalDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/ward-proposals/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(wardProposalDTO);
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

    WardProposalDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<WardProposalDTO, WardProposalDTO>(rawData, 'WardProposalDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<WardProposalDTO>(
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
