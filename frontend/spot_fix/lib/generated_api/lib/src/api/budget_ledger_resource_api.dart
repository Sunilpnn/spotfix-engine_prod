//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/budget_ledger_dto.dart';

class BudgetLedgerResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const BudgetLedgerResourceApi(this._dio, this._serializers);

  /// countBudgetLedgers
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
  /// * [fundSourcePeriodEquals] 
  /// * [fundSourcePeriodNotEquals] 
  /// * [fundSourcePeriodSpecified] 
  /// * [fundSourcePeriodIn] 
  /// * [fundSourcePeriodNotIn] 
  /// * [sanctionOrderNumberPeriodContains] 
  /// * [sanctionOrderNumberPeriodDoesNotContain] 
  /// * [sanctionOrderNumberPeriodEquals] 
  /// * [sanctionOrderNumberPeriodNotEquals] 
  /// * [sanctionOrderNumberPeriodSpecified] 
  /// * [sanctionOrderNumberPeriodIn] 
  /// * [sanctionOrderNumberPeriodNotIn] 
  /// * [allocatedAmountPeriodGreaterThan] 
  /// * [allocatedAmountPeriodLessThan] 
  /// * [allocatedAmountPeriodGreaterThanOrEqual] 
  /// * [allocatedAmountPeriodLessThanOrEqual] 
  /// * [allocatedAmountPeriodEquals] 
  /// * [allocatedAmountPeriodNotEquals] 
  /// * [allocatedAmountPeriodSpecified] 
  /// * [allocatedAmountPeriodIn] 
  /// * [allocatedAmountPeriodNotIn] 
  /// * [disbursedAmountPeriodGreaterThan] 
  /// * [disbursedAmountPeriodLessThan] 
  /// * [disbursedAmountPeriodGreaterThanOrEqual] 
  /// * [disbursedAmountPeriodLessThanOrEqual] 
  /// * [disbursedAmountPeriodEquals] 
  /// * [disbursedAmountPeriodNotEquals] 
  /// * [disbursedAmountPeriodSpecified] 
  /// * [disbursedAmountPeriodIn] 
  /// * [disbursedAmountPeriodNotIn] 
  /// * [transactionDatePeriodGreaterThan] 
  /// * [transactionDatePeriodLessThan] 
  /// * [transactionDatePeriodGreaterThanOrEqual] 
  /// * [transactionDatePeriodLessThanOrEqual] 
  /// * [transactionDatePeriodEquals] 
  /// * [transactionDatePeriodNotEquals] 
  /// * [transactionDatePeriodSpecified] 
  /// * [transactionDatePeriodIn] 
  /// * [transactionDatePeriodNotIn] 
  /// * [contractorNamePeriodContains] 
  /// * [contractorNamePeriodDoesNotContain] 
  /// * [contractorNamePeriodEquals] 
  /// * [contractorNamePeriodNotEquals] 
  /// * [contractorNamePeriodSpecified] 
  /// * [contractorNamePeriodIn] 
  /// * [contractorNamePeriodNotIn] 
  /// * [contractorPanOrGstinPeriodContains] 
  /// * [contractorPanOrGstinPeriodDoesNotContain] 
  /// * [contractorPanOrGstinPeriodEquals] 
  /// * [contractorPanOrGstinPeriodNotEquals] 
  /// * [contractorPanOrGstinPeriodSpecified] 
  /// * [contractorPanOrGstinPeriodIn] 
  /// * [contractorPanOrGstinPeriodNotIn] 
  /// * [invoiceUrlPeriodContains] 
  /// * [invoiceUrlPeriodDoesNotContain] 
  /// * [invoiceUrlPeriodEquals] 
  /// * [invoiceUrlPeriodNotEquals] 
  /// * [invoiceUrlPeriodSpecified] 
  /// * [invoiceUrlPeriodIn] 
  /// * [invoiceUrlPeriodNotIn] 
  /// * [workPlanIdPeriodGreaterThan] 
  /// * [workPlanIdPeriodLessThan] 
  /// * [workPlanIdPeriodGreaterThanOrEqual] 
  /// * [workPlanIdPeriodLessThanOrEqual] 
  /// * [workPlanIdPeriodEquals] 
  /// * [workPlanIdPeriodNotEquals] 
  /// * [workPlanIdPeriodSpecified] 
  /// * [workPlanIdPeriodIn] 
  /// * [workPlanIdPeriodNotIn] 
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
  Future<Response<int>> countBudgetLedgers({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? fundSourcePeriodEquals,
    String? fundSourcePeriodNotEquals,
    bool? fundSourcePeriodSpecified,
    BuiltList<String>? fundSourcePeriodIn,
    BuiltList<String>? fundSourcePeriodNotIn,
    String? sanctionOrderNumberPeriodContains,
    String? sanctionOrderNumberPeriodDoesNotContain,
    String? sanctionOrderNumberPeriodEquals,
    String? sanctionOrderNumberPeriodNotEquals,
    bool? sanctionOrderNumberPeriodSpecified,
    BuiltList<String>? sanctionOrderNumberPeriodIn,
    BuiltList<String>? sanctionOrderNumberPeriodNotIn,
    num? allocatedAmountPeriodGreaterThan,
    num? allocatedAmountPeriodLessThan,
    num? allocatedAmountPeriodGreaterThanOrEqual,
    num? allocatedAmountPeriodLessThanOrEqual,
    num? allocatedAmountPeriodEquals,
    num? allocatedAmountPeriodNotEquals,
    bool? allocatedAmountPeriodSpecified,
    BuiltList<num>? allocatedAmountPeriodIn,
    BuiltList<num>? allocatedAmountPeriodNotIn,
    num? disbursedAmountPeriodGreaterThan,
    num? disbursedAmountPeriodLessThan,
    num? disbursedAmountPeriodGreaterThanOrEqual,
    num? disbursedAmountPeriodLessThanOrEqual,
    num? disbursedAmountPeriodEquals,
    num? disbursedAmountPeriodNotEquals,
    bool? disbursedAmountPeriodSpecified,
    BuiltList<num>? disbursedAmountPeriodIn,
    BuiltList<num>? disbursedAmountPeriodNotIn,
    DateTime? transactionDatePeriodGreaterThan,
    DateTime? transactionDatePeriodLessThan,
    DateTime? transactionDatePeriodGreaterThanOrEqual,
    DateTime? transactionDatePeriodLessThanOrEqual,
    DateTime? transactionDatePeriodEquals,
    DateTime? transactionDatePeriodNotEquals,
    bool? transactionDatePeriodSpecified,
    BuiltList<DateTime>? transactionDatePeriodIn,
    BuiltList<DateTime>? transactionDatePeriodNotIn,
    String? contractorNamePeriodContains,
    String? contractorNamePeriodDoesNotContain,
    String? contractorNamePeriodEquals,
    String? contractorNamePeriodNotEquals,
    bool? contractorNamePeriodSpecified,
    BuiltList<String>? contractorNamePeriodIn,
    BuiltList<String>? contractorNamePeriodNotIn,
    String? contractorPanOrGstinPeriodContains,
    String? contractorPanOrGstinPeriodDoesNotContain,
    String? contractorPanOrGstinPeriodEquals,
    String? contractorPanOrGstinPeriodNotEquals,
    bool? contractorPanOrGstinPeriodSpecified,
    BuiltList<String>? contractorPanOrGstinPeriodIn,
    BuiltList<String>? contractorPanOrGstinPeriodNotIn,
    String? invoiceUrlPeriodContains,
    String? invoiceUrlPeriodDoesNotContain,
    String? invoiceUrlPeriodEquals,
    String? invoiceUrlPeriodNotEquals,
    bool? invoiceUrlPeriodSpecified,
    BuiltList<String>? invoiceUrlPeriodIn,
    BuiltList<String>? invoiceUrlPeriodNotIn,
    int? workPlanIdPeriodGreaterThan,
    int? workPlanIdPeriodLessThan,
    int? workPlanIdPeriodGreaterThanOrEqual,
    int? workPlanIdPeriodLessThanOrEqual,
    int? workPlanIdPeriodEquals,
    int? workPlanIdPeriodNotEquals,
    bool? workPlanIdPeriodSpecified,
    BuiltList<int>? workPlanIdPeriodIn,
    BuiltList<int>? workPlanIdPeriodNotIn,
    bool? distinct,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/budget-ledgers/count';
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
      if (fundSourcePeriodEquals != null) r'fundSource.equals': encodeQueryParameter(_serializers, fundSourcePeriodEquals, const FullType(String)),
      if (fundSourcePeriodNotEquals != null) r'fundSource.notEquals': encodeQueryParameter(_serializers, fundSourcePeriodNotEquals, const FullType(String)),
      if (fundSourcePeriodSpecified != null) r'fundSource.specified': encodeQueryParameter(_serializers, fundSourcePeriodSpecified, const FullType(bool)),
      if (fundSourcePeriodIn != null) r'fundSource.in': encodeCollectionQueryParameter<String>(_serializers, fundSourcePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (fundSourcePeriodNotIn != null) r'fundSource.notIn': encodeCollectionQueryParameter<String>(_serializers, fundSourcePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (sanctionOrderNumberPeriodContains != null) r'sanctionOrderNumber.contains': encodeQueryParameter(_serializers, sanctionOrderNumberPeriodContains, const FullType(String)),
      if (sanctionOrderNumberPeriodDoesNotContain != null) r'sanctionOrderNumber.doesNotContain': encodeQueryParameter(_serializers, sanctionOrderNumberPeriodDoesNotContain, const FullType(String)),
      if (sanctionOrderNumberPeriodEquals != null) r'sanctionOrderNumber.equals': encodeQueryParameter(_serializers, sanctionOrderNumberPeriodEquals, const FullType(String)),
      if (sanctionOrderNumberPeriodNotEquals != null) r'sanctionOrderNumber.notEquals': encodeQueryParameter(_serializers, sanctionOrderNumberPeriodNotEquals, const FullType(String)),
      if (sanctionOrderNumberPeriodSpecified != null) r'sanctionOrderNumber.specified': encodeQueryParameter(_serializers, sanctionOrderNumberPeriodSpecified, const FullType(bool)),
      if (sanctionOrderNumberPeriodIn != null) r'sanctionOrderNumber.in': encodeCollectionQueryParameter<String>(_serializers, sanctionOrderNumberPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (sanctionOrderNumberPeriodNotIn != null) r'sanctionOrderNumber.notIn': encodeCollectionQueryParameter<String>(_serializers, sanctionOrderNumberPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (allocatedAmountPeriodGreaterThan != null) r'allocatedAmount.greaterThan': encodeQueryParameter(_serializers, allocatedAmountPeriodGreaterThan, const FullType(num)),
      if (allocatedAmountPeriodLessThan != null) r'allocatedAmount.lessThan': encodeQueryParameter(_serializers, allocatedAmountPeriodLessThan, const FullType(num)),
      if (allocatedAmountPeriodGreaterThanOrEqual != null) r'allocatedAmount.greaterThanOrEqual': encodeQueryParameter(_serializers, allocatedAmountPeriodGreaterThanOrEqual, const FullType(num)),
      if (allocatedAmountPeriodLessThanOrEqual != null) r'allocatedAmount.lessThanOrEqual': encodeQueryParameter(_serializers, allocatedAmountPeriodLessThanOrEqual, const FullType(num)),
      if (allocatedAmountPeriodEquals != null) r'allocatedAmount.equals': encodeQueryParameter(_serializers, allocatedAmountPeriodEquals, const FullType(num)),
      if (allocatedAmountPeriodNotEquals != null) r'allocatedAmount.notEquals': encodeQueryParameter(_serializers, allocatedAmountPeriodNotEquals, const FullType(num)),
      if (allocatedAmountPeriodSpecified != null) r'allocatedAmount.specified': encodeQueryParameter(_serializers, allocatedAmountPeriodSpecified, const FullType(bool)),
      if (allocatedAmountPeriodIn != null) r'allocatedAmount.in': encodeCollectionQueryParameter<num>(_serializers, allocatedAmountPeriodIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (allocatedAmountPeriodNotIn != null) r'allocatedAmount.notIn': encodeCollectionQueryParameter<num>(_serializers, allocatedAmountPeriodNotIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (disbursedAmountPeriodGreaterThan != null) r'disbursedAmount.greaterThan': encodeQueryParameter(_serializers, disbursedAmountPeriodGreaterThan, const FullType(num)),
      if (disbursedAmountPeriodLessThan != null) r'disbursedAmount.lessThan': encodeQueryParameter(_serializers, disbursedAmountPeriodLessThan, const FullType(num)),
      if (disbursedAmountPeriodGreaterThanOrEqual != null) r'disbursedAmount.greaterThanOrEqual': encodeQueryParameter(_serializers, disbursedAmountPeriodGreaterThanOrEqual, const FullType(num)),
      if (disbursedAmountPeriodLessThanOrEqual != null) r'disbursedAmount.lessThanOrEqual': encodeQueryParameter(_serializers, disbursedAmountPeriodLessThanOrEqual, const FullType(num)),
      if (disbursedAmountPeriodEquals != null) r'disbursedAmount.equals': encodeQueryParameter(_serializers, disbursedAmountPeriodEquals, const FullType(num)),
      if (disbursedAmountPeriodNotEquals != null) r'disbursedAmount.notEquals': encodeQueryParameter(_serializers, disbursedAmountPeriodNotEquals, const FullType(num)),
      if (disbursedAmountPeriodSpecified != null) r'disbursedAmount.specified': encodeQueryParameter(_serializers, disbursedAmountPeriodSpecified, const FullType(bool)),
      if (disbursedAmountPeriodIn != null) r'disbursedAmount.in': encodeCollectionQueryParameter<num>(_serializers, disbursedAmountPeriodIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (disbursedAmountPeriodNotIn != null) r'disbursedAmount.notIn': encodeCollectionQueryParameter<num>(_serializers, disbursedAmountPeriodNotIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (transactionDatePeriodGreaterThan != null) r'transactionDate.greaterThan': encodeQueryParameter(_serializers, transactionDatePeriodGreaterThan, const FullType(DateTime)),
      if (transactionDatePeriodLessThan != null) r'transactionDate.lessThan': encodeQueryParameter(_serializers, transactionDatePeriodLessThan, const FullType(DateTime)),
      if (transactionDatePeriodGreaterThanOrEqual != null) r'transactionDate.greaterThanOrEqual': encodeQueryParameter(_serializers, transactionDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (transactionDatePeriodLessThanOrEqual != null) r'transactionDate.lessThanOrEqual': encodeQueryParameter(_serializers, transactionDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (transactionDatePeriodEquals != null) r'transactionDate.equals': encodeQueryParameter(_serializers, transactionDatePeriodEquals, const FullType(DateTime)),
      if (transactionDatePeriodNotEquals != null) r'transactionDate.notEquals': encodeQueryParameter(_serializers, transactionDatePeriodNotEquals, const FullType(DateTime)),
      if (transactionDatePeriodSpecified != null) r'transactionDate.specified': encodeQueryParameter(_serializers, transactionDatePeriodSpecified, const FullType(bool)),
      if (transactionDatePeriodIn != null) r'transactionDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, transactionDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (transactionDatePeriodNotIn != null) r'transactionDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, transactionDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (contractorNamePeriodContains != null) r'contractorName.contains': encodeQueryParameter(_serializers, contractorNamePeriodContains, const FullType(String)),
      if (contractorNamePeriodDoesNotContain != null) r'contractorName.doesNotContain': encodeQueryParameter(_serializers, contractorNamePeriodDoesNotContain, const FullType(String)),
      if (contractorNamePeriodEquals != null) r'contractorName.equals': encodeQueryParameter(_serializers, contractorNamePeriodEquals, const FullType(String)),
      if (contractorNamePeriodNotEquals != null) r'contractorName.notEquals': encodeQueryParameter(_serializers, contractorNamePeriodNotEquals, const FullType(String)),
      if (contractorNamePeriodSpecified != null) r'contractorName.specified': encodeQueryParameter(_serializers, contractorNamePeriodSpecified, const FullType(bool)),
      if (contractorNamePeriodIn != null) r'contractorName.in': encodeCollectionQueryParameter<String>(_serializers, contractorNamePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contractorNamePeriodNotIn != null) r'contractorName.notIn': encodeCollectionQueryParameter<String>(_serializers, contractorNamePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contractorPanOrGstinPeriodContains != null) r'contractorPanOrGstin.contains': encodeQueryParameter(_serializers, contractorPanOrGstinPeriodContains, const FullType(String)),
      if (contractorPanOrGstinPeriodDoesNotContain != null) r'contractorPanOrGstin.doesNotContain': encodeQueryParameter(_serializers, contractorPanOrGstinPeriodDoesNotContain, const FullType(String)),
      if (contractorPanOrGstinPeriodEquals != null) r'contractorPanOrGstin.equals': encodeQueryParameter(_serializers, contractorPanOrGstinPeriodEquals, const FullType(String)),
      if (contractorPanOrGstinPeriodNotEquals != null) r'contractorPanOrGstin.notEquals': encodeQueryParameter(_serializers, contractorPanOrGstinPeriodNotEquals, const FullType(String)),
      if (contractorPanOrGstinPeriodSpecified != null) r'contractorPanOrGstin.specified': encodeQueryParameter(_serializers, contractorPanOrGstinPeriodSpecified, const FullType(bool)),
      if (contractorPanOrGstinPeriodIn != null) r'contractorPanOrGstin.in': encodeCollectionQueryParameter<String>(_serializers, contractorPanOrGstinPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contractorPanOrGstinPeriodNotIn != null) r'contractorPanOrGstin.notIn': encodeCollectionQueryParameter<String>(_serializers, contractorPanOrGstinPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (invoiceUrlPeriodContains != null) r'invoiceUrl.contains': encodeQueryParameter(_serializers, invoiceUrlPeriodContains, const FullType(String)),
      if (invoiceUrlPeriodDoesNotContain != null) r'invoiceUrl.doesNotContain': encodeQueryParameter(_serializers, invoiceUrlPeriodDoesNotContain, const FullType(String)),
      if (invoiceUrlPeriodEquals != null) r'invoiceUrl.equals': encodeQueryParameter(_serializers, invoiceUrlPeriodEquals, const FullType(String)),
      if (invoiceUrlPeriodNotEquals != null) r'invoiceUrl.notEquals': encodeQueryParameter(_serializers, invoiceUrlPeriodNotEquals, const FullType(String)),
      if (invoiceUrlPeriodSpecified != null) r'invoiceUrl.specified': encodeQueryParameter(_serializers, invoiceUrlPeriodSpecified, const FullType(bool)),
      if (invoiceUrlPeriodIn != null) r'invoiceUrl.in': encodeCollectionQueryParameter<String>(_serializers, invoiceUrlPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (invoiceUrlPeriodNotIn != null) r'invoiceUrl.notIn': encodeCollectionQueryParameter<String>(_serializers, invoiceUrlPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (workPlanIdPeriodGreaterThan != null) r'workPlanId.greaterThan': encodeQueryParameter(_serializers, workPlanIdPeriodGreaterThan, const FullType(int)),
      if (workPlanIdPeriodLessThan != null) r'workPlanId.lessThan': encodeQueryParameter(_serializers, workPlanIdPeriodLessThan, const FullType(int)),
      if (workPlanIdPeriodGreaterThanOrEqual != null) r'workPlanId.greaterThanOrEqual': encodeQueryParameter(_serializers, workPlanIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (workPlanIdPeriodLessThanOrEqual != null) r'workPlanId.lessThanOrEqual': encodeQueryParameter(_serializers, workPlanIdPeriodLessThanOrEqual, const FullType(int)),
      if (workPlanIdPeriodEquals != null) r'workPlanId.equals': encodeQueryParameter(_serializers, workPlanIdPeriodEquals, const FullType(int)),
      if (workPlanIdPeriodNotEquals != null) r'workPlanId.notEquals': encodeQueryParameter(_serializers, workPlanIdPeriodNotEquals, const FullType(int)),
      if (workPlanIdPeriodSpecified != null) r'workPlanId.specified': encodeQueryParameter(_serializers, workPlanIdPeriodSpecified, const FullType(bool)),
      if (workPlanIdPeriodIn != null) r'workPlanId.in': encodeCollectionQueryParameter<int>(_serializers, workPlanIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (workPlanIdPeriodNotIn != null) r'workPlanId.notIn': encodeCollectionQueryParameter<int>(_serializers, workPlanIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

  /// createBudgetLedger
  /// 
  ///
  /// Parameters:
  /// * [budgetLedgerDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BudgetLedgerDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BudgetLedgerDTO>> createBudgetLedger({ 
    required BudgetLedgerDTO budgetLedgerDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/budget-ledgers';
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
      const _type = FullType(BudgetLedgerDTO);
      _bodyData = _serializers.serialize(budgetLedgerDTO, specifiedType: _type);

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

    BudgetLedgerDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BudgetLedgerDTO),
      ) as BudgetLedgerDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BudgetLedgerDTO>(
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

  /// deleteBudgetLedger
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
  Future<Response<void>> deleteBudgetLedger({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/budget-ledgers/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

  /// getAllBudgetLedgers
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
  /// * [fundSourcePeriodEquals] 
  /// * [fundSourcePeriodNotEquals] 
  /// * [fundSourcePeriodSpecified] 
  /// * [fundSourcePeriodIn] 
  /// * [fundSourcePeriodNotIn] 
  /// * [sanctionOrderNumberPeriodContains] 
  /// * [sanctionOrderNumberPeriodDoesNotContain] 
  /// * [sanctionOrderNumberPeriodEquals] 
  /// * [sanctionOrderNumberPeriodNotEquals] 
  /// * [sanctionOrderNumberPeriodSpecified] 
  /// * [sanctionOrderNumberPeriodIn] 
  /// * [sanctionOrderNumberPeriodNotIn] 
  /// * [allocatedAmountPeriodGreaterThan] 
  /// * [allocatedAmountPeriodLessThan] 
  /// * [allocatedAmountPeriodGreaterThanOrEqual] 
  /// * [allocatedAmountPeriodLessThanOrEqual] 
  /// * [allocatedAmountPeriodEquals] 
  /// * [allocatedAmountPeriodNotEquals] 
  /// * [allocatedAmountPeriodSpecified] 
  /// * [allocatedAmountPeriodIn] 
  /// * [allocatedAmountPeriodNotIn] 
  /// * [disbursedAmountPeriodGreaterThan] 
  /// * [disbursedAmountPeriodLessThan] 
  /// * [disbursedAmountPeriodGreaterThanOrEqual] 
  /// * [disbursedAmountPeriodLessThanOrEqual] 
  /// * [disbursedAmountPeriodEquals] 
  /// * [disbursedAmountPeriodNotEquals] 
  /// * [disbursedAmountPeriodSpecified] 
  /// * [disbursedAmountPeriodIn] 
  /// * [disbursedAmountPeriodNotIn] 
  /// * [transactionDatePeriodGreaterThan] 
  /// * [transactionDatePeriodLessThan] 
  /// * [transactionDatePeriodGreaterThanOrEqual] 
  /// * [transactionDatePeriodLessThanOrEqual] 
  /// * [transactionDatePeriodEquals] 
  /// * [transactionDatePeriodNotEquals] 
  /// * [transactionDatePeriodSpecified] 
  /// * [transactionDatePeriodIn] 
  /// * [transactionDatePeriodNotIn] 
  /// * [contractorNamePeriodContains] 
  /// * [contractorNamePeriodDoesNotContain] 
  /// * [contractorNamePeriodEquals] 
  /// * [contractorNamePeriodNotEquals] 
  /// * [contractorNamePeriodSpecified] 
  /// * [contractorNamePeriodIn] 
  /// * [contractorNamePeriodNotIn] 
  /// * [contractorPanOrGstinPeriodContains] 
  /// * [contractorPanOrGstinPeriodDoesNotContain] 
  /// * [contractorPanOrGstinPeriodEquals] 
  /// * [contractorPanOrGstinPeriodNotEquals] 
  /// * [contractorPanOrGstinPeriodSpecified] 
  /// * [contractorPanOrGstinPeriodIn] 
  /// * [contractorPanOrGstinPeriodNotIn] 
  /// * [invoiceUrlPeriodContains] 
  /// * [invoiceUrlPeriodDoesNotContain] 
  /// * [invoiceUrlPeriodEquals] 
  /// * [invoiceUrlPeriodNotEquals] 
  /// * [invoiceUrlPeriodSpecified] 
  /// * [invoiceUrlPeriodIn] 
  /// * [invoiceUrlPeriodNotIn] 
  /// * [workPlanIdPeriodGreaterThan] 
  /// * [workPlanIdPeriodLessThan] 
  /// * [workPlanIdPeriodGreaterThanOrEqual] 
  /// * [workPlanIdPeriodLessThanOrEqual] 
  /// * [workPlanIdPeriodEquals] 
  /// * [workPlanIdPeriodNotEquals] 
  /// * [workPlanIdPeriodSpecified] 
  /// * [workPlanIdPeriodIn] 
  /// * [workPlanIdPeriodNotIn] 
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<BudgetLedgerDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<BudgetLedgerDTO>>> getAllBudgetLedgers({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? fundSourcePeriodEquals,
    String? fundSourcePeriodNotEquals,
    bool? fundSourcePeriodSpecified,
    BuiltList<String>? fundSourcePeriodIn,
    BuiltList<String>? fundSourcePeriodNotIn,
    String? sanctionOrderNumberPeriodContains,
    String? sanctionOrderNumberPeriodDoesNotContain,
    String? sanctionOrderNumberPeriodEquals,
    String? sanctionOrderNumberPeriodNotEquals,
    bool? sanctionOrderNumberPeriodSpecified,
    BuiltList<String>? sanctionOrderNumberPeriodIn,
    BuiltList<String>? sanctionOrderNumberPeriodNotIn,
    num? allocatedAmountPeriodGreaterThan,
    num? allocatedAmountPeriodLessThan,
    num? allocatedAmountPeriodGreaterThanOrEqual,
    num? allocatedAmountPeriodLessThanOrEqual,
    num? allocatedAmountPeriodEquals,
    num? allocatedAmountPeriodNotEquals,
    bool? allocatedAmountPeriodSpecified,
    BuiltList<num>? allocatedAmountPeriodIn,
    BuiltList<num>? allocatedAmountPeriodNotIn,
    num? disbursedAmountPeriodGreaterThan,
    num? disbursedAmountPeriodLessThan,
    num? disbursedAmountPeriodGreaterThanOrEqual,
    num? disbursedAmountPeriodLessThanOrEqual,
    num? disbursedAmountPeriodEquals,
    num? disbursedAmountPeriodNotEquals,
    bool? disbursedAmountPeriodSpecified,
    BuiltList<num>? disbursedAmountPeriodIn,
    BuiltList<num>? disbursedAmountPeriodNotIn,
    DateTime? transactionDatePeriodGreaterThan,
    DateTime? transactionDatePeriodLessThan,
    DateTime? transactionDatePeriodGreaterThanOrEqual,
    DateTime? transactionDatePeriodLessThanOrEqual,
    DateTime? transactionDatePeriodEquals,
    DateTime? transactionDatePeriodNotEquals,
    bool? transactionDatePeriodSpecified,
    BuiltList<DateTime>? transactionDatePeriodIn,
    BuiltList<DateTime>? transactionDatePeriodNotIn,
    String? contractorNamePeriodContains,
    String? contractorNamePeriodDoesNotContain,
    String? contractorNamePeriodEquals,
    String? contractorNamePeriodNotEquals,
    bool? contractorNamePeriodSpecified,
    BuiltList<String>? contractorNamePeriodIn,
    BuiltList<String>? contractorNamePeriodNotIn,
    String? contractorPanOrGstinPeriodContains,
    String? contractorPanOrGstinPeriodDoesNotContain,
    String? contractorPanOrGstinPeriodEquals,
    String? contractorPanOrGstinPeriodNotEquals,
    bool? contractorPanOrGstinPeriodSpecified,
    BuiltList<String>? contractorPanOrGstinPeriodIn,
    BuiltList<String>? contractorPanOrGstinPeriodNotIn,
    String? invoiceUrlPeriodContains,
    String? invoiceUrlPeriodDoesNotContain,
    String? invoiceUrlPeriodEquals,
    String? invoiceUrlPeriodNotEquals,
    bool? invoiceUrlPeriodSpecified,
    BuiltList<String>? invoiceUrlPeriodIn,
    BuiltList<String>? invoiceUrlPeriodNotIn,
    int? workPlanIdPeriodGreaterThan,
    int? workPlanIdPeriodLessThan,
    int? workPlanIdPeriodGreaterThanOrEqual,
    int? workPlanIdPeriodLessThanOrEqual,
    int? workPlanIdPeriodEquals,
    int? workPlanIdPeriodNotEquals,
    bool? workPlanIdPeriodSpecified,
    BuiltList<int>? workPlanIdPeriodIn,
    BuiltList<int>? workPlanIdPeriodNotIn,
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
    final _path = r'/api/budget-ledgers';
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
      if (fundSourcePeriodEquals != null) r'fundSource.equals': encodeQueryParameter(_serializers, fundSourcePeriodEquals, const FullType(String)),
      if (fundSourcePeriodNotEquals != null) r'fundSource.notEquals': encodeQueryParameter(_serializers, fundSourcePeriodNotEquals, const FullType(String)),
      if (fundSourcePeriodSpecified != null) r'fundSource.specified': encodeQueryParameter(_serializers, fundSourcePeriodSpecified, const FullType(bool)),
      if (fundSourcePeriodIn != null) r'fundSource.in': encodeCollectionQueryParameter<String>(_serializers, fundSourcePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (fundSourcePeriodNotIn != null) r'fundSource.notIn': encodeCollectionQueryParameter<String>(_serializers, fundSourcePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (sanctionOrderNumberPeriodContains != null) r'sanctionOrderNumber.contains': encodeQueryParameter(_serializers, sanctionOrderNumberPeriodContains, const FullType(String)),
      if (sanctionOrderNumberPeriodDoesNotContain != null) r'sanctionOrderNumber.doesNotContain': encodeQueryParameter(_serializers, sanctionOrderNumberPeriodDoesNotContain, const FullType(String)),
      if (sanctionOrderNumberPeriodEquals != null) r'sanctionOrderNumber.equals': encodeQueryParameter(_serializers, sanctionOrderNumberPeriodEquals, const FullType(String)),
      if (sanctionOrderNumberPeriodNotEquals != null) r'sanctionOrderNumber.notEquals': encodeQueryParameter(_serializers, sanctionOrderNumberPeriodNotEquals, const FullType(String)),
      if (sanctionOrderNumberPeriodSpecified != null) r'sanctionOrderNumber.specified': encodeQueryParameter(_serializers, sanctionOrderNumberPeriodSpecified, const FullType(bool)),
      if (sanctionOrderNumberPeriodIn != null) r'sanctionOrderNumber.in': encodeCollectionQueryParameter<String>(_serializers, sanctionOrderNumberPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (sanctionOrderNumberPeriodNotIn != null) r'sanctionOrderNumber.notIn': encodeCollectionQueryParameter<String>(_serializers, sanctionOrderNumberPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (allocatedAmountPeriodGreaterThan != null) r'allocatedAmount.greaterThan': encodeQueryParameter(_serializers, allocatedAmountPeriodGreaterThan, const FullType(num)),
      if (allocatedAmountPeriodLessThan != null) r'allocatedAmount.lessThan': encodeQueryParameter(_serializers, allocatedAmountPeriodLessThan, const FullType(num)),
      if (allocatedAmountPeriodGreaterThanOrEqual != null) r'allocatedAmount.greaterThanOrEqual': encodeQueryParameter(_serializers, allocatedAmountPeriodGreaterThanOrEqual, const FullType(num)),
      if (allocatedAmountPeriodLessThanOrEqual != null) r'allocatedAmount.lessThanOrEqual': encodeQueryParameter(_serializers, allocatedAmountPeriodLessThanOrEqual, const FullType(num)),
      if (allocatedAmountPeriodEquals != null) r'allocatedAmount.equals': encodeQueryParameter(_serializers, allocatedAmountPeriodEquals, const FullType(num)),
      if (allocatedAmountPeriodNotEquals != null) r'allocatedAmount.notEquals': encodeQueryParameter(_serializers, allocatedAmountPeriodNotEquals, const FullType(num)),
      if (allocatedAmountPeriodSpecified != null) r'allocatedAmount.specified': encodeQueryParameter(_serializers, allocatedAmountPeriodSpecified, const FullType(bool)),
      if (allocatedAmountPeriodIn != null) r'allocatedAmount.in': encodeCollectionQueryParameter<num>(_serializers, allocatedAmountPeriodIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (allocatedAmountPeriodNotIn != null) r'allocatedAmount.notIn': encodeCollectionQueryParameter<num>(_serializers, allocatedAmountPeriodNotIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (disbursedAmountPeriodGreaterThan != null) r'disbursedAmount.greaterThan': encodeQueryParameter(_serializers, disbursedAmountPeriodGreaterThan, const FullType(num)),
      if (disbursedAmountPeriodLessThan != null) r'disbursedAmount.lessThan': encodeQueryParameter(_serializers, disbursedAmountPeriodLessThan, const FullType(num)),
      if (disbursedAmountPeriodGreaterThanOrEqual != null) r'disbursedAmount.greaterThanOrEqual': encodeQueryParameter(_serializers, disbursedAmountPeriodGreaterThanOrEqual, const FullType(num)),
      if (disbursedAmountPeriodLessThanOrEqual != null) r'disbursedAmount.lessThanOrEqual': encodeQueryParameter(_serializers, disbursedAmountPeriodLessThanOrEqual, const FullType(num)),
      if (disbursedAmountPeriodEquals != null) r'disbursedAmount.equals': encodeQueryParameter(_serializers, disbursedAmountPeriodEquals, const FullType(num)),
      if (disbursedAmountPeriodNotEquals != null) r'disbursedAmount.notEquals': encodeQueryParameter(_serializers, disbursedAmountPeriodNotEquals, const FullType(num)),
      if (disbursedAmountPeriodSpecified != null) r'disbursedAmount.specified': encodeQueryParameter(_serializers, disbursedAmountPeriodSpecified, const FullType(bool)),
      if (disbursedAmountPeriodIn != null) r'disbursedAmount.in': encodeCollectionQueryParameter<num>(_serializers, disbursedAmountPeriodIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (disbursedAmountPeriodNotIn != null) r'disbursedAmount.notIn': encodeCollectionQueryParameter<num>(_serializers, disbursedAmountPeriodNotIn, const FullType(BuiltList, [FullType(num)]), format: ListFormat.multi,),
      if (transactionDatePeriodGreaterThan != null) r'transactionDate.greaterThan': encodeQueryParameter(_serializers, transactionDatePeriodGreaterThan, const FullType(DateTime)),
      if (transactionDatePeriodLessThan != null) r'transactionDate.lessThan': encodeQueryParameter(_serializers, transactionDatePeriodLessThan, const FullType(DateTime)),
      if (transactionDatePeriodGreaterThanOrEqual != null) r'transactionDate.greaterThanOrEqual': encodeQueryParameter(_serializers, transactionDatePeriodGreaterThanOrEqual, const FullType(DateTime)),
      if (transactionDatePeriodLessThanOrEqual != null) r'transactionDate.lessThanOrEqual': encodeQueryParameter(_serializers, transactionDatePeriodLessThanOrEqual, const FullType(DateTime)),
      if (transactionDatePeriodEquals != null) r'transactionDate.equals': encodeQueryParameter(_serializers, transactionDatePeriodEquals, const FullType(DateTime)),
      if (transactionDatePeriodNotEquals != null) r'transactionDate.notEquals': encodeQueryParameter(_serializers, transactionDatePeriodNotEquals, const FullType(DateTime)),
      if (transactionDatePeriodSpecified != null) r'transactionDate.specified': encodeQueryParameter(_serializers, transactionDatePeriodSpecified, const FullType(bool)),
      if (transactionDatePeriodIn != null) r'transactionDate.in': encodeCollectionQueryParameter<DateTime>(_serializers, transactionDatePeriodIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (transactionDatePeriodNotIn != null) r'transactionDate.notIn': encodeCollectionQueryParameter<DateTime>(_serializers, transactionDatePeriodNotIn, const FullType(BuiltList, [FullType(DateTime)]), format: ListFormat.multi,),
      if (contractorNamePeriodContains != null) r'contractorName.contains': encodeQueryParameter(_serializers, contractorNamePeriodContains, const FullType(String)),
      if (contractorNamePeriodDoesNotContain != null) r'contractorName.doesNotContain': encodeQueryParameter(_serializers, contractorNamePeriodDoesNotContain, const FullType(String)),
      if (contractorNamePeriodEquals != null) r'contractorName.equals': encodeQueryParameter(_serializers, contractorNamePeriodEquals, const FullType(String)),
      if (contractorNamePeriodNotEquals != null) r'contractorName.notEquals': encodeQueryParameter(_serializers, contractorNamePeriodNotEquals, const FullType(String)),
      if (contractorNamePeriodSpecified != null) r'contractorName.specified': encodeQueryParameter(_serializers, contractorNamePeriodSpecified, const FullType(bool)),
      if (contractorNamePeriodIn != null) r'contractorName.in': encodeCollectionQueryParameter<String>(_serializers, contractorNamePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contractorNamePeriodNotIn != null) r'contractorName.notIn': encodeCollectionQueryParameter<String>(_serializers, contractorNamePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contractorPanOrGstinPeriodContains != null) r'contractorPanOrGstin.contains': encodeQueryParameter(_serializers, contractorPanOrGstinPeriodContains, const FullType(String)),
      if (contractorPanOrGstinPeriodDoesNotContain != null) r'contractorPanOrGstin.doesNotContain': encodeQueryParameter(_serializers, contractorPanOrGstinPeriodDoesNotContain, const FullType(String)),
      if (contractorPanOrGstinPeriodEquals != null) r'contractorPanOrGstin.equals': encodeQueryParameter(_serializers, contractorPanOrGstinPeriodEquals, const FullType(String)),
      if (contractorPanOrGstinPeriodNotEquals != null) r'contractorPanOrGstin.notEquals': encodeQueryParameter(_serializers, contractorPanOrGstinPeriodNotEquals, const FullType(String)),
      if (contractorPanOrGstinPeriodSpecified != null) r'contractorPanOrGstin.specified': encodeQueryParameter(_serializers, contractorPanOrGstinPeriodSpecified, const FullType(bool)),
      if (contractorPanOrGstinPeriodIn != null) r'contractorPanOrGstin.in': encodeCollectionQueryParameter<String>(_serializers, contractorPanOrGstinPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contractorPanOrGstinPeriodNotIn != null) r'contractorPanOrGstin.notIn': encodeCollectionQueryParameter<String>(_serializers, contractorPanOrGstinPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (invoiceUrlPeriodContains != null) r'invoiceUrl.contains': encodeQueryParameter(_serializers, invoiceUrlPeriodContains, const FullType(String)),
      if (invoiceUrlPeriodDoesNotContain != null) r'invoiceUrl.doesNotContain': encodeQueryParameter(_serializers, invoiceUrlPeriodDoesNotContain, const FullType(String)),
      if (invoiceUrlPeriodEquals != null) r'invoiceUrl.equals': encodeQueryParameter(_serializers, invoiceUrlPeriodEquals, const FullType(String)),
      if (invoiceUrlPeriodNotEquals != null) r'invoiceUrl.notEquals': encodeQueryParameter(_serializers, invoiceUrlPeriodNotEquals, const FullType(String)),
      if (invoiceUrlPeriodSpecified != null) r'invoiceUrl.specified': encodeQueryParameter(_serializers, invoiceUrlPeriodSpecified, const FullType(bool)),
      if (invoiceUrlPeriodIn != null) r'invoiceUrl.in': encodeCollectionQueryParameter<String>(_serializers, invoiceUrlPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (invoiceUrlPeriodNotIn != null) r'invoiceUrl.notIn': encodeCollectionQueryParameter<String>(_serializers, invoiceUrlPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (workPlanIdPeriodGreaterThan != null) r'workPlanId.greaterThan': encodeQueryParameter(_serializers, workPlanIdPeriodGreaterThan, const FullType(int)),
      if (workPlanIdPeriodLessThan != null) r'workPlanId.lessThan': encodeQueryParameter(_serializers, workPlanIdPeriodLessThan, const FullType(int)),
      if (workPlanIdPeriodGreaterThanOrEqual != null) r'workPlanId.greaterThanOrEqual': encodeQueryParameter(_serializers, workPlanIdPeriodGreaterThanOrEqual, const FullType(int)),
      if (workPlanIdPeriodLessThanOrEqual != null) r'workPlanId.lessThanOrEqual': encodeQueryParameter(_serializers, workPlanIdPeriodLessThanOrEqual, const FullType(int)),
      if (workPlanIdPeriodEquals != null) r'workPlanId.equals': encodeQueryParameter(_serializers, workPlanIdPeriodEquals, const FullType(int)),
      if (workPlanIdPeriodNotEquals != null) r'workPlanId.notEquals': encodeQueryParameter(_serializers, workPlanIdPeriodNotEquals, const FullType(int)),
      if (workPlanIdPeriodSpecified != null) r'workPlanId.specified': encodeQueryParameter(_serializers, workPlanIdPeriodSpecified, const FullType(bool)),
      if (workPlanIdPeriodIn != null) r'workPlanId.in': encodeCollectionQueryParameter<int>(_serializers, workPlanIdPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (workPlanIdPeriodNotIn != null) r'workPlanId.notIn': encodeCollectionQueryParameter<int>(_serializers, workPlanIdPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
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

    BuiltList<BudgetLedgerDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(BudgetLedgerDTO)]),
      ) as BuiltList<BudgetLedgerDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<BudgetLedgerDTO>>(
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

  /// getBudgetLedger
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
  /// Returns a [Future] containing a [Response] with a [BudgetLedgerDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BudgetLedgerDTO>> getBudgetLedger({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/budget-ledgers/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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

    BudgetLedgerDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BudgetLedgerDTO),
      ) as BudgetLedgerDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BudgetLedgerDTO>(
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

  /// partialUpdateBudgetLedger
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [budgetLedgerDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BudgetLedgerDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BudgetLedgerDTO>> partialUpdateBudgetLedger({ 
    required int id,
    required BudgetLedgerDTO budgetLedgerDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/budget-ledgers/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(BudgetLedgerDTO);
      _bodyData = _serializers.serialize(budgetLedgerDTO, specifiedType: _type);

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

    BudgetLedgerDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BudgetLedgerDTO),
      ) as BudgetLedgerDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BudgetLedgerDTO>(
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

  /// updateBudgetLedger
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [budgetLedgerDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BudgetLedgerDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BudgetLedgerDTO>> updateBudgetLedger({ 
    required int id,
    required BudgetLedgerDTO budgetLedgerDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/budget-ledgers/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(BudgetLedgerDTO);
      _bodyData = _serializers.serialize(budgetLedgerDTO, specifiedType: _type);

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

    BudgetLedgerDTO? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BudgetLedgerDTO),
      ) as BudgetLedgerDTO;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BudgetLedgerDTO>(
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
