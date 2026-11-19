//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/ward_proposal_dto.dart';

class WardProposalResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const WardProposalResourceApi(this._dio, this._serializers);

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
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? titlePeriodContains,
    String? titlePeriodDoesNotContain,
    String? titlePeriodEquals,
    String? titlePeriodNotEquals,
    bool? titlePeriodSpecified,
    BuiltList<String>? titlePeriodIn,
    BuiltList<String>? titlePeriodNotIn,
    String? categoryPeriodEquals,
    String? categoryPeriodNotEquals,
    bool? categoryPeriodSpecified,
    BuiltList<String>? categoryPeriodIn,
    BuiltList<String>? categoryPeriodNotIn,
    num? estimatedCostPeriodGreaterThan,
    num? estimatedCostPeriodLessThan,
    num? estimatedCostPeriodGreaterThanOrEqual,
    num? estimatedCostPeriodLessThanOrEqual,
    num? estimatedCostPeriodEquals,
    num? estimatedCostPeriodNotEquals,
    bool? estimatedCostPeriodSpecified,
    BuiltList<num>? estimatedCostPeriodIn,
    BuiltList<num>? estimatedCostPeriodNotIn,
    String? statusPeriodEquals,
    String? statusPeriodNotEquals,
    bool? statusPeriodSpecified,
    BuiltList<String>? statusPeriodIn,
    BuiltList<String>? statusPeriodNotIn,
    bool? wardSabhaEligiblePeriodEquals,
    bool? wardSabhaEligiblePeriodNotEquals,
    bool? wardSabhaEligiblePeriodSpecified,
    BuiltList<bool>? wardSabhaEligiblePeriodIn,
    BuiltList<bool>? wardSabhaEligiblePeriodNotIn,
    int? supportCountPeriodGreaterThan,
    int? supportCountPeriodLessThan,
    int? supportCountPeriodGreaterThanOrEqual,
    int? supportCountPeriodLessThanOrEqual,
    int? supportCountPeriodEquals,
    int? supportCountPeriodNotEquals,
    bool? supportCountPeriodSpecified,
    BuiltList<int>? supportCountPeriodIn,
    BuiltList<int>? supportCountPeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    BuiltList<DateTime>? createdDatePeriodIn,
    BuiltList<DateTime>? createdDatePeriodNotIn,
    DateTime? deadlinePeriodGreaterThan,
    DateTime? deadlinePeriodLessThan,
    DateTime? deadlinePeriodGreaterThanOrEqual,
    DateTime? deadlinePeriodLessThanOrEqual,
    DateTime? deadlinePeriodEquals,
    DateTime? deadlinePeriodNotEquals,
    bool? deadlinePeriodSpecified,
    BuiltList<DateTime>? deadlinePeriodIn,
    BuiltList<DateTime>? deadlinePeriodNotIn,
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    BuiltList<int>? wardIdPeriodIn,
    BuiltList<int>? wardIdPeriodNotIn,
    int? proposerIdPeriodGreaterThan,
    int? proposerIdPeriodLessThan,
    int? proposerIdPeriodGreaterThanOrEqual,
    int? proposerIdPeriodLessThanOrEqual,
    int? proposerIdPeriodEquals,
    int? proposerIdPeriodNotEquals,
    bool? proposerIdPeriodSpecified,
    BuiltList<int>? proposerIdPeriodIn,
    BuiltList<int>? proposerIdPeriodNotIn,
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
      if (categoryPeriodEquals != null) r'category.equals': encodeQueryParameter(_serializers, categoryPeriodEquals, const FullType(String)),
      if (categoryPeriodNotEquals != null) r'category.notEquals': encodeQueryParameter(_serializers, categoryPeriodNotEquals, const FullType(String)),
      if (categoryPeriodSpecified != null) r'category.specified': encodeQueryParameter(_serializers, categoryPeriodSpecified, const FullType(bool)),
      if (categoryPeriodIn != null) r'category.in': encodeCollectionQueryParameter<String>(_serializers, categoryPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (categoryPeriodNotIn != null) r'category.notIn': encodeCollectionQueryParameter<String>(_serializers, categoryPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (estimatedCostPeriodGreaterThan != null) r'estimatedCost.greaterThan': encodeQueryParameter(_serializers, estimatedCostPeriodGreaterThan, const FullType(num)),
      if (estimatedCostPeriodLessThan != null) r'estimatedCost.lessThan': encodeQueryParameter(_serializers, estimatedCostPeriodLessThan, const FullType(num)),
      if (estimatedCostPeriodGreaterThanOrEqual != null) r'estimatedCost.greaterThanOrEqual': encodeQueryParameter(_serializers, estimatedCostPeriodGreaterThanOrEqual, const FullType(num)),
      if (estimatedCostPeriodLessThanOrEqual != null) r'estimatedCost.lessThanOrEqual': encodeQueryParameter(_serializers, estimatedCostPeriodLessThanOrEqual, const FullType(num)),
      if (estimatedCostPeriodEquals != null) r'estimatedCost.equals': encodeQueryParameter(_serializers, estimatedCostPeriodEquals, const FullType(num)),
      if (estimatedCostPeriodNotEquals != null) r'estimatedCost.notEquals': encodeQueryParameter(_serializers, estimatedCostPeriodNotEquals, const FullType(num)),
      if (estimatedCostPeriodSpecified != null) r'estimatedCost.specified': encodeQueryParameter(_serializers, estimatedCostPeriodSpecified, const FullType(bool)),
      if (estimatedCostPeriodIn != null) r'estimatedCost.in': encodeCollectionQueryParameter<num>(_serializers, estimatedCostPeriodIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (estimatedCostPeriodNotIn != null) r'estimatedCost.notIn': encodeCollectionQueryParameter<num>(_serializers, estimatedCostPeriodNotIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (statusPeriodEquals != null) r'status.equals': encodeQueryParameter(_serializers, statusPeriodEquals, const FullType(String)),
      if (statusPeriodNotEquals != null) r'status.notEquals': encodeQueryParameter(_serializers, statusPeriodNotEquals, const FullType(String)),
      if (statusPeriodSpecified != null) r'status.specified': encodeQueryParameter(_serializers, statusPeriodSpecified, const FullType(bool)),
      if (statusPeriodIn != null) r'status.in': encodeCollectionQueryParameter<String>(_serializers, statusPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (statusPeriodNotIn != null) r'status.notIn': encodeCollectionQueryParameter<String>(_serializers, statusPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (wardSabhaEligiblePeriodEquals != null) r'wardSabhaEligible.equals': encodeQueryParameter(_serializers, wardSabhaEligiblePeriodEquals, const FullType(bool)),
      if (wardSabhaEligiblePeriodNotEquals != null) r'wardSabhaEligible.notEquals': encodeQueryParameter(_serializers, wardSabhaEligiblePeriodNotEquals, const FullType(bool)),
      if (wardSabhaEligiblePeriodSpecified != null) r'wardSabhaEligible.specified': encodeQueryParameter(_serializers, wardSabhaEligiblePeriodSpecified, const FullType(bool)),
      if (wardSabhaEligiblePeriodIn != null) r'wardSabhaEligible.in': encodeCollectionQueryParameter<bool>(_serializers, wardSabhaEligiblePeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (wardSabhaEligiblePeriodNotIn != null) r'wardSabhaEligible.notIn': encodeCollectionQueryParameter<bool>(_serializers, wardSabhaEligiblePeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (supportCountPeriodGreaterThan != null) r'supportCount.greaterThan': encodeQueryParameter(_serializers, supportCountPeriodGreaterThan, const FullType(int)),
      if (supportCountPeriodLessThan != null) r'supportCount.lessThan': encodeQueryParameter(_serializers, supportCountPeriodLessThan, const FullType(int)),
      if (supportCountPeriodGreaterThanOrEqual != null) r'supportCount.greaterThanOrEqual': encodeQueryParameter(_serializers, supportCountPeriodGreaterThanOrEqual, const FullType(int)),
      if (supportCountPeriodLessThanOrEqual != null) r'supportCount.lessThanOrEqual': encodeQueryParameter(_serializers, supportCountPeriodLessThanOrEqual, const FullType(int)),
      if (supportCountPeriodEquals != null) r'supportCount.equals': encodeQueryParameter(_serializers, supportCountPeriodEquals, const FullType(int)),
      if (supportCountPeriodNotEquals != null) r'supportCount.notEquals': encodeQueryParameter(_serializers, supportCountPeriodNotEquals, const FullType(int)),
      if (supportCountPeriodSpecified != null) r'supportCount.specified': encodeQueryParameter(_serializers, supportCountPeriodSpecified, const FullType(bool)),
      if (supportCountPeriodIn != null) r'supportCount.in': encodeCollectionQueryParameter<int>(_serializers, supportCountPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (supportCountPeriodNotIn != null) r'supportCount.notIn': encodeCollectionQueryParameter<int>(_serializers, supportCountPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': encodeQueryParameter(_serializers, createdDatePeriodGreaterThan, const FullType(DateTime)),
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': encodeQueryParameter(_serializers, createdDatePeriodLessThan, const FullType(DateTime)),
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodEquals != null) r'createdDate.equals': encodeQueryParameter(_serializers, createdDatePeriodEquals, const FullType(DateTime)),
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': encodeQueryParameter(_serializers, createdDatePeriodNotEquals, const FullType(DateTime)),
      if (createdDatePeriodSpecified != null) r'createdDate.specified': encodeQueryParameter(_serializers, createdDatePeriodSpecified, const FullType(bool)),
      if (createdDatePeriodIn != null) r'createdDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deadlinePeriodGreaterThan != null) r'deadline.greaterThan': encodeQueryParameter(_serializers, deadlinePeriodGreaterThan, const FullType(DateTime)),
      if (deadlinePeriodLessThan != null) r'deadline.lessThan': encodeQueryParameter(_serializers, deadlinePeriodLessThan, const FullType(DateTime)),
      if (deadlinePeriodGreaterThanOrEqual != null) r'deadline.greaterThanOrEqual': encodeQueryParameter(_serializers, deadlinePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (deadlinePeriodLessThanOrEqual != null) r'deadline.lessThanOrEqual': encodeQueryParameter(_serializers, deadlinePeriodLessThanOrEqual, const FullType(DateTime)),
      if (deadlinePeriodEquals != null) r'deadline.equals': encodeQueryParameter(_serializers, deadlinePeriodEquals, const FullType(DateTime)),
      if (deadlinePeriodNotEquals != null) r'deadline.notEquals': encodeQueryParameter(_serializers, deadlinePeriodNotEquals, const FullType(DateTime)),
      if (deadlinePeriodSpecified != null) r'deadline.specified': encodeQueryParameter(_serializers, deadlinePeriodSpecified, const FullType(bool)),
      if (deadlinePeriodIn != null) r'deadline.in': encodeCollectionQueryParameter<DateTime>(_serializers, deadlinePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deadlinePeriodNotIn != null) r'deadline.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, deadlinePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': encodeQueryParameter(_serializers, wardIdPeriodGreaterThan, const FullType(int)),
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': encodeQueryParameter(_serializers, wardIdPeriodLessThan, const FullType(int)),
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardIdPeriodEquals != null) r'wardId.equals': encodeQueryParameter(_serializers, wardIdPeriodEquals, const FullType(int)),
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': encodeQueryParameter(_serializers, wardIdPeriodNotEquals, const FullType(int)),
      if (wardIdPeriodSpecified != null) r'wardId.specified': encodeQueryParameter(_serializers, wardIdPeriodSpecified, const FullType(bool)),
      if (wardIdPeriodIn != null) r'wardId.in': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardIdPeriodNotIn != null) r'wardId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (proposerIdPeriodGreaterThan != null) r'proposerId.greaterThan': encodeQueryParameter(_serializers, proposerIdPeriodGreaterThan, const FullType(int)),
      if (proposerIdPeriodLessThan != null) r'proposerId.lessThan': encodeQueryParameter(_serializers, proposerIdPeriodLessThan, const FullType(int)),
      if (proposerIdPeriodGreaterThanOrEqual != null) r'proposerId.greaterThanOrEqual': encodeQueryParameter(_serializers, proposerIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (proposerIdPeriodLessThanOrEqual != null) r'proposerId.lessThanOrEqual': encodeQueryParameter(_serializers, proposerIdPeriodLessThanOrEqual, const FullType(int)),
      if (proposerIdPeriodEquals != null) r'proposerId.equals': encodeQueryParameter(_serializers, proposerIdPeriodEquals, const FullType(int)),
      if (proposerIdPeriodNotEquals != null) r'proposerId.notEquals': encodeQueryParameter(_serializers, proposerIdPeriodNotEquals, const FullType(int)),
      if (proposerIdPeriodSpecified != null) r'proposerId.specified': encodeQueryParameter(_serializers, proposerIdPeriodSpecified, const FullType(bool)),
      if (proposerIdPeriodIn != null) r'proposerId.in': encodeCollectionQueryParameter<int>(_serializers, proposerIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (proposerIdPeriodNotIn != null) r'proposerId.notIn': encodeCollectionQueryParameter<int>(_serializers, proposerIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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
      const _type = FullType(WardProposalDTO);
      _bodyData = _serializers.serialize(wardProposalDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WardProposalDTO),
      ) as WardProposalDTO;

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
    final _path = r'/api/ward-proposals/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<WardProposalDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<WardProposalDTO>>> getAllWardProposals({ 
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
    String? categoryPeriodEquals,
    String? categoryPeriodNotEquals,
    bool? categoryPeriodSpecified,
    BuiltList<String>? categoryPeriodIn,
    BuiltList<String>? categoryPeriodNotIn,
    num? estimatedCostPeriodGreaterThan,
    num? estimatedCostPeriodLessThan,
    num? estimatedCostPeriodGreaterThanOrEqual,
    num? estimatedCostPeriodLessThanOrEqual,
    num? estimatedCostPeriodEquals,
    num? estimatedCostPeriodNotEquals,
    bool? estimatedCostPeriodSpecified,
    BuiltList<num>? estimatedCostPeriodIn,
    BuiltList<num>? estimatedCostPeriodNotIn,
    String? statusPeriodEquals,
    String? statusPeriodNotEquals,
    bool? statusPeriodSpecified,
    BuiltList<String>? statusPeriodIn,
    BuiltList<String>? statusPeriodNotIn,
    bool? wardSabhaEligiblePeriodEquals,
    bool? wardSabhaEligiblePeriodNotEquals,
    bool? wardSabhaEligiblePeriodSpecified,
    BuiltList<bool>? wardSabhaEligiblePeriodIn,
    BuiltList<bool>? wardSabhaEligiblePeriodNotIn,
    int? supportCountPeriodGreaterThan,
    int? supportCountPeriodLessThan,
    int? supportCountPeriodGreaterThanOrEqual,
    int? supportCountPeriodLessThanOrEqual,
    int? supportCountPeriodEquals,
    int? supportCountPeriodNotEquals,
    bool? supportCountPeriodSpecified,
    BuiltList<int>? supportCountPeriodIn,
    BuiltList<int>? supportCountPeriodNotIn,
    DateTime? createdDatePeriodGreaterThan,
    DateTime? createdDatePeriodLessThan,
    DateTime? createdDatePeriodGreaterThanOrEqual,
    DateTime? createdDatePeriodLessThanOrEqual,
    DateTime? createdDatePeriodEquals,
    DateTime? createdDatePeriodNotEquals,
    bool? createdDatePeriodSpecified,
    BuiltList<DateTime>? createdDatePeriodIn,
    BuiltList<DateTime>? createdDatePeriodNotIn,
    DateTime? deadlinePeriodGreaterThan,
    DateTime? deadlinePeriodLessThan,
    DateTime? deadlinePeriodGreaterThanOrEqual,
    DateTime? deadlinePeriodLessThanOrEqual,
    DateTime? deadlinePeriodEquals,
    DateTime? deadlinePeriodNotEquals,
    bool? deadlinePeriodSpecified,
    BuiltList<DateTime>? deadlinePeriodIn,
    BuiltList<DateTime>? deadlinePeriodNotIn,
    int? wardIdPeriodGreaterThan,
    int? wardIdPeriodLessThan,
    int? wardIdPeriodGreaterThanOrEqual,
    int? wardIdPeriodLessThanOrEqual,
    int? wardIdPeriodEquals,
    int? wardIdPeriodNotEquals,
    bool? wardIdPeriodSpecified,
    BuiltList<int>? wardIdPeriodIn,
    BuiltList<int>? wardIdPeriodNotIn,
    int? proposerIdPeriodGreaterThan,
    int? proposerIdPeriodLessThan,
    int? proposerIdPeriodGreaterThanOrEqual,
    int? proposerIdPeriodLessThanOrEqual,
    int? proposerIdPeriodEquals,
    int? proposerIdPeriodNotEquals,
    bool? proposerIdPeriodSpecified,
    BuiltList<int>? proposerIdPeriodIn,
    BuiltList<int>? proposerIdPeriodNotIn,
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
      if (categoryPeriodEquals != null) r'category.equals': encodeQueryParameter(_serializers, categoryPeriodEquals, const FullType(String)),
      if (categoryPeriodNotEquals != null) r'category.notEquals': encodeQueryParameter(_serializers, categoryPeriodNotEquals, const FullType(String)),
      if (categoryPeriodSpecified != null) r'category.specified': encodeQueryParameter(_serializers, categoryPeriodSpecified, const FullType(bool)),
      if (categoryPeriodIn != null) r'category.in': encodeCollectionQueryParameter<String>(_serializers, categoryPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (categoryPeriodNotIn != null) r'category.notIn': encodeCollectionQueryParameter<String>(_serializers, categoryPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (estimatedCostPeriodGreaterThan != null) r'estimatedCost.greaterThan': encodeQueryParameter(_serializers, estimatedCostPeriodGreaterThan, const FullType(num)),
      if (estimatedCostPeriodLessThan != null) r'estimatedCost.lessThan': encodeQueryParameter(_serializers, estimatedCostPeriodLessThan, const FullType(num)),
      if (estimatedCostPeriodGreaterThanOrEqual != null) r'estimatedCost.greaterThanOrEqual': encodeQueryParameter(_serializers, estimatedCostPeriodGreaterThanOrEqual, const FullType(num)),
      if (estimatedCostPeriodLessThanOrEqual != null) r'estimatedCost.lessThanOrEqual': encodeQueryParameter(_serializers, estimatedCostPeriodLessThanOrEqual, const FullType(num)),
      if (estimatedCostPeriodEquals != null) r'estimatedCost.equals': encodeQueryParameter(_serializers, estimatedCostPeriodEquals, const FullType(num)),
      if (estimatedCostPeriodNotEquals != null) r'estimatedCost.notEquals': encodeQueryParameter(_serializers, estimatedCostPeriodNotEquals, const FullType(num)),
      if (estimatedCostPeriodSpecified != null) r'estimatedCost.specified': encodeQueryParameter(_serializers, estimatedCostPeriodSpecified, const FullType(bool)),
      if (estimatedCostPeriodIn != null) r'estimatedCost.in': encodeCollectionQueryParameter<num>(_serializers, estimatedCostPeriodIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (estimatedCostPeriodNotIn != null) r'estimatedCost.notIn': encodeCollectionQueryParameter<num>(_serializers, estimatedCostPeriodNotIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (statusPeriodEquals != null) r'status.equals': encodeQueryParameter(_serializers, statusPeriodEquals, const FullType(String)),
      if (statusPeriodNotEquals != null) r'status.notEquals': encodeQueryParameter(_serializers, statusPeriodNotEquals, const FullType(String)),
      if (statusPeriodSpecified != null) r'status.specified': encodeQueryParameter(_serializers, statusPeriodSpecified, const FullType(bool)),
      if (statusPeriodIn != null) r'status.in': encodeCollectionQueryParameter<String>(_serializers, statusPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (statusPeriodNotIn != null) r'status.notIn': encodeCollectionQueryParameter<String>(_serializers, statusPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (wardSabhaEligiblePeriodEquals != null) r'wardSabhaEligible.equals': encodeQueryParameter(_serializers, wardSabhaEligiblePeriodEquals, const FullType(bool)),
      if (wardSabhaEligiblePeriodNotEquals != null) r'wardSabhaEligible.notEquals': encodeQueryParameter(_serializers, wardSabhaEligiblePeriodNotEquals, const FullType(bool)),
      if (wardSabhaEligiblePeriodSpecified != null) r'wardSabhaEligible.specified': encodeQueryParameter(_serializers, wardSabhaEligiblePeriodSpecified, const FullType(bool)),
      if (wardSabhaEligiblePeriodIn != null) r'wardSabhaEligible.in': encodeCollectionQueryParameter<bool>(_serializers, wardSabhaEligiblePeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (wardSabhaEligiblePeriodNotIn != null) r'wardSabhaEligible.notIn': encodeCollectionQueryParameter<bool>(_serializers, wardSabhaEligiblePeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (supportCountPeriodGreaterThan != null) r'supportCount.greaterThan': encodeQueryParameter(_serializers, supportCountPeriodGreaterThan, const FullType(int)),
      if (supportCountPeriodLessThan != null) r'supportCount.lessThan': encodeQueryParameter(_serializers, supportCountPeriodLessThan, const FullType(int)),
      if (supportCountPeriodGreaterThanOrEqual != null) r'supportCount.greaterThanOrEqual': encodeQueryParameter(_serializers, supportCountPeriodGreaterThanOrEqual, const FullType(int)),
      if (supportCountPeriodLessThanOrEqual != null) r'supportCount.lessThanOrEqual': encodeQueryParameter(_serializers, supportCountPeriodLessThanOrEqual, const FullType(int)),
      if (supportCountPeriodEquals != null) r'supportCount.equals': encodeQueryParameter(_serializers, supportCountPeriodEquals, const FullType(int)),
      if (supportCountPeriodNotEquals != null) r'supportCount.notEquals': encodeQueryParameter(_serializers, supportCountPeriodNotEquals, const FullType(int)),
      if (supportCountPeriodSpecified != null) r'supportCount.specified': encodeQueryParameter(_serializers, supportCountPeriodSpecified, const FullType(bool)),
      if (supportCountPeriodIn != null) r'supportCount.in': encodeCollectionQueryParameter<int>(_serializers, supportCountPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (supportCountPeriodNotIn != null) r'supportCount.notIn': encodeCollectionQueryParameter<int>(_serializers, supportCountPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (createdDatePeriodGreaterThan != null) r'createdDate.greaterThan': encodeQueryParameter(_serializers, createdDatePeriodGreaterThan, const FullType(DateTime)),
      if (createdDatePeriodLessThan != null) r'createdDate.lessThan': encodeQueryParameter(_serializers, createdDatePeriodLessThan, const FullType(DateTime)),
      if (createdDatePeriodGreaterThanOrEqual != null) r'createdDate.greaterThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodLessThanOrEqual != null) r'createdDate.lessThanOrEqual': encodeQueryParameter(_serializers, createdDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (createdDatePeriodEquals != null) r'createdDate.equals': encodeQueryParameter(_serializers, createdDatePeriodEquals, const FullType(DateTime)),
      if (createdDatePeriodNotEquals != null) r'createdDate.notEquals': encodeQueryParameter(_serializers, createdDatePeriodNotEquals, const FullType(DateTime)),
      if (createdDatePeriodSpecified != null) r'createdDate.specified': encodeQueryParameter(_serializers, createdDatePeriodSpecified, const FullType(bool)),
      if (createdDatePeriodIn != null) r'createdDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (createdDatePeriodNotIn != null) r'createdDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, createdDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deadlinePeriodGreaterThan != null) r'deadline.greaterThan': encodeQueryParameter(_serializers, deadlinePeriodGreaterThan, const FullType(DateTime)),
      if (deadlinePeriodLessThan != null) r'deadline.lessThan': encodeQueryParameter(_serializers, deadlinePeriodLessThan, const FullType(DateTime)),
      if (deadlinePeriodGreaterThanOrEqual != null) r'deadline.greaterThanOrEqual': encodeQueryParameter(_serializers, deadlinePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (deadlinePeriodLessThanOrEqual != null) r'deadline.lessThanOrEqual': encodeQueryParameter(_serializers, deadlinePeriodLessThanOrEqual, const FullType(DateTime)),
      if (deadlinePeriodEquals != null) r'deadline.equals': encodeQueryParameter(_serializers, deadlinePeriodEquals, const FullType(DateTime)),
      if (deadlinePeriodNotEquals != null) r'deadline.notEquals': encodeQueryParameter(_serializers, deadlinePeriodNotEquals, const FullType(DateTime)),
      if (deadlinePeriodSpecified != null) r'deadline.specified': encodeQueryParameter(_serializers, deadlinePeriodSpecified, const FullType(bool)),
      if (deadlinePeriodIn != null) r'deadline.in': encodeCollectionQueryParameter<DateTime>(_serializers, deadlinePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (deadlinePeriodNotIn != null) r'deadline.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, deadlinePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (wardIdPeriodGreaterThan != null) r'wardId.greaterThan': encodeQueryParameter(_serializers, wardIdPeriodGreaterThan, const FullType(int)),
      if (wardIdPeriodLessThan != null) r'wardId.lessThan': encodeQueryParameter(_serializers, wardIdPeriodLessThan, const FullType(int)),
      if (wardIdPeriodGreaterThanOrEqual != null) r'wardId.greaterThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (wardIdPeriodLessThanOrEqual != null) r'wardId.lessThanOrEqual': encodeQueryParameter(_serializers, wardIdPeriodLessThanOrEqual, const FullType(int)),
      if (wardIdPeriodEquals != null) r'wardId.equals': encodeQueryParameter(_serializers, wardIdPeriodEquals, const FullType(int)),
      if (wardIdPeriodNotEquals != null) r'wardId.notEquals': encodeQueryParameter(_serializers, wardIdPeriodNotEquals, const FullType(int)),
      if (wardIdPeriodSpecified != null) r'wardId.specified': encodeQueryParameter(_serializers, wardIdPeriodSpecified, const FullType(bool)),
      if (wardIdPeriodIn != null) r'wardId.in': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (wardIdPeriodNotIn != null) r'wardId.notIn': encodeCollectionQueryParameter<int>(_serializers, wardIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (proposerIdPeriodGreaterThan != null) r'proposerId.greaterThan': encodeQueryParameter(_serializers, proposerIdPeriodGreaterThan, const FullType(int)),
      if (proposerIdPeriodLessThan != null) r'proposerId.lessThan': encodeQueryParameter(_serializers, proposerIdPeriodLessThan, const FullType(int)),
      if (proposerIdPeriodGreaterThanOrEqual != null) r'proposerId.greaterThanOrEqual': encodeQueryParameter(_serializers, proposerIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (proposerIdPeriodLessThanOrEqual != null) r'proposerId.lessThanOrEqual': encodeQueryParameter(_serializers, proposerIdPeriodLessThanOrEqual, const FullType(int)),
      if (proposerIdPeriodEquals != null) r'proposerId.equals': encodeQueryParameter(_serializers, proposerIdPeriodEquals, const FullType(int)),
      if (proposerIdPeriodNotEquals != null) r'proposerId.notEquals': encodeQueryParameter(_serializers, proposerIdPeriodNotEquals, const FullType(int)),
      if (proposerIdPeriodSpecified != null) r'proposerId.specified': encodeQueryParameter(_serializers, proposerIdPeriodSpecified, const FullType(bool)),
      if (proposerIdPeriodIn != null) r'proposerId.in': encodeCollectionQueryParameter<int>(_serializers, proposerIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (proposerIdPeriodNotIn != null) r'proposerId.notIn': encodeCollectionQueryParameter<int>(_serializers, proposerIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

    BuiltList<WardProposalDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(WardProposalDTO)]),
      ) as BuiltList<WardProposalDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<WardProposalDTO>>(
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
    final _path = r'/api/ward-proposals/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WardProposalDTO),
      ) as WardProposalDTO;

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
    final _path = r'/api/ward-proposals/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(WardProposalDTO);
      _bodyData = _serializers.serialize(wardProposalDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WardProposalDTO),
      ) as WardProposalDTO;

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
    final _path = r'/api/ward-proposals/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(WardProposalDTO);
      _bodyData = _serializers.serialize(wardProposalDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(WardProposalDTO),
      ) as WardProposalDTO;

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
