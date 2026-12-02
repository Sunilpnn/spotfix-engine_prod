//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/budget_ledger_dto.dart';

class BudgetLedgerResourceApi {

  final Dio _dio;

  const BudgetLedgerResourceApi(this._dio);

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
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? fundSourcePeriodEquals,
    String? fundSourcePeriodNotEquals,
    bool? fundSourcePeriodSpecified,
    List<String>? fundSourcePeriodIn,
    List<String>? fundSourcePeriodNotIn,
    String? sanctionOrderNumberPeriodContains,
    String? sanctionOrderNumberPeriodDoesNotContain,
    String? sanctionOrderNumberPeriodEquals,
    String? sanctionOrderNumberPeriodNotEquals,
    bool? sanctionOrderNumberPeriodSpecified,
    List<String>? sanctionOrderNumberPeriodIn,
    List<String>? sanctionOrderNumberPeriodNotIn,
    num? allocatedAmountPeriodGreaterThan,
    num? allocatedAmountPeriodLessThan,
    num? allocatedAmountPeriodGreaterThanOrEqual,
    num? allocatedAmountPeriodLessThanOrEqual,
    num? allocatedAmountPeriodEquals,
    num? allocatedAmountPeriodNotEquals,
    bool? allocatedAmountPeriodSpecified,
    List<num>? allocatedAmountPeriodIn,
    List<num>? allocatedAmountPeriodNotIn,
    num? disbursedAmountPeriodGreaterThan,
    num? disbursedAmountPeriodLessThan,
    num? disbursedAmountPeriodGreaterThanOrEqual,
    num? disbursedAmountPeriodLessThanOrEqual,
    num? disbursedAmountPeriodEquals,
    num? disbursedAmountPeriodNotEquals,
    bool? disbursedAmountPeriodSpecified,
    List<num>? disbursedAmountPeriodIn,
    List<num>? disbursedAmountPeriodNotIn,
    DateTime? transactionDatePeriodGreaterThan,
    DateTime? transactionDatePeriodLessThan,
    DateTime? transactionDatePeriodGreaterThanOrEqual,
    DateTime? transactionDatePeriodLessThanOrEqual,
    DateTime? transactionDatePeriodEquals,
    DateTime? transactionDatePeriodNotEquals,
    bool? transactionDatePeriodSpecified,
    List<DateTime>? transactionDatePeriodIn,
    List<DateTime>? transactionDatePeriodNotIn,
    String? contractorNamePeriodContains,
    String? contractorNamePeriodDoesNotContain,
    String? contractorNamePeriodEquals,
    String? contractorNamePeriodNotEquals,
    bool? contractorNamePeriodSpecified,
    List<String>? contractorNamePeriodIn,
    List<String>? contractorNamePeriodNotIn,
    String? contractorPanOrGstinPeriodContains,
    String? contractorPanOrGstinPeriodDoesNotContain,
    String? contractorPanOrGstinPeriodEquals,
    String? contractorPanOrGstinPeriodNotEquals,
    bool? contractorPanOrGstinPeriodSpecified,
    List<String>? contractorPanOrGstinPeriodIn,
    List<String>? contractorPanOrGstinPeriodNotIn,
    String? invoiceUrlPeriodContains,
    String? invoiceUrlPeriodDoesNotContain,
    String? invoiceUrlPeriodEquals,
    String? invoiceUrlPeriodNotEquals,
    bool? invoiceUrlPeriodSpecified,
    List<String>? invoiceUrlPeriodIn,
    List<String>? invoiceUrlPeriodNotIn,
    int? workPlanIdPeriodGreaterThan,
    int? workPlanIdPeriodLessThan,
    int? workPlanIdPeriodGreaterThanOrEqual,
    int? workPlanIdPeriodLessThanOrEqual,
    int? workPlanIdPeriodEquals,
    int? workPlanIdPeriodNotEquals,
    bool? workPlanIdPeriodSpecified,
    List<int>? workPlanIdPeriodIn,
    List<int>? workPlanIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (fundSourcePeriodEquals != null) r'fundSource.equals': fundSourcePeriodEquals,
      if (fundSourcePeriodNotEquals != null) r'fundSource.notEquals': fundSourcePeriodNotEquals,
      if (fundSourcePeriodSpecified != null) r'fundSource.specified': fundSourcePeriodSpecified,
      if (fundSourcePeriodIn != null) r'fundSource.in': fundSourcePeriodIn,
      if (fundSourcePeriodNotIn != null) r'fundSource.notIn': fundSourcePeriodNotIn,
      if (sanctionOrderNumberPeriodContains != null) r'sanctionOrderNumber.contains': sanctionOrderNumberPeriodContains,
      if (sanctionOrderNumberPeriodDoesNotContain != null) r'sanctionOrderNumber.doesNotContain': sanctionOrderNumberPeriodDoesNotContain,
      if (sanctionOrderNumberPeriodEquals != null) r'sanctionOrderNumber.equals': sanctionOrderNumberPeriodEquals,
      if (sanctionOrderNumberPeriodNotEquals != null) r'sanctionOrderNumber.notEquals': sanctionOrderNumberPeriodNotEquals,
      if (sanctionOrderNumberPeriodSpecified != null) r'sanctionOrderNumber.specified': sanctionOrderNumberPeriodSpecified,
      if (sanctionOrderNumberPeriodIn != null) r'sanctionOrderNumber.in': sanctionOrderNumberPeriodIn,
      if (sanctionOrderNumberPeriodNotIn != null) r'sanctionOrderNumber.notIn': sanctionOrderNumberPeriodNotIn,
      if (allocatedAmountPeriodGreaterThan != null) r'allocatedAmount.greaterThan': allocatedAmountPeriodGreaterThan,
      if (allocatedAmountPeriodLessThan != null) r'allocatedAmount.lessThan': allocatedAmountPeriodLessThan,
      if (allocatedAmountPeriodGreaterThanOrEqual != null) r'allocatedAmount.greaterThanOrEqual': allocatedAmountPeriodGreaterThanOrEqual,
      if (allocatedAmountPeriodLessThanOrEqual != null) r'allocatedAmount.lessThanOrEqual': allocatedAmountPeriodLessThanOrEqual,
      if (allocatedAmountPeriodEquals != null) r'allocatedAmount.equals': allocatedAmountPeriodEquals,
      if (allocatedAmountPeriodNotEquals != null) r'allocatedAmount.notEquals': allocatedAmountPeriodNotEquals,
      if (allocatedAmountPeriodSpecified != null) r'allocatedAmount.specified': allocatedAmountPeriodSpecified,
      if (allocatedAmountPeriodIn != null) r'allocatedAmount.in': allocatedAmountPeriodIn,
      if (allocatedAmountPeriodNotIn != null) r'allocatedAmount.notIn': allocatedAmountPeriodNotIn,
      if (disbursedAmountPeriodGreaterThan != null) r'disbursedAmount.greaterThan': disbursedAmountPeriodGreaterThan,
      if (disbursedAmountPeriodLessThan != null) r'disbursedAmount.lessThan': disbursedAmountPeriodLessThan,
      if (disbursedAmountPeriodGreaterThanOrEqual != null) r'disbursedAmount.greaterThanOrEqual': disbursedAmountPeriodGreaterThanOrEqual,
      if (disbursedAmountPeriodLessThanOrEqual != null) r'disbursedAmount.lessThanOrEqual': disbursedAmountPeriodLessThanOrEqual,
      if (disbursedAmountPeriodEquals != null) r'disbursedAmount.equals': disbursedAmountPeriodEquals,
      if (disbursedAmountPeriodNotEquals != null) r'disbursedAmount.notEquals': disbursedAmountPeriodNotEquals,
      if (disbursedAmountPeriodSpecified != null) r'disbursedAmount.specified': disbursedAmountPeriodSpecified,
      if (disbursedAmountPeriodIn != null) r'disbursedAmount.in': disbursedAmountPeriodIn,
      if (disbursedAmountPeriodNotIn != null) r'disbursedAmount.notIn': disbursedAmountPeriodNotIn,
      if (transactionDatePeriodGreaterThan != null) r'transactionDate.greaterThan': transactionDatePeriodGreaterThan,
      if (transactionDatePeriodLessThan != null) r'transactionDate.lessThan': transactionDatePeriodLessThan,
      if (transactionDatePeriodGreaterThanOrEqual != null) r'transactionDate.greaterThanOrEqual': transactionDatePeriodGreaterThanOrEqual,
      if (transactionDatePeriodLessThanOrEqual != null) r'transactionDate.lessThanOrEqual': transactionDatePeriodLessThanOrEqual,
      if (transactionDatePeriodEquals != null) r'transactionDate.equals': transactionDatePeriodEquals,
      if (transactionDatePeriodNotEquals != null) r'transactionDate.notEquals': transactionDatePeriodNotEquals,
      if (transactionDatePeriodSpecified != null) r'transactionDate.specified': transactionDatePeriodSpecified,
      if (transactionDatePeriodIn != null) r'transactionDate.in': transactionDatePeriodIn,
      if (transactionDatePeriodNotIn != null) r'transactionDate.notIn': transactionDatePeriodNotIn,
      if (contractorNamePeriodContains != null) r'contractorName.contains': contractorNamePeriodContains,
      if (contractorNamePeriodDoesNotContain != null) r'contractorName.doesNotContain': contractorNamePeriodDoesNotContain,
      if (contractorNamePeriodEquals != null) r'contractorName.equals': contractorNamePeriodEquals,
      if (contractorNamePeriodNotEquals != null) r'contractorName.notEquals': contractorNamePeriodNotEquals,
      if (contractorNamePeriodSpecified != null) r'contractorName.specified': contractorNamePeriodSpecified,
      if (contractorNamePeriodIn != null) r'contractorName.in': contractorNamePeriodIn,
      if (contractorNamePeriodNotIn != null) r'contractorName.notIn': contractorNamePeriodNotIn,
      if (contractorPanOrGstinPeriodContains != null) r'contractorPanOrGstin.contains': contractorPanOrGstinPeriodContains,
      if (contractorPanOrGstinPeriodDoesNotContain != null) r'contractorPanOrGstin.doesNotContain': contractorPanOrGstinPeriodDoesNotContain,
      if (contractorPanOrGstinPeriodEquals != null) r'contractorPanOrGstin.equals': contractorPanOrGstinPeriodEquals,
      if (contractorPanOrGstinPeriodNotEquals != null) r'contractorPanOrGstin.notEquals': contractorPanOrGstinPeriodNotEquals,
      if (contractorPanOrGstinPeriodSpecified != null) r'contractorPanOrGstin.specified': contractorPanOrGstinPeriodSpecified,
      if (contractorPanOrGstinPeriodIn != null) r'contractorPanOrGstin.in': contractorPanOrGstinPeriodIn,
      if (contractorPanOrGstinPeriodNotIn != null) r'contractorPanOrGstin.notIn': contractorPanOrGstinPeriodNotIn,
      if (invoiceUrlPeriodContains != null) r'invoiceUrl.contains': invoiceUrlPeriodContains,
      if (invoiceUrlPeriodDoesNotContain != null) r'invoiceUrl.doesNotContain': invoiceUrlPeriodDoesNotContain,
      if (invoiceUrlPeriodEquals != null) r'invoiceUrl.equals': invoiceUrlPeriodEquals,
      if (invoiceUrlPeriodNotEquals != null) r'invoiceUrl.notEquals': invoiceUrlPeriodNotEquals,
      if (invoiceUrlPeriodSpecified != null) r'invoiceUrl.specified': invoiceUrlPeriodSpecified,
      if (invoiceUrlPeriodIn != null) r'invoiceUrl.in': invoiceUrlPeriodIn,
      if (invoiceUrlPeriodNotIn != null) r'invoiceUrl.notIn': invoiceUrlPeriodNotIn,
      if (workPlanIdPeriodGreaterThan != null) r'workPlanId.greaterThan': workPlanIdPeriodGreaterThan,
      if (workPlanIdPeriodLessThan != null) r'workPlanId.lessThan': workPlanIdPeriodLessThan,
      if (workPlanIdPeriodGreaterThanOrEqual != null) r'workPlanId.greaterThanOrEqual': workPlanIdPeriodGreaterThanOrEqual,
      if (workPlanIdPeriodLessThanOrEqual != null) r'workPlanId.lessThanOrEqual': workPlanIdPeriodLessThanOrEqual,
      if (workPlanIdPeriodEquals != null) r'workPlanId.equals': workPlanIdPeriodEquals,
      if (workPlanIdPeriodNotEquals != null) r'workPlanId.notEquals': workPlanIdPeriodNotEquals,
      if (workPlanIdPeriodSpecified != null) r'workPlanId.specified': workPlanIdPeriodSpecified,
      if (workPlanIdPeriodIn != null) r'workPlanId.in': workPlanIdPeriodIn,
      if (workPlanIdPeriodNotIn != null) r'workPlanId.notIn': workPlanIdPeriodNotIn,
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
_bodyData=jsonEncode(budgetLedgerDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<BudgetLedgerDTO, BudgetLedgerDTO>(rawData, 'BudgetLedgerDTO', growable: true);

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
    final _path = r'/api/budget-ledgers/{id}'.replaceAll('{' r'id' '}', id.toString());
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
  /// Returns a [Future] containing a [Response] with a [List<BudgetLedgerDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<BudgetLedgerDTO>>> getAllBudgetLedgers({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? fundSourcePeriodEquals,
    String? fundSourcePeriodNotEquals,
    bool? fundSourcePeriodSpecified,
    List<String>? fundSourcePeriodIn,
    List<String>? fundSourcePeriodNotIn,
    String? sanctionOrderNumberPeriodContains,
    String? sanctionOrderNumberPeriodDoesNotContain,
    String? sanctionOrderNumberPeriodEquals,
    String? sanctionOrderNumberPeriodNotEquals,
    bool? sanctionOrderNumberPeriodSpecified,
    List<String>? sanctionOrderNumberPeriodIn,
    List<String>? sanctionOrderNumberPeriodNotIn,
    num? allocatedAmountPeriodGreaterThan,
    num? allocatedAmountPeriodLessThan,
    num? allocatedAmountPeriodGreaterThanOrEqual,
    num? allocatedAmountPeriodLessThanOrEqual,
    num? allocatedAmountPeriodEquals,
    num? allocatedAmountPeriodNotEquals,
    bool? allocatedAmountPeriodSpecified,
    List<num>? allocatedAmountPeriodIn,
    List<num>? allocatedAmountPeriodNotIn,
    num? disbursedAmountPeriodGreaterThan,
    num? disbursedAmountPeriodLessThan,
    num? disbursedAmountPeriodGreaterThanOrEqual,
    num? disbursedAmountPeriodLessThanOrEqual,
    num? disbursedAmountPeriodEquals,
    num? disbursedAmountPeriodNotEquals,
    bool? disbursedAmountPeriodSpecified,
    List<num>? disbursedAmountPeriodIn,
    List<num>? disbursedAmountPeriodNotIn,
    DateTime? transactionDatePeriodGreaterThan,
    DateTime? transactionDatePeriodLessThan,
    DateTime? transactionDatePeriodGreaterThanOrEqual,
    DateTime? transactionDatePeriodLessThanOrEqual,
    DateTime? transactionDatePeriodEquals,
    DateTime? transactionDatePeriodNotEquals,
    bool? transactionDatePeriodSpecified,
    List<DateTime>? transactionDatePeriodIn,
    List<DateTime>? transactionDatePeriodNotIn,
    String? contractorNamePeriodContains,
    String? contractorNamePeriodDoesNotContain,
    String? contractorNamePeriodEquals,
    String? contractorNamePeriodNotEquals,
    bool? contractorNamePeriodSpecified,
    List<String>? contractorNamePeriodIn,
    List<String>? contractorNamePeriodNotIn,
    String? contractorPanOrGstinPeriodContains,
    String? contractorPanOrGstinPeriodDoesNotContain,
    String? contractorPanOrGstinPeriodEquals,
    String? contractorPanOrGstinPeriodNotEquals,
    bool? contractorPanOrGstinPeriodSpecified,
    List<String>? contractorPanOrGstinPeriodIn,
    List<String>? contractorPanOrGstinPeriodNotIn,
    String? invoiceUrlPeriodContains,
    String? invoiceUrlPeriodDoesNotContain,
    String? invoiceUrlPeriodEquals,
    String? invoiceUrlPeriodNotEquals,
    bool? invoiceUrlPeriodSpecified,
    List<String>? invoiceUrlPeriodIn,
    List<String>? invoiceUrlPeriodNotIn,
    int? workPlanIdPeriodGreaterThan,
    int? workPlanIdPeriodLessThan,
    int? workPlanIdPeriodGreaterThanOrEqual,
    int? workPlanIdPeriodLessThanOrEqual,
    int? workPlanIdPeriodEquals,
    int? workPlanIdPeriodNotEquals,
    bool? workPlanIdPeriodSpecified,
    List<int>? workPlanIdPeriodIn,
    List<int>? workPlanIdPeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (fundSourcePeriodEquals != null) r'fundSource.equals': fundSourcePeriodEquals,
      if (fundSourcePeriodNotEquals != null) r'fundSource.notEquals': fundSourcePeriodNotEquals,
      if (fundSourcePeriodSpecified != null) r'fundSource.specified': fundSourcePeriodSpecified,
      if (fundSourcePeriodIn != null) r'fundSource.in': fundSourcePeriodIn,
      if (fundSourcePeriodNotIn != null) r'fundSource.notIn': fundSourcePeriodNotIn,
      if (sanctionOrderNumberPeriodContains != null) r'sanctionOrderNumber.contains': sanctionOrderNumberPeriodContains,
      if (sanctionOrderNumberPeriodDoesNotContain != null) r'sanctionOrderNumber.doesNotContain': sanctionOrderNumberPeriodDoesNotContain,
      if (sanctionOrderNumberPeriodEquals != null) r'sanctionOrderNumber.equals': sanctionOrderNumberPeriodEquals,
      if (sanctionOrderNumberPeriodNotEquals != null) r'sanctionOrderNumber.notEquals': sanctionOrderNumberPeriodNotEquals,
      if (sanctionOrderNumberPeriodSpecified != null) r'sanctionOrderNumber.specified': sanctionOrderNumberPeriodSpecified,
      if (sanctionOrderNumberPeriodIn != null) r'sanctionOrderNumber.in': sanctionOrderNumberPeriodIn,
      if (sanctionOrderNumberPeriodNotIn != null) r'sanctionOrderNumber.notIn': sanctionOrderNumberPeriodNotIn,
      if (allocatedAmountPeriodGreaterThan != null) r'allocatedAmount.greaterThan': allocatedAmountPeriodGreaterThan,
      if (allocatedAmountPeriodLessThan != null) r'allocatedAmount.lessThan': allocatedAmountPeriodLessThan,
      if (allocatedAmountPeriodGreaterThanOrEqual != null) r'allocatedAmount.greaterThanOrEqual': allocatedAmountPeriodGreaterThanOrEqual,
      if (allocatedAmountPeriodLessThanOrEqual != null) r'allocatedAmount.lessThanOrEqual': allocatedAmountPeriodLessThanOrEqual,
      if (allocatedAmountPeriodEquals != null) r'allocatedAmount.equals': allocatedAmountPeriodEquals,
      if (allocatedAmountPeriodNotEquals != null) r'allocatedAmount.notEquals': allocatedAmountPeriodNotEquals,
      if (allocatedAmountPeriodSpecified != null) r'allocatedAmount.specified': allocatedAmountPeriodSpecified,
      if (allocatedAmountPeriodIn != null) r'allocatedAmount.in': allocatedAmountPeriodIn,
      if (allocatedAmountPeriodNotIn != null) r'allocatedAmount.notIn': allocatedAmountPeriodNotIn,
      if (disbursedAmountPeriodGreaterThan != null) r'disbursedAmount.greaterThan': disbursedAmountPeriodGreaterThan,
      if (disbursedAmountPeriodLessThan != null) r'disbursedAmount.lessThan': disbursedAmountPeriodLessThan,
      if (disbursedAmountPeriodGreaterThanOrEqual != null) r'disbursedAmount.greaterThanOrEqual': disbursedAmountPeriodGreaterThanOrEqual,
      if (disbursedAmountPeriodLessThanOrEqual != null) r'disbursedAmount.lessThanOrEqual': disbursedAmountPeriodLessThanOrEqual,
      if (disbursedAmountPeriodEquals != null) r'disbursedAmount.equals': disbursedAmountPeriodEquals,
      if (disbursedAmountPeriodNotEquals != null) r'disbursedAmount.notEquals': disbursedAmountPeriodNotEquals,
      if (disbursedAmountPeriodSpecified != null) r'disbursedAmount.specified': disbursedAmountPeriodSpecified,
      if (disbursedAmountPeriodIn != null) r'disbursedAmount.in': disbursedAmountPeriodIn,
      if (disbursedAmountPeriodNotIn != null) r'disbursedAmount.notIn': disbursedAmountPeriodNotIn,
      if (transactionDatePeriodGreaterThan != null) r'transactionDate.greaterThan': transactionDatePeriodGreaterThan,
      if (transactionDatePeriodLessThan != null) r'transactionDate.lessThan': transactionDatePeriodLessThan,
      if (transactionDatePeriodGreaterThanOrEqual != null) r'transactionDate.greaterThanOrEqual': transactionDatePeriodGreaterThanOrEqual,
      if (transactionDatePeriodLessThanOrEqual != null) r'transactionDate.lessThanOrEqual': transactionDatePeriodLessThanOrEqual,
      if (transactionDatePeriodEquals != null) r'transactionDate.equals': transactionDatePeriodEquals,
      if (transactionDatePeriodNotEquals != null) r'transactionDate.notEquals': transactionDatePeriodNotEquals,
      if (transactionDatePeriodSpecified != null) r'transactionDate.specified': transactionDatePeriodSpecified,
      if (transactionDatePeriodIn != null) r'transactionDate.in': transactionDatePeriodIn,
      if (transactionDatePeriodNotIn != null) r'transactionDate.notIn': transactionDatePeriodNotIn,
      if (contractorNamePeriodContains != null) r'contractorName.contains': contractorNamePeriodContains,
      if (contractorNamePeriodDoesNotContain != null) r'contractorName.doesNotContain': contractorNamePeriodDoesNotContain,
      if (contractorNamePeriodEquals != null) r'contractorName.equals': contractorNamePeriodEquals,
      if (contractorNamePeriodNotEquals != null) r'contractorName.notEquals': contractorNamePeriodNotEquals,
      if (contractorNamePeriodSpecified != null) r'contractorName.specified': contractorNamePeriodSpecified,
      if (contractorNamePeriodIn != null) r'contractorName.in': contractorNamePeriodIn,
      if (contractorNamePeriodNotIn != null) r'contractorName.notIn': contractorNamePeriodNotIn,
      if (contractorPanOrGstinPeriodContains != null) r'contractorPanOrGstin.contains': contractorPanOrGstinPeriodContains,
      if (contractorPanOrGstinPeriodDoesNotContain != null) r'contractorPanOrGstin.doesNotContain': contractorPanOrGstinPeriodDoesNotContain,
      if (contractorPanOrGstinPeriodEquals != null) r'contractorPanOrGstin.equals': contractorPanOrGstinPeriodEquals,
      if (contractorPanOrGstinPeriodNotEquals != null) r'contractorPanOrGstin.notEquals': contractorPanOrGstinPeriodNotEquals,
      if (contractorPanOrGstinPeriodSpecified != null) r'contractorPanOrGstin.specified': contractorPanOrGstinPeriodSpecified,
      if (contractorPanOrGstinPeriodIn != null) r'contractorPanOrGstin.in': contractorPanOrGstinPeriodIn,
      if (contractorPanOrGstinPeriodNotIn != null) r'contractorPanOrGstin.notIn': contractorPanOrGstinPeriodNotIn,
      if (invoiceUrlPeriodContains != null) r'invoiceUrl.contains': invoiceUrlPeriodContains,
      if (invoiceUrlPeriodDoesNotContain != null) r'invoiceUrl.doesNotContain': invoiceUrlPeriodDoesNotContain,
      if (invoiceUrlPeriodEquals != null) r'invoiceUrl.equals': invoiceUrlPeriodEquals,
      if (invoiceUrlPeriodNotEquals != null) r'invoiceUrl.notEquals': invoiceUrlPeriodNotEquals,
      if (invoiceUrlPeriodSpecified != null) r'invoiceUrl.specified': invoiceUrlPeriodSpecified,
      if (invoiceUrlPeriodIn != null) r'invoiceUrl.in': invoiceUrlPeriodIn,
      if (invoiceUrlPeriodNotIn != null) r'invoiceUrl.notIn': invoiceUrlPeriodNotIn,
      if (workPlanIdPeriodGreaterThan != null) r'workPlanId.greaterThan': workPlanIdPeriodGreaterThan,
      if (workPlanIdPeriodLessThan != null) r'workPlanId.lessThan': workPlanIdPeriodLessThan,
      if (workPlanIdPeriodGreaterThanOrEqual != null) r'workPlanId.greaterThanOrEqual': workPlanIdPeriodGreaterThanOrEqual,
      if (workPlanIdPeriodLessThanOrEqual != null) r'workPlanId.lessThanOrEqual': workPlanIdPeriodLessThanOrEqual,
      if (workPlanIdPeriodEquals != null) r'workPlanId.equals': workPlanIdPeriodEquals,
      if (workPlanIdPeriodNotEquals != null) r'workPlanId.notEquals': workPlanIdPeriodNotEquals,
      if (workPlanIdPeriodSpecified != null) r'workPlanId.specified': workPlanIdPeriodSpecified,
      if (workPlanIdPeriodIn != null) r'workPlanId.in': workPlanIdPeriodIn,
      if (workPlanIdPeriodNotIn != null) r'workPlanId.notIn': workPlanIdPeriodNotIn,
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

    List<BudgetLedgerDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<BudgetLedgerDTO>, BudgetLedgerDTO>(rawData, 'List<BudgetLedgerDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<BudgetLedgerDTO>>(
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
    final _path = r'/api/budget-ledgers/{id}'.replaceAll('{' r'id' '}', id.toString());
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<BudgetLedgerDTO, BudgetLedgerDTO>(rawData, 'BudgetLedgerDTO', growable: true);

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
    final _path = r'/api/budget-ledgers/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(budgetLedgerDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<BudgetLedgerDTO, BudgetLedgerDTO>(rawData, 'BudgetLedgerDTO', growable: true);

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
    final _path = r'/api/budget-ledgers/{id}'.replaceAll('{' r'id' '}', id.toString());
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
_bodyData=jsonEncode(budgetLedgerDTO);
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
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<BudgetLedgerDTO, BudgetLedgerDTO>(rawData, 'BudgetLedgerDTO', growable: true);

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
