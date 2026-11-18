# openapi.api.BudgetLedgerResourceApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countBudgetLedgers**](BudgetLedgerResourceApi.md#countbudgetledgers) | **GET** /api/budget-ledgers/count | 
[**createBudgetLedger**](BudgetLedgerResourceApi.md#createbudgetledger) | **POST** /api/budget-ledgers | 
[**deleteBudgetLedger**](BudgetLedgerResourceApi.md#deletebudgetledger) | **DELETE** /api/budget-ledgers/{id} | 
[**getAllBudgetLedgers**](BudgetLedgerResourceApi.md#getallbudgetledgers) | **GET** /api/budget-ledgers | 
[**getBudgetLedger**](BudgetLedgerResourceApi.md#getbudgetledger) | **GET** /api/budget-ledgers/{id} | 
[**partialUpdateBudgetLedger**](BudgetLedgerResourceApi.md#partialupdatebudgetledger) | **PATCH** /api/budget-ledgers/{id} | 
[**updateBudgetLedger**](BudgetLedgerResourceApi.md#updatebudgetledger) | **PUT** /api/budget-ledgers/{id} | 


# **countBudgetLedgers**
> int countBudgetLedgers(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, fundSourcePeriodEquals, fundSourcePeriodNotEquals, fundSourcePeriodSpecified, fundSourcePeriodIn, fundSourcePeriodNotIn, sanctionOrderNumberPeriodContains, sanctionOrderNumberPeriodDoesNotContain, sanctionOrderNumberPeriodEquals, sanctionOrderNumberPeriodNotEquals, sanctionOrderNumberPeriodSpecified, sanctionOrderNumberPeriodIn, sanctionOrderNumberPeriodNotIn, allocatedAmountPeriodGreaterThan, allocatedAmountPeriodLessThan, allocatedAmountPeriodGreaterThanOrEqual, allocatedAmountPeriodLessThanOrEqual, allocatedAmountPeriodEquals, allocatedAmountPeriodNotEquals, allocatedAmountPeriodSpecified, allocatedAmountPeriodIn, allocatedAmountPeriodNotIn, disbursedAmountPeriodGreaterThan, disbursedAmountPeriodLessThan, disbursedAmountPeriodGreaterThanOrEqual, disbursedAmountPeriodLessThanOrEqual, disbursedAmountPeriodEquals, disbursedAmountPeriodNotEquals, disbursedAmountPeriodSpecified, disbursedAmountPeriodIn, disbursedAmountPeriodNotIn, transactionDatePeriodGreaterThan, transactionDatePeriodLessThan, transactionDatePeriodGreaterThanOrEqual, transactionDatePeriodLessThanOrEqual, transactionDatePeriodEquals, transactionDatePeriodNotEquals, transactionDatePeriodSpecified, transactionDatePeriodIn, transactionDatePeriodNotIn, contractorNamePeriodContains, contractorNamePeriodDoesNotContain, contractorNamePeriodEquals, contractorNamePeriodNotEquals, contractorNamePeriodSpecified, contractorNamePeriodIn, contractorNamePeriodNotIn, contractorPanOrGstinPeriodContains, contractorPanOrGstinPeriodDoesNotContain, contractorPanOrGstinPeriodEquals, contractorPanOrGstinPeriodNotEquals, contractorPanOrGstinPeriodSpecified, contractorPanOrGstinPeriodIn, contractorPanOrGstinPeriodNotIn, invoiceUrlPeriodContains, invoiceUrlPeriodDoesNotContain, invoiceUrlPeriodEquals, invoiceUrlPeriodNotEquals, invoiceUrlPeriodSpecified, invoiceUrlPeriodIn, invoiceUrlPeriodNotIn, workPlanIdPeriodGreaterThan, workPlanIdPeriodLessThan, workPlanIdPeriodGreaterThanOrEqual, workPlanIdPeriodLessThanOrEqual, workPlanIdPeriodEquals, workPlanIdPeriodNotEquals, workPlanIdPeriodSpecified, workPlanIdPeriodIn, workPlanIdPeriodNotIn, distinct)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getBudgetLedgerResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String fundSourcePeriodEquals = fundSourcePeriodEquals_example; // String | 
final String fundSourcePeriodNotEquals = fundSourcePeriodNotEquals_example; // String | 
final bool fundSourcePeriodSpecified = true; // bool | 
final BuiltList<String> fundSourcePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> fundSourcePeriodNotIn = ; // BuiltList<String> | 
final String sanctionOrderNumberPeriodContains = sanctionOrderNumberPeriodContains_example; // String | 
final String sanctionOrderNumberPeriodDoesNotContain = sanctionOrderNumberPeriodDoesNotContain_example; // String | 
final String sanctionOrderNumberPeriodEquals = sanctionOrderNumberPeriodEquals_example; // String | 
final String sanctionOrderNumberPeriodNotEquals = sanctionOrderNumberPeriodNotEquals_example; // String | 
final bool sanctionOrderNumberPeriodSpecified = true; // bool | 
final BuiltList<String> sanctionOrderNumberPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> sanctionOrderNumberPeriodNotIn = ; // BuiltList<String> | 
final num allocatedAmountPeriodGreaterThan = 8.14; // num | 
final num allocatedAmountPeriodLessThan = 8.14; // num | 
final num allocatedAmountPeriodGreaterThanOrEqual = 8.14; // num | 
final num allocatedAmountPeriodLessThanOrEqual = 8.14; // num | 
final num allocatedAmountPeriodEquals = 8.14; // num | 
final num allocatedAmountPeriodNotEquals = 8.14; // num | 
final bool allocatedAmountPeriodSpecified = true; // bool | 
final BuiltList<num> allocatedAmountPeriodIn = ; // BuiltList<num> | 
final BuiltList<num> allocatedAmountPeriodNotIn = ; // BuiltList<num> | 
final num disbursedAmountPeriodGreaterThan = 8.14; // num | 
final num disbursedAmountPeriodLessThan = 8.14; // num | 
final num disbursedAmountPeriodGreaterThanOrEqual = 8.14; // num | 
final num disbursedAmountPeriodLessThanOrEqual = 8.14; // num | 
final num disbursedAmountPeriodEquals = 8.14; // num | 
final num disbursedAmountPeriodNotEquals = 8.14; // num | 
final bool disbursedAmountPeriodSpecified = true; // bool | 
final BuiltList<num> disbursedAmountPeriodIn = ; // BuiltList<num> | 
final BuiltList<num> disbursedAmountPeriodNotIn = ; // BuiltList<num> | 
final DateTime transactionDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime transactionDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime transactionDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime transactionDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime transactionDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime transactionDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool transactionDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> transactionDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> transactionDatePeriodNotIn = ; // BuiltList<DateTime> | 
final String contractorNamePeriodContains = contractorNamePeriodContains_example; // String | 
final String contractorNamePeriodDoesNotContain = contractorNamePeriodDoesNotContain_example; // String | 
final String contractorNamePeriodEquals = contractorNamePeriodEquals_example; // String | 
final String contractorNamePeriodNotEquals = contractorNamePeriodNotEquals_example; // String | 
final bool contractorNamePeriodSpecified = true; // bool | 
final BuiltList<String> contractorNamePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> contractorNamePeriodNotIn = ; // BuiltList<String> | 
final String contractorPanOrGstinPeriodContains = contractorPanOrGstinPeriodContains_example; // String | 
final String contractorPanOrGstinPeriodDoesNotContain = contractorPanOrGstinPeriodDoesNotContain_example; // String | 
final String contractorPanOrGstinPeriodEquals = contractorPanOrGstinPeriodEquals_example; // String | 
final String contractorPanOrGstinPeriodNotEquals = contractorPanOrGstinPeriodNotEquals_example; // String | 
final bool contractorPanOrGstinPeriodSpecified = true; // bool | 
final BuiltList<String> contractorPanOrGstinPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> contractorPanOrGstinPeriodNotIn = ; // BuiltList<String> | 
final String invoiceUrlPeriodContains = invoiceUrlPeriodContains_example; // String | 
final String invoiceUrlPeriodDoesNotContain = invoiceUrlPeriodDoesNotContain_example; // String | 
final String invoiceUrlPeriodEquals = invoiceUrlPeriodEquals_example; // String | 
final String invoiceUrlPeriodNotEquals = invoiceUrlPeriodNotEquals_example; // String | 
final bool invoiceUrlPeriodSpecified = true; // bool | 
final BuiltList<String> invoiceUrlPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> invoiceUrlPeriodNotIn = ; // BuiltList<String> | 
final int workPlanIdPeriodGreaterThan = 789; // int | 
final int workPlanIdPeriodLessThan = 789; // int | 
final int workPlanIdPeriodGreaterThanOrEqual = 789; // int | 
final int workPlanIdPeriodLessThanOrEqual = 789; // int | 
final int workPlanIdPeriodEquals = 789; // int | 
final int workPlanIdPeriodNotEquals = 789; // int | 
final bool workPlanIdPeriodSpecified = true; // bool | 
final BuiltList<int> workPlanIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> workPlanIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 

try {
    final response = api.countBudgetLedgers(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, fundSourcePeriodEquals, fundSourcePeriodNotEquals, fundSourcePeriodSpecified, fundSourcePeriodIn, fundSourcePeriodNotIn, sanctionOrderNumberPeriodContains, sanctionOrderNumberPeriodDoesNotContain, sanctionOrderNumberPeriodEquals, sanctionOrderNumberPeriodNotEquals, sanctionOrderNumberPeriodSpecified, sanctionOrderNumberPeriodIn, sanctionOrderNumberPeriodNotIn, allocatedAmountPeriodGreaterThan, allocatedAmountPeriodLessThan, allocatedAmountPeriodGreaterThanOrEqual, allocatedAmountPeriodLessThanOrEqual, allocatedAmountPeriodEquals, allocatedAmountPeriodNotEquals, allocatedAmountPeriodSpecified, allocatedAmountPeriodIn, allocatedAmountPeriodNotIn, disbursedAmountPeriodGreaterThan, disbursedAmountPeriodLessThan, disbursedAmountPeriodGreaterThanOrEqual, disbursedAmountPeriodLessThanOrEqual, disbursedAmountPeriodEquals, disbursedAmountPeriodNotEquals, disbursedAmountPeriodSpecified, disbursedAmountPeriodIn, disbursedAmountPeriodNotIn, transactionDatePeriodGreaterThan, transactionDatePeriodLessThan, transactionDatePeriodGreaterThanOrEqual, transactionDatePeriodLessThanOrEqual, transactionDatePeriodEquals, transactionDatePeriodNotEquals, transactionDatePeriodSpecified, transactionDatePeriodIn, transactionDatePeriodNotIn, contractorNamePeriodContains, contractorNamePeriodDoesNotContain, contractorNamePeriodEquals, contractorNamePeriodNotEquals, contractorNamePeriodSpecified, contractorNamePeriodIn, contractorNamePeriodNotIn, contractorPanOrGstinPeriodContains, contractorPanOrGstinPeriodDoesNotContain, contractorPanOrGstinPeriodEquals, contractorPanOrGstinPeriodNotEquals, contractorPanOrGstinPeriodSpecified, contractorPanOrGstinPeriodIn, contractorPanOrGstinPeriodNotIn, invoiceUrlPeriodContains, invoiceUrlPeriodDoesNotContain, invoiceUrlPeriodEquals, invoiceUrlPeriodNotEquals, invoiceUrlPeriodSpecified, invoiceUrlPeriodIn, invoiceUrlPeriodNotIn, workPlanIdPeriodGreaterThan, workPlanIdPeriodLessThan, workPlanIdPeriodGreaterThanOrEqual, workPlanIdPeriodLessThanOrEqual, workPlanIdPeriodEquals, workPlanIdPeriodNotEquals, workPlanIdPeriodSpecified, workPlanIdPeriodIn, workPlanIdPeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling BudgetLedgerResourceApi->countBudgetLedgers: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **idPeriodGreaterThan** | **int**|  | [optional] 
 **idPeriodLessThan** | **int**|  | [optional] 
 **idPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **idPeriodLessThanOrEqual** | **int**|  | [optional] 
 **idPeriodEquals** | **int**|  | [optional] 
 **idPeriodNotEquals** | **int**|  | [optional] 
 **idPeriodSpecified** | **bool**|  | [optional] 
 **idPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **idPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **fundSourcePeriodEquals** | **String**|  | [optional] 
 **fundSourcePeriodNotEquals** | **String**|  | [optional] 
 **fundSourcePeriodSpecified** | **bool**|  | [optional] 
 **fundSourcePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **fundSourcePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **sanctionOrderNumberPeriodContains** | **String**|  | [optional] 
 **sanctionOrderNumberPeriodDoesNotContain** | **String**|  | [optional] 
 **sanctionOrderNumberPeriodEquals** | **String**|  | [optional] 
 **sanctionOrderNumberPeriodNotEquals** | **String**|  | [optional] 
 **sanctionOrderNumberPeriodSpecified** | **bool**|  | [optional] 
 **sanctionOrderNumberPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **sanctionOrderNumberPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **allocatedAmountPeriodGreaterThan** | **num**|  | [optional] 
 **allocatedAmountPeriodLessThan** | **num**|  | [optional] 
 **allocatedAmountPeriodGreaterThanOrEqual** | **num**|  | [optional] 
 **allocatedAmountPeriodLessThanOrEqual** | **num**|  | [optional] 
 **allocatedAmountPeriodEquals** | **num**|  | [optional] 
 **allocatedAmountPeriodNotEquals** | **num**|  | [optional] 
 **allocatedAmountPeriodSpecified** | **bool**|  | [optional] 
 **allocatedAmountPeriodIn** | [**BuiltList&lt;num&gt;**](num.md)|  | [optional] 
 **allocatedAmountPeriodNotIn** | [**BuiltList&lt;num&gt;**](num.md)|  | [optional] 
 **disbursedAmountPeriodGreaterThan** | **num**|  | [optional] 
 **disbursedAmountPeriodLessThan** | **num**|  | [optional] 
 **disbursedAmountPeriodGreaterThanOrEqual** | **num**|  | [optional] 
 **disbursedAmountPeriodLessThanOrEqual** | **num**|  | [optional] 
 **disbursedAmountPeriodEquals** | **num**|  | [optional] 
 **disbursedAmountPeriodNotEquals** | **num**|  | [optional] 
 **disbursedAmountPeriodSpecified** | **bool**|  | [optional] 
 **disbursedAmountPeriodIn** | [**BuiltList&lt;num&gt;**](num.md)|  | [optional] 
 **disbursedAmountPeriodNotIn** | [**BuiltList&lt;num&gt;**](num.md)|  | [optional] 
 **transactionDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **transactionDatePeriodLessThan** | **DateTime**|  | [optional] 
 **transactionDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **transactionDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **transactionDatePeriodEquals** | **DateTime**|  | [optional] 
 **transactionDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **transactionDatePeriodSpecified** | **bool**|  | [optional] 
 **transactionDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **transactionDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **contractorNamePeriodContains** | **String**|  | [optional] 
 **contractorNamePeriodDoesNotContain** | **String**|  | [optional] 
 **contractorNamePeriodEquals** | **String**|  | [optional] 
 **contractorNamePeriodNotEquals** | **String**|  | [optional] 
 **contractorNamePeriodSpecified** | **bool**|  | [optional] 
 **contractorNamePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contractorNamePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contractorPanOrGstinPeriodContains** | **String**|  | [optional] 
 **contractorPanOrGstinPeriodDoesNotContain** | **String**|  | [optional] 
 **contractorPanOrGstinPeriodEquals** | **String**|  | [optional] 
 **contractorPanOrGstinPeriodNotEquals** | **String**|  | [optional] 
 **contractorPanOrGstinPeriodSpecified** | **bool**|  | [optional] 
 **contractorPanOrGstinPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contractorPanOrGstinPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **invoiceUrlPeriodContains** | **String**|  | [optional] 
 **invoiceUrlPeriodDoesNotContain** | **String**|  | [optional] 
 **invoiceUrlPeriodEquals** | **String**|  | [optional] 
 **invoiceUrlPeriodNotEquals** | **String**|  | [optional] 
 **invoiceUrlPeriodSpecified** | **bool**|  | [optional] 
 **invoiceUrlPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **invoiceUrlPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **workPlanIdPeriodGreaterThan** | **int**|  | [optional] 
 **workPlanIdPeriodLessThan** | **int**|  | [optional] 
 **workPlanIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **workPlanIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **workPlanIdPeriodEquals** | **int**|  | [optional] 
 **workPlanIdPeriodNotEquals** | **int**|  | [optional] 
 **workPlanIdPeriodSpecified** | **bool**|  | [optional] 
 **workPlanIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **workPlanIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 

### Return type

**int**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createBudgetLedger**
> BudgetLedgerDTO createBudgetLedger(budgetLedgerDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getBudgetLedgerResourceApi();
final BudgetLedgerDTO budgetLedgerDTO = ; // BudgetLedgerDTO | 

try {
    final response = api.createBudgetLedger(budgetLedgerDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling BudgetLedgerResourceApi->createBudgetLedger: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **budgetLedgerDTO** | [**BudgetLedgerDTO**](BudgetLedgerDTO.md)|  | 

### Return type

[**BudgetLedgerDTO**](BudgetLedgerDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteBudgetLedger**
> deleteBudgetLedger(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getBudgetLedgerResourceApi();
final int id = 789; // int | 

try {
    api.deleteBudgetLedger(id);
} on DioException catch (e) {
    print('Exception when calling BudgetLedgerResourceApi->deleteBudgetLedger: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAllBudgetLedgers**
> BuiltList<BudgetLedgerDTO> getAllBudgetLedgers(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, fundSourcePeriodEquals, fundSourcePeriodNotEquals, fundSourcePeriodSpecified, fundSourcePeriodIn, fundSourcePeriodNotIn, sanctionOrderNumberPeriodContains, sanctionOrderNumberPeriodDoesNotContain, sanctionOrderNumberPeriodEquals, sanctionOrderNumberPeriodNotEquals, sanctionOrderNumberPeriodSpecified, sanctionOrderNumberPeriodIn, sanctionOrderNumberPeriodNotIn, allocatedAmountPeriodGreaterThan, allocatedAmountPeriodLessThan, allocatedAmountPeriodGreaterThanOrEqual, allocatedAmountPeriodLessThanOrEqual, allocatedAmountPeriodEquals, allocatedAmountPeriodNotEquals, allocatedAmountPeriodSpecified, allocatedAmountPeriodIn, allocatedAmountPeriodNotIn, disbursedAmountPeriodGreaterThan, disbursedAmountPeriodLessThan, disbursedAmountPeriodGreaterThanOrEqual, disbursedAmountPeriodLessThanOrEqual, disbursedAmountPeriodEquals, disbursedAmountPeriodNotEquals, disbursedAmountPeriodSpecified, disbursedAmountPeriodIn, disbursedAmountPeriodNotIn, transactionDatePeriodGreaterThan, transactionDatePeriodLessThan, transactionDatePeriodGreaterThanOrEqual, transactionDatePeriodLessThanOrEqual, transactionDatePeriodEquals, transactionDatePeriodNotEquals, transactionDatePeriodSpecified, transactionDatePeriodIn, transactionDatePeriodNotIn, contractorNamePeriodContains, contractorNamePeriodDoesNotContain, contractorNamePeriodEquals, contractorNamePeriodNotEquals, contractorNamePeriodSpecified, contractorNamePeriodIn, contractorNamePeriodNotIn, contractorPanOrGstinPeriodContains, contractorPanOrGstinPeriodDoesNotContain, contractorPanOrGstinPeriodEquals, contractorPanOrGstinPeriodNotEquals, contractorPanOrGstinPeriodSpecified, contractorPanOrGstinPeriodIn, contractorPanOrGstinPeriodNotIn, invoiceUrlPeriodContains, invoiceUrlPeriodDoesNotContain, invoiceUrlPeriodEquals, invoiceUrlPeriodNotEquals, invoiceUrlPeriodSpecified, invoiceUrlPeriodIn, invoiceUrlPeriodNotIn, workPlanIdPeriodGreaterThan, workPlanIdPeriodLessThan, workPlanIdPeriodGreaterThanOrEqual, workPlanIdPeriodLessThanOrEqual, workPlanIdPeriodEquals, workPlanIdPeriodNotEquals, workPlanIdPeriodSpecified, workPlanIdPeriodIn, workPlanIdPeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getBudgetLedgerResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String fundSourcePeriodEquals = fundSourcePeriodEquals_example; // String | 
final String fundSourcePeriodNotEquals = fundSourcePeriodNotEquals_example; // String | 
final bool fundSourcePeriodSpecified = true; // bool | 
final BuiltList<String> fundSourcePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> fundSourcePeriodNotIn = ; // BuiltList<String> | 
final String sanctionOrderNumberPeriodContains = sanctionOrderNumberPeriodContains_example; // String | 
final String sanctionOrderNumberPeriodDoesNotContain = sanctionOrderNumberPeriodDoesNotContain_example; // String | 
final String sanctionOrderNumberPeriodEquals = sanctionOrderNumberPeriodEquals_example; // String | 
final String sanctionOrderNumberPeriodNotEquals = sanctionOrderNumberPeriodNotEquals_example; // String | 
final bool sanctionOrderNumberPeriodSpecified = true; // bool | 
final BuiltList<String> sanctionOrderNumberPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> sanctionOrderNumberPeriodNotIn = ; // BuiltList<String> | 
final num allocatedAmountPeriodGreaterThan = 8.14; // num | 
final num allocatedAmountPeriodLessThan = 8.14; // num | 
final num allocatedAmountPeriodGreaterThanOrEqual = 8.14; // num | 
final num allocatedAmountPeriodLessThanOrEqual = 8.14; // num | 
final num allocatedAmountPeriodEquals = 8.14; // num | 
final num allocatedAmountPeriodNotEquals = 8.14; // num | 
final bool allocatedAmountPeriodSpecified = true; // bool | 
final BuiltList<num> allocatedAmountPeriodIn = ; // BuiltList<num> | 
final BuiltList<num> allocatedAmountPeriodNotIn = ; // BuiltList<num> | 
final num disbursedAmountPeriodGreaterThan = 8.14; // num | 
final num disbursedAmountPeriodLessThan = 8.14; // num | 
final num disbursedAmountPeriodGreaterThanOrEqual = 8.14; // num | 
final num disbursedAmountPeriodLessThanOrEqual = 8.14; // num | 
final num disbursedAmountPeriodEquals = 8.14; // num | 
final num disbursedAmountPeriodNotEquals = 8.14; // num | 
final bool disbursedAmountPeriodSpecified = true; // bool | 
final BuiltList<num> disbursedAmountPeriodIn = ; // BuiltList<num> | 
final BuiltList<num> disbursedAmountPeriodNotIn = ; // BuiltList<num> | 
final DateTime transactionDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime transactionDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime transactionDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime transactionDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime transactionDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime transactionDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool transactionDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> transactionDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> transactionDatePeriodNotIn = ; // BuiltList<DateTime> | 
final String contractorNamePeriodContains = contractorNamePeriodContains_example; // String | 
final String contractorNamePeriodDoesNotContain = contractorNamePeriodDoesNotContain_example; // String | 
final String contractorNamePeriodEquals = contractorNamePeriodEquals_example; // String | 
final String contractorNamePeriodNotEquals = contractorNamePeriodNotEquals_example; // String | 
final bool contractorNamePeriodSpecified = true; // bool | 
final BuiltList<String> contractorNamePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> contractorNamePeriodNotIn = ; // BuiltList<String> | 
final String contractorPanOrGstinPeriodContains = contractorPanOrGstinPeriodContains_example; // String | 
final String contractorPanOrGstinPeriodDoesNotContain = contractorPanOrGstinPeriodDoesNotContain_example; // String | 
final String contractorPanOrGstinPeriodEquals = contractorPanOrGstinPeriodEquals_example; // String | 
final String contractorPanOrGstinPeriodNotEquals = contractorPanOrGstinPeriodNotEquals_example; // String | 
final bool contractorPanOrGstinPeriodSpecified = true; // bool | 
final BuiltList<String> contractorPanOrGstinPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> contractorPanOrGstinPeriodNotIn = ; // BuiltList<String> | 
final String invoiceUrlPeriodContains = invoiceUrlPeriodContains_example; // String | 
final String invoiceUrlPeriodDoesNotContain = invoiceUrlPeriodDoesNotContain_example; // String | 
final String invoiceUrlPeriodEquals = invoiceUrlPeriodEquals_example; // String | 
final String invoiceUrlPeriodNotEquals = invoiceUrlPeriodNotEquals_example; // String | 
final bool invoiceUrlPeriodSpecified = true; // bool | 
final BuiltList<String> invoiceUrlPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> invoiceUrlPeriodNotIn = ; // BuiltList<String> | 
final int workPlanIdPeriodGreaterThan = 789; // int | 
final int workPlanIdPeriodLessThan = 789; // int | 
final int workPlanIdPeriodGreaterThanOrEqual = 789; // int | 
final int workPlanIdPeriodLessThanOrEqual = 789; // int | 
final int workPlanIdPeriodEquals = 789; // int | 
final int workPlanIdPeriodNotEquals = 789; // int | 
final bool workPlanIdPeriodSpecified = true; // bool | 
final BuiltList<int> workPlanIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> workPlanIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final BuiltList<String> sort = ; // BuiltList<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllBudgetLedgers(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, fundSourcePeriodEquals, fundSourcePeriodNotEquals, fundSourcePeriodSpecified, fundSourcePeriodIn, fundSourcePeriodNotIn, sanctionOrderNumberPeriodContains, sanctionOrderNumberPeriodDoesNotContain, sanctionOrderNumberPeriodEquals, sanctionOrderNumberPeriodNotEquals, sanctionOrderNumberPeriodSpecified, sanctionOrderNumberPeriodIn, sanctionOrderNumberPeriodNotIn, allocatedAmountPeriodGreaterThan, allocatedAmountPeriodLessThan, allocatedAmountPeriodGreaterThanOrEqual, allocatedAmountPeriodLessThanOrEqual, allocatedAmountPeriodEquals, allocatedAmountPeriodNotEquals, allocatedAmountPeriodSpecified, allocatedAmountPeriodIn, allocatedAmountPeriodNotIn, disbursedAmountPeriodGreaterThan, disbursedAmountPeriodLessThan, disbursedAmountPeriodGreaterThanOrEqual, disbursedAmountPeriodLessThanOrEqual, disbursedAmountPeriodEquals, disbursedAmountPeriodNotEquals, disbursedAmountPeriodSpecified, disbursedAmountPeriodIn, disbursedAmountPeriodNotIn, transactionDatePeriodGreaterThan, transactionDatePeriodLessThan, transactionDatePeriodGreaterThanOrEqual, transactionDatePeriodLessThanOrEqual, transactionDatePeriodEquals, transactionDatePeriodNotEquals, transactionDatePeriodSpecified, transactionDatePeriodIn, transactionDatePeriodNotIn, contractorNamePeriodContains, contractorNamePeriodDoesNotContain, contractorNamePeriodEquals, contractorNamePeriodNotEquals, contractorNamePeriodSpecified, contractorNamePeriodIn, contractorNamePeriodNotIn, contractorPanOrGstinPeriodContains, contractorPanOrGstinPeriodDoesNotContain, contractorPanOrGstinPeriodEquals, contractorPanOrGstinPeriodNotEquals, contractorPanOrGstinPeriodSpecified, contractorPanOrGstinPeriodIn, contractorPanOrGstinPeriodNotIn, invoiceUrlPeriodContains, invoiceUrlPeriodDoesNotContain, invoiceUrlPeriodEquals, invoiceUrlPeriodNotEquals, invoiceUrlPeriodSpecified, invoiceUrlPeriodIn, invoiceUrlPeriodNotIn, workPlanIdPeriodGreaterThan, workPlanIdPeriodLessThan, workPlanIdPeriodGreaterThanOrEqual, workPlanIdPeriodLessThanOrEqual, workPlanIdPeriodEquals, workPlanIdPeriodNotEquals, workPlanIdPeriodSpecified, workPlanIdPeriodIn, workPlanIdPeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling BudgetLedgerResourceApi->getAllBudgetLedgers: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **idPeriodGreaterThan** | **int**|  | [optional] 
 **idPeriodLessThan** | **int**|  | [optional] 
 **idPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **idPeriodLessThanOrEqual** | **int**|  | [optional] 
 **idPeriodEquals** | **int**|  | [optional] 
 **idPeriodNotEquals** | **int**|  | [optional] 
 **idPeriodSpecified** | **bool**|  | [optional] 
 **idPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **idPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **fundSourcePeriodEquals** | **String**|  | [optional] 
 **fundSourcePeriodNotEquals** | **String**|  | [optional] 
 **fundSourcePeriodSpecified** | **bool**|  | [optional] 
 **fundSourcePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **fundSourcePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **sanctionOrderNumberPeriodContains** | **String**|  | [optional] 
 **sanctionOrderNumberPeriodDoesNotContain** | **String**|  | [optional] 
 **sanctionOrderNumberPeriodEquals** | **String**|  | [optional] 
 **sanctionOrderNumberPeriodNotEquals** | **String**|  | [optional] 
 **sanctionOrderNumberPeriodSpecified** | **bool**|  | [optional] 
 **sanctionOrderNumberPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **sanctionOrderNumberPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **allocatedAmountPeriodGreaterThan** | **num**|  | [optional] 
 **allocatedAmountPeriodLessThan** | **num**|  | [optional] 
 **allocatedAmountPeriodGreaterThanOrEqual** | **num**|  | [optional] 
 **allocatedAmountPeriodLessThanOrEqual** | **num**|  | [optional] 
 **allocatedAmountPeriodEquals** | **num**|  | [optional] 
 **allocatedAmountPeriodNotEquals** | **num**|  | [optional] 
 **allocatedAmountPeriodSpecified** | **bool**|  | [optional] 
 **allocatedAmountPeriodIn** | [**BuiltList&lt;num&gt;**](num.md)|  | [optional] 
 **allocatedAmountPeriodNotIn** | [**BuiltList&lt;num&gt;**](num.md)|  | [optional] 
 **disbursedAmountPeriodGreaterThan** | **num**|  | [optional] 
 **disbursedAmountPeriodLessThan** | **num**|  | [optional] 
 **disbursedAmountPeriodGreaterThanOrEqual** | **num**|  | [optional] 
 **disbursedAmountPeriodLessThanOrEqual** | **num**|  | [optional] 
 **disbursedAmountPeriodEquals** | **num**|  | [optional] 
 **disbursedAmountPeriodNotEquals** | **num**|  | [optional] 
 **disbursedAmountPeriodSpecified** | **bool**|  | [optional] 
 **disbursedAmountPeriodIn** | [**BuiltList&lt;num&gt;**](num.md)|  | [optional] 
 **disbursedAmountPeriodNotIn** | [**BuiltList&lt;num&gt;**](num.md)|  | [optional] 
 **transactionDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **transactionDatePeriodLessThan** | **DateTime**|  | [optional] 
 **transactionDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **transactionDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **transactionDatePeriodEquals** | **DateTime**|  | [optional] 
 **transactionDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **transactionDatePeriodSpecified** | **bool**|  | [optional] 
 **transactionDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **transactionDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **contractorNamePeriodContains** | **String**|  | [optional] 
 **contractorNamePeriodDoesNotContain** | **String**|  | [optional] 
 **contractorNamePeriodEquals** | **String**|  | [optional] 
 **contractorNamePeriodNotEquals** | **String**|  | [optional] 
 **contractorNamePeriodSpecified** | **bool**|  | [optional] 
 **contractorNamePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contractorNamePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contractorPanOrGstinPeriodContains** | **String**|  | [optional] 
 **contractorPanOrGstinPeriodDoesNotContain** | **String**|  | [optional] 
 **contractorPanOrGstinPeriodEquals** | **String**|  | [optional] 
 **contractorPanOrGstinPeriodNotEquals** | **String**|  | [optional] 
 **contractorPanOrGstinPeriodSpecified** | **bool**|  | [optional] 
 **contractorPanOrGstinPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contractorPanOrGstinPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **invoiceUrlPeriodContains** | **String**|  | [optional] 
 **invoiceUrlPeriodDoesNotContain** | **String**|  | [optional] 
 **invoiceUrlPeriodEquals** | **String**|  | [optional] 
 **invoiceUrlPeriodNotEquals** | **String**|  | [optional] 
 **invoiceUrlPeriodSpecified** | **bool**|  | [optional] 
 **invoiceUrlPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **invoiceUrlPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **workPlanIdPeriodGreaterThan** | **int**|  | [optional] 
 **workPlanIdPeriodLessThan** | **int**|  | [optional] 
 **workPlanIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **workPlanIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **workPlanIdPeriodEquals** | **int**|  | [optional] 
 **workPlanIdPeriodNotEquals** | **int**|  | [optional] 
 **workPlanIdPeriodSpecified** | **bool**|  | [optional] 
 **workPlanIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **workPlanIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**BuiltList&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**BuiltList&lt;BudgetLedgerDTO&gt;**](BudgetLedgerDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getBudgetLedger**
> BudgetLedgerDTO getBudgetLedger(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getBudgetLedgerResourceApi();
final int id = 789; // int | 

try {
    final response = api.getBudgetLedger(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling BudgetLedgerResourceApi->getBudgetLedger: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**BudgetLedgerDTO**](BudgetLedgerDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateBudgetLedger**
> BudgetLedgerDTO partialUpdateBudgetLedger(id, budgetLedgerDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getBudgetLedgerResourceApi();
final int id = 789; // int | 
final BudgetLedgerDTO budgetLedgerDTO = ; // BudgetLedgerDTO | 

try {
    final response = api.partialUpdateBudgetLedger(id, budgetLedgerDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling BudgetLedgerResourceApi->partialUpdateBudgetLedger: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **budgetLedgerDTO** | [**BudgetLedgerDTO**](BudgetLedgerDTO.md)|  | 

### Return type

[**BudgetLedgerDTO**](BudgetLedgerDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateBudgetLedger**
> BudgetLedgerDTO updateBudgetLedger(id, budgetLedgerDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getBudgetLedgerResourceApi();
final int id = 789; // int | 
final BudgetLedgerDTO budgetLedgerDTO = ; // BudgetLedgerDTO | 

try {
    final response = api.updateBudgetLedger(id, budgetLedgerDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling BudgetLedgerResourceApi->updateBudgetLedger: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **budgetLedgerDTO** | [**BudgetLedgerDTO**](BudgetLedgerDTO.md)|  | 

### Return type

[**BudgetLedgerDTO**](BudgetLedgerDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

