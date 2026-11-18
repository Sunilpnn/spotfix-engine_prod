# openapi.api.WardProposalResourceApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countWardProposals**](WardProposalResourceApi.md#countwardproposals) | **GET** /api/ward-proposals/count | 
[**createWardProposal**](WardProposalResourceApi.md#createwardproposal) | **POST** /api/ward-proposals | 
[**deleteWardProposal**](WardProposalResourceApi.md#deletewardproposal) | **DELETE** /api/ward-proposals/{id} | 
[**getAllWardProposals**](WardProposalResourceApi.md#getallwardproposals) | **GET** /api/ward-proposals | 
[**getWardProposal**](WardProposalResourceApi.md#getwardproposal) | **GET** /api/ward-proposals/{id} | 
[**partialUpdateWardProposal**](WardProposalResourceApi.md#partialupdatewardproposal) | **PATCH** /api/ward-proposals/{id} | 
[**updateWardProposal**](WardProposalResourceApi.md#updatewardproposal) | **PUT** /api/ward-proposals/{id} | 


# **countWardProposals**
> int countWardProposals(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, estimatedCostPeriodGreaterThan, estimatedCostPeriodLessThan, estimatedCostPeriodGreaterThanOrEqual, estimatedCostPeriodLessThanOrEqual, estimatedCostPeriodEquals, estimatedCostPeriodNotEquals, estimatedCostPeriodSpecified, estimatedCostPeriodIn, estimatedCostPeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, wardSabhaEligiblePeriodEquals, wardSabhaEligiblePeriodNotEquals, wardSabhaEligiblePeriodSpecified, wardSabhaEligiblePeriodIn, wardSabhaEligiblePeriodNotIn, supportCountPeriodGreaterThan, supportCountPeriodLessThan, supportCountPeriodGreaterThanOrEqual, supportCountPeriodLessThanOrEqual, supportCountPeriodEquals, supportCountPeriodNotEquals, supportCountPeriodSpecified, supportCountPeriodIn, supportCountPeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, deadlinePeriodGreaterThan, deadlinePeriodLessThan, deadlinePeriodGreaterThanOrEqual, deadlinePeriodLessThanOrEqual, deadlinePeriodEquals, deadlinePeriodNotEquals, deadlinePeriodSpecified, deadlinePeriodIn, deadlinePeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, proposerIdPeriodGreaterThan, proposerIdPeriodLessThan, proposerIdPeriodGreaterThanOrEqual, proposerIdPeriodLessThanOrEqual, proposerIdPeriodEquals, proposerIdPeriodNotEquals, proposerIdPeriodSpecified, proposerIdPeriodIn, proposerIdPeriodNotIn, distinct)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardProposalResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String titlePeriodContains = titlePeriodContains_example; // String | 
final String titlePeriodDoesNotContain = titlePeriodDoesNotContain_example; // String | 
final String titlePeriodEquals = titlePeriodEquals_example; // String | 
final String titlePeriodNotEquals = titlePeriodNotEquals_example; // String | 
final bool titlePeriodSpecified = true; // bool | 
final BuiltList<String> titlePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> titlePeriodNotIn = ; // BuiltList<String> | 
final String categoryPeriodEquals = categoryPeriodEquals_example; // String | 
final String categoryPeriodNotEquals = categoryPeriodNotEquals_example; // String | 
final bool categoryPeriodSpecified = true; // bool | 
final BuiltList<String> categoryPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> categoryPeriodNotIn = ; // BuiltList<String> | 
final num estimatedCostPeriodGreaterThan = 8.14; // num | 
final num estimatedCostPeriodLessThan = 8.14; // num | 
final num estimatedCostPeriodGreaterThanOrEqual = 8.14; // num | 
final num estimatedCostPeriodLessThanOrEqual = 8.14; // num | 
final num estimatedCostPeriodEquals = 8.14; // num | 
final num estimatedCostPeriodNotEquals = 8.14; // num | 
final bool estimatedCostPeriodSpecified = true; // bool | 
final BuiltList<num> estimatedCostPeriodIn = ; // BuiltList<num> | 
final BuiltList<num> estimatedCostPeriodNotIn = ; // BuiltList<num> | 
final String statusPeriodEquals = statusPeriodEquals_example; // String | 
final String statusPeriodNotEquals = statusPeriodNotEquals_example; // String | 
final bool statusPeriodSpecified = true; // bool | 
final BuiltList<String> statusPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> statusPeriodNotIn = ; // BuiltList<String> | 
final bool wardSabhaEligiblePeriodEquals = true; // bool | 
final bool wardSabhaEligiblePeriodNotEquals = true; // bool | 
final bool wardSabhaEligiblePeriodSpecified = true; // bool | 
final BuiltList<bool> wardSabhaEligiblePeriodIn = ; // BuiltList<bool> | 
final BuiltList<bool> wardSabhaEligiblePeriodNotIn = ; // BuiltList<bool> | 
final int supportCountPeriodGreaterThan = 56; // int | 
final int supportCountPeriodLessThan = 56; // int | 
final int supportCountPeriodGreaterThanOrEqual = 56; // int | 
final int supportCountPeriodLessThanOrEqual = 56; // int | 
final int supportCountPeriodEquals = 56; // int | 
final int supportCountPeriodNotEquals = 56; // int | 
final bool supportCountPeriodSpecified = true; // bool | 
final BuiltList<int> supportCountPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> supportCountPeriodNotIn = ; // BuiltList<int> | 
final DateTime createdDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool createdDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> createdDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> createdDatePeriodNotIn = ; // BuiltList<DateTime> | 
final DateTime deadlinePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deadlinePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deadlinePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deadlinePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deadlinePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deadlinePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool deadlinePeriodSpecified = true; // bool | 
final BuiltList<DateTime> deadlinePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> deadlinePeriodNotIn = ; // BuiltList<DateTime> | 
final int wardIdPeriodGreaterThan = 789; // int | 
final int wardIdPeriodLessThan = 789; // int | 
final int wardIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardIdPeriodLessThanOrEqual = 789; // int | 
final int wardIdPeriodEquals = 789; // int | 
final int wardIdPeriodNotEquals = 789; // int | 
final bool wardIdPeriodSpecified = true; // bool | 
final BuiltList<int> wardIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> wardIdPeriodNotIn = ; // BuiltList<int> | 
final int proposerIdPeriodGreaterThan = 789; // int | 
final int proposerIdPeriodLessThan = 789; // int | 
final int proposerIdPeriodGreaterThanOrEqual = 789; // int | 
final int proposerIdPeriodLessThanOrEqual = 789; // int | 
final int proposerIdPeriodEquals = 789; // int | 
final int proposerIdPeriodNotEquals = 789; // int | 
final bool proposerIdPeriodSpecified = true; // bool | 
final BuiltList<int> proposerIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> proposerIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 

try {
    final response = api.countWardProposals(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, estimatedCostPeriodGreaterThan, estimatedCostPeriodLessThan, estimatedCostPeriodGreaterThanOrEqual, estimatedCostPeriodLessThanOrEqual, estimatedCostPeriodEquals, estimatedCostPeriodNotEquals, estimatedCostPeriodSpecified, estimatedCostPeriodIn, estimatedCostPeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, wardSabhaEligiblePeriodEquals, wardSabhaEligiblePeriodNotEquals, wardSabhaEligiblePeriodSpecified, wardSabhaEligiblePeriodIn, wardSabhaEligiblePeriodNotIn, supportCountPeriodGreaterThan, supportCountPeriodLessThan, supportCountPeriodGreaterThanOrEqual, supportCountPeriodLessThanOrEqual, supportCountPeriodEquals, supportCountPeriodNotEquals, supportCountPeriodSpecified, supportCountPeriodIn, supportCountPeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, deadlinePeriodGreaterThan, deadlinePeriodLessThan, deadlinePeriodGreaterThanOrEqual, deadlinePeriodLessThanOrEqual, deadlinePeriodEquals, deadlinePeriodNotEquals, deadlinePeriodSpecified, deadlinePeriodIn, deadlinePeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, proposerIdPeriodGreaterThan, proposerIdPeriodLessThan, proposerIdPeriodGreaterThanOrEqual, proposerIdPeriodLessThanOrEqual, proposerIdPeriodEquals, proposerIdPeriodNotEquals, proposerIdPeriodSpecified, proposerIdPeriodIn, proposerIdPeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardProposalResourceApi->countWardProposals: $e\n');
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
 **titlePeriodContains** | **String**|  | [optional] 
 **titlePeriodDoesNotContain** | **String**|  | [optional] 
 **titlePeriodEquals** | **String**|  | [optional] 
 **titlePeriodNotEquals** | **String**|  | [optional] 
 **titlePeriodSpecified** | **bool**|  | [optional] 
 **titlePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **titlePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodEquals** | **String**|  | [optional] 
 **categoryPeriodNotEquals** | **String**|  | [optional] 
 **categoryPeriodSpecified** | **bool**|  | [optional] 
 **categoryPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **estimatedCostPeriodGreaterThan** | **num**|  | [optional] 
 **estimatedCostPeriodLessThan** | **num**|  | [optional] 
 **estimatedCostPeriodGreaterThanOrEqual** | **num**|  | [optional] 
 **estimatedCostPeriodLessThanOrEqual** | **num**|  | [optional] 
 **estimatedCostPeriodEquals** | **num**|  | [optional] 
 **estimatedCostPeriodNotEquals** | **num**|  | [optional] 
 **estimatedCostPeriodSpecified** | **bool**|  | [optional] 
 **estimatedCostPeriodIn** | [**BuiltList&lt;num&gt;**](num.md)|  | [optional] 
 **estimatedCostPeriodNotIn** | [**BuiltList&lt;num&gt;**](num.md)|  | [optional] 
 **statusPeriodEquals** | **String**|  | [optional] 
 **statusPeriodNotEquals** | **String**|  | [optional] 
 **statusPeriodSpecified** | **bool**|  | [optional] 
 **statusPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **statusPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **wardSabhaEligiblePeriodEquals** | **bool**|  | [optional] 
 **wardSabhaEligiblePeriodNotEquals** | **bool**|  | [optional] 
 **wardSabhaEligiblePeriodSpecified** | **bool**|  | [optional] 
 **wardSabhaEligiblePeriodIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **wardSabhaEligiblePeriodNotIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **supportCountPeriodGreaterThan** | **int**|  | [optional] 
 **supportCountPeriodLessThan** | **int**|  | [optional] 
 **supportCountPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **supportCountPeriodLessThanOrEqual** | **int**|  | [optional] 
 **supportCountPeriodEquals** | **int**|  | [optional] 
 **supportCountPeriodNotEquals** | **int**|  | [optional] 
 **supportCountPeriodSpecified** | **bool**|  | [optional] 
 **supportCountPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **supportCountPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **createdDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThan** | **DateTime**|  | [optional] 
 **createdDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodSpecified** | **bool**|  | [optional] 
 **createdDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **createdDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **deadlinePeriodGreaterThan** | **DateTime**|  | [optional] 
 **deadlinePeriodLessThan** | **DateTime**|  | [optional] 
 **deadlinePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **deadlinePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **deadlinePeriodEquals** | **DateTime**|  | [optional] 
 **deadlinePeriodNotEquals** | **DateTime**|  | [optional] 
 **deadlinePeriodSpecified** | **bool**|  | [optional] 
 **deadlinePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **deadlinePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **wardIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardIdPeriodLessThan** | **int**|  | [optional] 
 **wardIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodEquals** | **int**|  | [optional] 
 **wardIdPeriodNotEquals** | **int**|  | [optional] 
 **wardIdPeriodSpecified** | **bool**|  | [optional] 
 **wardIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **proposerIdPeriodGreaterThan** | **int**|  | [optional] 
 **proposerIdPeriodLessThan** | **int**|  | [optional] 
 **proposerIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **proposerIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **proposerIdPeriodEquals** | **int**|  | [optional] 
 **proposerIdPeriodNotEquals** | **int**|  | [optional] 
 **proposerIdPeriodSpecified** | **bool**|  | [optional] 
 **proposerIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **proposerIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 

### Return type

**int**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createWardProposal**
> WardProposalDTO createWardProposal(wardProposalDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardProposalResourceApi();
final WardProposalDTO wardProposalDTO = ; // WardProposalDTO | 

try {
    final response = api.createWardProposal(wardProposalDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardProposalResourceApi->createWardProposal: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **wardProposalDTO** | [**WardProposalDTO**](WardProposalDTO.md)|  | 

### Return type

[**WardProposalDTO**](WardProposalDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteWardProposal**
> deleteWardProposal(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardProposalResourceApi();
final int id = 789; // int | 

try {
    api.deleteWardProposal(id);
} on DioException catch (e) {
    print('Exception when calling WardProposalResourceApi->deleteWardProposal: $e\n');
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

# **getAllWardProposals**
> BuiltList<WardProposalDTO> getAllWardProposals(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, estimatedCostPeriodGreaterThan, estimatedCostPeriodLessThan, estimatedCostPeriodGreaterThanOrEqual, estimatedCostPeriodLessThanOrEqual, estimatedCostPeriodEquals, estimatedCostPeriodNotEquals, estimatedCostPeriodSpecified, estimatedCostPeriodIn, estimatedCostPeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, wardSabhaEligiblePeriodEquals, wardSabhaEligiblePeriodNotEquals, wardSabhaEligiblePeriodSpecified, wardSabhaEligiblePeriodIn, wardSabhaEligiblePeriodNotIn, supportCountPeriodGreaterThan, supportCountPeriodLessThan, supportCountPeriodGreaterThanOrEqual, supportCountPeriodLessThanOrEqual, supportCountPeriodEquals, supportCountPeriodNotEquals, supportCountPeriodSpecified, supportCountPeriodIn, supportCountPeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, deadlinePeriodGreaterThan, deadlinePeriodLessThan, deadlinePeriodGreaterThanOrEqual, deadlinePeriodLessThanOrEqual, deadlinePeriodEquals, deadlinePeriodNotEquals, deadlinePeriodSpecified, deadlinePeriodIn, deadlinePeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, proposerIdPeriodGreaterThan, proposerIdPeriodLessThan, proposerIdPeriodGreaterThanOrEqual, proposerIdPeriodLessThanOrEqual, proposerIdPeriodEquals, proposerIdPeriodNotEquals, proposerIdPeriodSpecified, proposerIdPeriodIn, proposerIdPeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardProposalResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String titlePeriodContains = titlePeriodContains_example; // String | 
final String titlePeriodDoesNotContain = titlePeriodDoesNotContain_example; // String | 
final String titlePeriodEquals = titlePeriodEquals_example; // String | 
final String titlePeriodNotEquals = titlePeriodNotEquals_example; // String | 
final bool titlePeriodSpecified = true; // bool | 
final BuiltList<String> titlePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> titlePeriodNotIn = ; // BuiltList<String> | 
final String categoryPeriodEquals = categoryPeriodEquals_example; // String | 
final String categoryPeriodNotEquals = categoryPeriodNotEquals_example; // String | 
final bool categoryPeriodSpecified = true; // bool | 
final BuiltList<String> categoryPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> categoryPeriodNotIn = ; // BuiltList<String> | 
final num estimatedCostPeriodGreaterThan = 8.14; // num | 
final num estimatedCostPeriodLessThan = 8.14; // num | 
final num estimatedCostPeriodGreaterThanOrEqual = 8.14; // num | 
final num estimatedCostPeriodLessThanOrEqual = 8.14; // num | 
final num estimatedCostPeriodEquals = 8.14; // num | 
final num estimatedCostPeriodNotEquals = 8.14; // num | 
final bool estimatedCostPeriodSpecified = true; // bool | 
final BuiltList<num> estimatedCostPeriodIn = ; // BuiltList<num> | 
final BuiltList<num> estimatedCostPeriodNotIn = ; // BuiltList<num> | 
final String statusPeriodEquals = statusPeriodEquals_example; // String | 
final String statusPeriodNotEquals = statusPeriodNotEquals_example; // String | 
final bool statusPeriodSpecified = true; // bool | 
final BuiltList<String> statusPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> statusPeriodNotIn = ; // BuiltList<String> | 
final bool wardSabhaEligiblePeriodEquals = true; // bool | 
final bool wardSabhaEligiblePeriodNotEquals = true; // bool | 
final bool wardSabhaEligiblePeriodSpecified = true; // bool | 
final BuiltList<bool> wardSabhaEligiblePeriodIn = ; // BuiltList<bool> | 
final BuiltList<bool> wardSabhaEligiblePeriodNotIn = ; // BuiltList<bool> | 
final int supportCountPeriodGreaterThan = 56; // int | 
final int supportCountPeriodLessThan = 56; // int | 
final int supportCountPeriodGreaterThanOrEqual = 56; // int | 
final int supportCountPeriodLessThanOrEqual = 56; // int | 
final int supportCountPeriodEquals = 56; // int | 
final int supportCountPeriodNotEquals = 56; // int | 
final bool supportCountPeriodSpecified = true; // bool | 
final BuiltList<int> supportCountPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> supportCountPeriodNotIn = ; // BuiltList<int> | 
final DateTime createdDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool createdDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> createdDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> createdDatePeriodNotIn = ; // BuiltList<DateTime> | 
final DateTime deadlinePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deadlinePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deadlinePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deadlinePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deadlinePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deadlinePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool deadlinePeriodSpecified = true; // bool | 
final BuiltList<DateTime> deadlinePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> deadlinePeriodNotIn = ; // BuiltList<DateTime> | 
final int wardIdPeriodGreaterThan = 789; // int | 
final int wardIdPeriodLessThan = 789; // int | 
final int wardIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardIdPeriodLessThanOrEqual = 789; // int | 
final int wardIdPeriodEquals = 789; // int | 
final int wardIdPeriodNotEquals = 789; // int | 
final bool wardIdPeriodSpecified = true; // bool | 
final BuiltList<int> wardIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> wardIdPeriodNotIn = ; // BuiltList<int> | 
final int proposerIdPeriodGreaterThan = 789; // int | 
final int proposerIdPeriodLessThan = 789; // int | 
final int proposerIdPeriodGreaterThanOrEqual = 789; // int | 
final int proposerIdPeriodLessThanOrEqual = 789; // int | 
final int proposerIdPeriodEquals = 789; // int | 
final int proposerIdPeriodNotEquals = 789; // int | 
final bool proposerIdPeriodSpecified = true; // bool | 
final BuiltList<int> proposerIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> proposerIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final BuiltList<String> sort = ; // BuiltList<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllWardProposals(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, estimatedCostPeriodGreaterThan, estimatedCostPeriodLessThan, estimatedCostPeriodGreaterThanOrEqual, estimatedCostPeriodLessThanOrEqual, estimatedCostPeriodEquals, estimatedCostPeriodNotEquals, estimatedCostPeriodSpecified, estimatedCostPeriodIn, estimatedCostPeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, wardSabhaEligiblePeriodEquals, wardSabhaEligiblePeriodNotEquals, wardSabhaEligiblePeriodSpecified, wardSabhaEligiblePeriodIn, wardSabhaEligiblePeriodNotIn, supportCountPeriodGreaterThan, supportCountPeriodLessThan, supportCountPeriodGreaterThanOrEqual, supportCountPeriodLessThanOrEqual, supportCountPeriodEquals, supportCountPeriodNotEquals, supportCountPeriodSpecified, supportCountPeriodIn, supportCountPeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, deadlinePeriodGreaterThan, deadlinePeriodLessThan, deadlinePeriodGreaterThanOrEqual, deadlinePeriodLessThanOrEqual, deadlinePeriodEquals, deadlinePeriodNotEquals, deadlinePeriodSpecified, deadlinePeriodIn, deadlinePeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, proposerIdPeriodGreaterThan, proposerIdPeriodLessThan, proposerIdPeriodGreaterThanOrEqual, proposerIdPeriodLessThanOrEqual, proposerIdPeriodEquals, proposerIdPeriodNotEquals, proposerIdPeriodSpecified, proposerIdPeriodIn, proposerIdPeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardProposalResourceApi->getAllWardProposals: $e\n');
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
 **titlePeriodContains** | **String**|  | [optional] 
 **titlePeriodDoesNotContain** | **String**|  | [optional] 
 **titlePeriodEquals** | **String**|  | [optional] 
 **titlePeriodNotEquals** | **String**|  | [optional] 
 **titlePeriodSpecified** | **bool**|  | [optional] 
 **titlePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **titlePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodEquals** | **String**|  | [optional] 
 **categoryPeriodNotEquals** | **String**|  | [optional] 
 **categoryPeriodSpecified** | **bool**|  | [optional] 
 **categoryPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **estimatedCostPeriodGreaterThan** | **num**|  | [optional] 
 **estimatedCostPeriodLessThan** | **num**|  | [optional] 
 **estimatedCostPeriodGreaterThanOrEqual** | **num**|  | [optional] 
 **estimatedCostPeriodLessThanOrEqual** | **num**|  | [optional] 
 **estimatedCostPeriodEquals** | **num**|  | [optional] 
 **estimatedCostPeriodNotEquals** | **num**|  | [optional] 
 **estimatedCostPeriodSpecified** | **bool**|  | [optional] 
 **estimatedCostPeriodIn** | [**BuiltList&lt;num&gt;**](num.md)|  | [optional] 
 **estimatedCostPeriodNotIn** | [**BuiltList&lt;num&gt;**](num.md)|  | [optional] 
 **statusPeriodEquals** | **String**|  | [optional] 
 **statusPeriodNotEquals** | **String**|  | [optional] 
 **statusPeriodSpecified** | **bool**|  | [optional] 
 **statusPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **statusPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **wardSabhaEligiblePeriodEquals** | **bool**|  | [optional] 
 **wardSabhaEligiblePeriodNotEquals** | **bool**|  | [optional] 
 **wardSabhaEligiblePeriodSpecified** | **bool**|  | [optional] 
 **wardSabhaEligiblePeriodIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **wardSabhaEligiblePeriodNotIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **supportCountPeriodGreaterThan** | **int**|  | [optional] 
 **supportCountPeriodLessThan** | **int**|  | [optional] 
 **supportCountPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **supportCountPeriodLessThanOrEqual** | **int**|  | [optional] 
 **supportCountPeriodEquals** | **int**|  | [optional] 
 **supportCountPeriodNotEquals** | **int**|  | [optional] 
 **supportCountPeriodSpecified** | **bool**|  | [optional] 
 **supportCountPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **supportCountPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **createdDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThan** | **DateTime**|  | [optional] 
 **createdDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodSpecified** | **bool**|  | [optional] 
 **createdDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **createdDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **deadlinePeriodGreaterThan** | **DateTime**|  | [optional] 
 **deadlinePeriodLessThan** | **DateTime**|  | [optional] 
 **deadlinePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **deadlinePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **deadlinePeriodEquals** | **DateTime**|  | [optional] 
 **deadlinePeriodNotEquals** | **DateTime**|  | [optional] 
 **deadlinePeriodSpecified** | **bool**|  | [optional] 
 **deadlinePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **deadlinePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **wardIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardIdPeriodLessThan** | **int**|  | [optional] 
 **wardIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodEquals** | **int**|  | [optional] 
 **wardIdPeriodNotEquals** | **int**|  | [optional] 
 **wardIdPeriodSpecified** | **bool**|  | [optional] 
 **wardIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **proposerIdPeriodGreaterThan** | **int**|  | [optional] 
 **proposerIdPeriodLessThan** | **int**|  | [optional] 
 **proposerIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **proposerIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **proposerIdPeriodEquals** | **int**|  | [optional] 
 **proposerIdPeriodNotEquals** | **int**|  | [optional] 
 **proposerIdPeriodSpecified** | **bool**|  | [optional] 
 **proposerIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **proposerIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**BuiltList&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**BuiltList&lt;WardProposalDTO&gt;**](WardProposalDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWardProposal**
> WardProposalDTO getWardProposal(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardProposalResourceApi();
final int id = 789; // int | 

try {
    final response = api.getWardProposal(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardProposalResourceApi->getWardProposal: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**WardProposalDTO**](WardProposalDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateWardProposal**
> WardProposalDTO partialUpdateWardProposal(id, wardProposalDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardProposalResourceApi();
final int id = 789; // int | 
final WardProposalDTO wardProposalDTO = ; // WardProposalDTO | 

try {
    final response = api.partialUpdateWardProposal(id, wardProposalDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardProposalResourceApi->partialUpdateWardProposal: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **wardProposalDTO** | [**WardProposalDTO**](WardProposalDTO.md)|  | 

### Return type

[**WardProposalDTO**](WardProposalDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWardProposal**
> WardProposalDTO updateWardProposal(id, wardProposalDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardProposalResourceApi();
final int id = 789; // int | 
final WardProposalDTO wardProposalDTO = ; // WardProposalDTO | 

try {
    final response = api.updateWardProposal(id, wardProposalDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardProposalResourceApi->updateWardProposal: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **wardProposalDTO** | [**WardProposalDTO**](WardProposalDTO.md)|  | 

### Return type

[**WardProposalDTO**](WardProposalDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

