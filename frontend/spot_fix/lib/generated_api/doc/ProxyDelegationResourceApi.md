# openapi.api.ProxyDelegationResourceApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countProxyDelegations**](ProxyDelegationResourceApi.md#countproxydelegations) | **GET** /api/proxy-delegations/count | 
[**createProxyDelegation**](ProxyDelegationResourceApi.md#createproxydelegation) | **POST** /api/proxy-delegations | 
[**deleteProxyDelegation**](ProxyDelegationResourceApi.md#deleteproxydelegation) | **DELETE** /api/proxy-delegations/{id} | 
[**getAllProxyDelegations**](ProxyDelegationResourceApi.md#getallproxydelegations) | **GET** /api/proxy-delegations | 
[**getProxyDelegation**](ProxyDelegationResourceApi.md#getproxydelegation) | **GET** /api/proxy-delegations/{id} | 
[**partialUpdateProxyDelegation**](ProxyDelegationResourceApi.md#partialupdateproxydelegation) | **PATCH** /api/proxy-delegations/{id} | 
[**updateProxyDelegation**](ProxyDelegationResourceApi.md#updateproxydelegation) | **PUT** /api/proxy-delegations/{id} | 


# **countProxyDelegations**
> int countProxyDelegations(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, scopePeriodEquals, scopePeriodNotEquals, scopePeriodSpecified, scopePeriodIn, scopePeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, delegatedDatePeriodGreaterThan, delegatedDatePeriodLessThan, delegatedDatePeriodGreaterThanOrEqual, delegatedDatePeriodLessThanOrEqual, delegatedDatePeriodEquals, delegatedDatePeriodNotEquals, delegatedDatePeriodSpecified, delegatedDatePeriodIn, delegatedDatePeriodNotIn, expiryDatePeriodGreaterThan, expiryDatePeriodLessThan, expiryDatePeriodGreaterThanOrEqual, expiryDatePeriodLessThanOrEqual, expiryDatePeriodEquals, expiryDatePeriodNotEquals, expiryDatePeriodSpecified, expiryDatePeriodIn, expiryDatePeriodNotIn, activePeriodEquals, activePeriodNotEquals, activePeriodSpecified, activePeriodIn, activePeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, delegatorIdPeriodGreaterThan, delegatorIdPeriodLessThan, delegatorIdPeriodGreaterThanOrEqual, delegatorIdPeriodLessThanOrEqual, delegatorIdPeriodEquals, delegatorIdPeriodNotEquals, delegatorIdPeriodSpecified, delegatorIdPeriodIn, delegatorIdPeriodNotIn, delegateeIdPeriodGreaterThan, delegateeIdPeriodLessThan, delegateeIdPeriodGreaterThanOrEqual, delegateeIdPeriodLessThanOrEqual, delegateeIdPeriodEquals, delegateeIdPeriodNotEquals, delegateeIdPeriodSpecified, delegateeIdPeriodIn, delegateeIdPeriodNotIn, distinct)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getProxyDelegationResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String scopePeriodEquals = scopePeriodEquals_example; // String | 
final String scopePeriodNotEquals = scopePeriodNotEquals_example; // String | 
final bool scopePeriodSpecified = true; // bool | 
final BuiltList<String> scopePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> scopePeriodNotIn = ; // BuiltList<String> | 
final String categoryPeriodEquals = categoryPeriodEquals_example; // String | 
final String categoryPeriodNotEquals = categoryPeriodNotEquals_example; // String | 
final bool categoryPeriodSpecified = true; // bool | 
final BuiltList<String> categoryPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> categoryPeriodNotIn = ; // BuiltList<String> | 
final DateTime delegatedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime delegatedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime delegatedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime delegatedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime delegatedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime delegatedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool delegatedDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> delegatedDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> delegatedDatePeriodNotIn = ; // BuiltList<DateTime> | 
final DateTime expiryDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expiryDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expiryDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expiryDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expiryDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expiryDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool expiryDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> expiryDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> expiryDatePeriodNotIn = ; // BuiltList<DateTime> | 
final bool activePeriodEquals = true; // bool | 
final bool activePeriodNotEquals = true; // bool | 
final bool activePeriodSpecified = true; // bool | 
final BuiltList<bool> activePeriodIn = ; // BuiltList<bool> | 
final BuiltList<bool> activePeriodNotIn = ; // BuiltList<bool> | 
final int wardIdPeriodGreaterThan = 789; // int | 
final int wardIdPeriodLessThan = 789; // int | 
final int wardIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardIdPeriodLessThanOrEqual = 789; // int | 
final int wardIdPeriodEquals = 789; // int | 
final int wardIdPeriodNotEquals = 789; // int | 
final bool wardIdPeriodSpecified = true; // bool | 
final BuiltList<int> wardIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> wardIdPeriodNotIn = ; // BuiltList<int> | 
final int delegatorIdPeriodGreaterThan = 789; // int | 
final int delegatorIdPeriodLessThan = 789; // int | 
final int delegatorIdPeriodGreaterThanOrEqual = 789; // int | 
final int delegatorIdPeriodLessThanOrEqual = 789; // int | 
final int delegatorIdPeriodEquals = 789; // int | 
final int delegatorIdPeriodNotEquals = 789; // int | 
final bool delegatorIdPeriodSpecified = true; // bool | 
final BuiltList<int> delegatorIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> delegatorIdPeriodNotIn = ; // BuiltList<int> | 
final int delegateeIdPeriodGreaterThan = 789; // int | 
final int delegateeIdPeriodLessThan = 789; // int | 
final int delegateeIdPeriodGreaterThanOrEqual = 789; // int | 
final int delegateeIdPeriodLessThanOrEqual = 789; // int | 
final int delegateeIdPeriodEquals = 789; // int | 
final int delegateeIdPeriodNotEquals = 789; // int | 
final bool delegateeIdPeriodSpecified = true; // bool | 
final BuiltList<int> delegateeIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> delegateeIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 

try {
    final response = api.countProxyDelegations(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, scopePeriodEquals, scopePeriodNotEquals, scopePeriodSpecified, scopePeriodIn, scopePeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, delegatedDatePeriodGreaterThan, delegatedDatePeriodLessThan, delegatedDatePeriodGreaterThanOrEqual, delegatedDatePeriodLessThanOrEqual, delegatedDatePeriodEquals, delegatedDatePeriodNotEquals, delegatedDatePeriodSpecified, delegatedDatePeriodIn, delegatedDatePeriodNotIn, expiryDatePeriodGreaterThan, expiryDatePeriodLessThan, expiryDatePeriodGreaterThanOrEqual, expiryDatePeriodLessThanOrEqual, expiryDatePeriodEquals, expiryDatePeriodNotEquals, expiryDatePeriodSpecified, expiryDatePeriodIn, expiryDatePeriodNotIn, activePeriodEquals, activePeriodNotEquals, activePeriodSpecified, activePeriodIn, activePeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, delegatorIdPeriodGreaterThan, delegatorIdPeriodLessThan, delegatorIdPeriodGreaterThanOrEqual, delegatorIdPeriodLessThanOrEqual, delegatorIdPeriodEquals, delegatorIdPeriodNotEquals, delegatorIdPeriodSpecified, delegatorIdPeriodIn, delegatorIdPeriodNotIn, delegateeIdPeriodGreaterThan, delegateeIdPeriodLessThan, delegateeIdPeriodGreaterThanOrEqual, delegateeIdPeriodLessThanOrEqual, delegateeIdPeriodEquals, delegateeIdPeriodNotEquals, delegateeIdPeriodSpecified, delegateeIdPeriodIn, delegateeIdPeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ProxyDelegationResourceApi->countProxyDelegations: $e\n');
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
 **scopePeriodEquals** | **String**|  | [optional] 
 **scopePeriodNotEquals** | **String**|  | [optional] 
 **scopePeriodSpecified** | **bool**|  | [optional] 
 **scopePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **scopePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodEquals** | **String**|  | [optional] 
 **categoryPeriodNotEquals** | **String**|  | [optional] 
 **categoryPeriodSpecified** | **bool**|  | [optional] 
 **categoryPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **delegatedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **delegatedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **delegatedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **delegatedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **delegatedDatePeriodEquals** | **DateTime**|  | [optional] 
 **delegatedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **delegatedDatePeriodSpecified** | **bool**|  | [optional] 
 **delegatedDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **delegatedDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expiryDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **expiryDatePeriodLessThan** | **DateTime**|  | [optional] 
 **expiryDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **expiryDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **expiryDatePeriodEquals** | **DateTime**|  | [optional] 
 **expiryDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **expiryDatePeriodSpecified** | **bool**|  | [optional] 
 **expiryDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expiryDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **activePeriodEquals** | **bool**|  | [optional] 
 **activePeriodNotEquals** | **bool**|  | [optional] 
 **activePeriodSpecified** | **bool**|  | [optional] 
 **activePeriodIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **activePeriodNotIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **wardIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardIdPeriodLessThan** | **int**|  | [optional] 
 **wardIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodEquals** | **int**|  | [optional] 
 **wardIdPeriodNotEquals** | **int**|  | [optional] 
 **wardIdPeriodSpecified** | **bool**|  | [optional] 
 **wardIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **delegatorIdPeriodGreaterThan** | **int**|  | [optional] 
 **delegatorIdPeriodLessThan** | **int**|  | [optional] 
 **delegatorIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **delegatorIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **delegatorIdPeriodEquals** | **int**|  | [optional] 
 **delegatorIdPeriodNotEquals** | **int**|  | [optional] 
 **delegatorIdPeriodSpecified** | **bool**|  | [optional] 
 **delegatorIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **delegatorIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **delegateeIdPeriodGreaterThan** | **int**|  | [optional] 
 **delegateeIdPeriodLessThan** | **int**|  | [optional] 
 **delegateeIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **delegateeIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **delegateeIdPeriodEquals** | **int**|  | [optional] 
 **delegateeIdPeriodNotEquals** | **int**|  | [optional] 
 **delegateeIdPeriodSpecified** | **bool**|  | [optional] 
 **delegateeIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **delegateeIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 

### Return type

**int**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createProxyDelegation**
> ProxyDelegationDTO createProxyDelegation(proxyDelegationDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getProxyDelegationResourceApi();
final ProxyDelegationDTO proxyDelegationDTO = ; // ProxyDelegationDTO | 

try {
    final response = api.createProxyDelegation(proxyDelegationDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ProxyDelegationResourceApi->createProxyDelegation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **proxyDelegationDTO** | [**ProxyDelegationDTO**](ProxyDelegationDTO.md)|  | 

### Return type

[**ProxyDelegationDTO**](ProxyDelegationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteProxyDelegation**
> deleteProxyDelegation(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getProxyDelegationResourceApi();
final int id = 789; // int | 

try {
    api.deleteProxyDelegation(id);
} on DioException catch (e) {
    print('Exception when calling ProxyDelegationResourceApi->deleteProxyDelegation: $e\n');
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

# **getAllProxyDelegations**
> BuiltList<ProxyDelegationDTO> getAllProxyDelegations(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, scopePeriodEquals, scopePeriodNotEquals, scopePeriodSpecified, scopePeriodIn, scopePeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, delegatedDatePeriodGreaterThan, delegatedDatePeriodLessThan, delegatedDatePeriodGreaterThanOrEqual, delegatedDatePeriodLessThanOrEqual, delegatedDatePeriodEquals, delegatedDatePeriodNotEquals, delegatedDatePeriodSpecified, delegatedDatePeriodIn, delegatedDatePeriodNotIn, expiryDatePeriodGreaterThan, expiryDatePeriodLessThan, expiryDatePeriodGreaterThanOrEqual, expiryDatePeriodLessThanOrEqual, expiryDatePeriodEquals, expiryDatePeriodNotEquals, expiryDatePeriodSpecified, expiryDatePeriodIn, expiryDatePeriodNotIn, activePeriodEquals, activePeriodNotEquals, activePeriodSpecified, activePeriodIn, activePeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, delegatorIdPeriodGreaterThan, delegatorIdPeriodLessThan, delegatorIdPeriodGreaterThanOrEqual, delegatorIdPeriodLessThanOrEqual, delegatorIdPeriodEquals, delegatorIdPeriodNotEquals, delegatorIdPeriodSpecified, delegatorIdPeriodIn, delegatorIdPeriodNotIn, delegateeIdPeriodGreaterThan, delegateeIdPeriodLessThan, delegateeIdPeriodGreaterThanOrEqual, delegateeIdPeriodLessThanOrEqual, delegateeIdPeriodEquals, delegateeIdPeriodNotEquals, delegateeIdPeriodSpecified, delegateeIdPeriodIn, delegateeIdPeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getProxyDelegationResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String scopePeriodEquals = scopePeriodEquals_example; // String | 
final String scopePeriodNotEquals = scopePeriodNotEquals_example; // String | 
final bool scopePeriodSpecified = true; // bool | 
final BuiltList<String> scopePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> scopePeriodNotIn = ; // BuiltList<String> | 
final String categoryPeriodEquals = categoryPeriodEquals_example; // String | 
final String categoryPeriodNotEquals = categoryPeriodNotEquals_example; // String | 
final bool categoryPeriodSpecified = true; // bool | 
final BuiltList<String> categoryPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> categoryPeriodNotIn = ; // BuiltList<String> | 
final DateTime delegatedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime delegatedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime delegatedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime delegatedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime delegatedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime delegatedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool delegatedDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> delegatedDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> delegatedDatePeriodNotIn = ; // BuiltList<DateTime> | 
final DateTime expiryDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expiryDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expiryDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expiryDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expiryDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expiryDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool expiryDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> expiryDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> expiryDatePeriodNotIn = ; // BuiltList<DateTime> | 
final bool activePeriodEquals = true; // bool | 
final bool activePeriodNotEquals = true; // bool | 
final bool activePeriodSpecified = true; // bool | 
final BuiltList<bool> activePeriodIn = ; // BuiltList<bool> | 
final BuiltList<bool> activePeriodNotIn = ; // BuiltList<bool> | 
final int wardIdPeriodGreaterThan = 789; // int | 
final int wardIdPeriodLessThan = 789; // int | 
final int wardIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardIdPeriodLessThanOrEqual = 789; // int | 
final int wardIdPeriodEquals = 789; // int | 
final int wardIdPeriodNotEquals = 789; // int | 
final bool wardIdPeriodSpecified = true; // bool | 
final BuiltList<int> wardIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> wardIdPeriodNotIn = ; // BuiltList<int> | 
final int delegatorIdPeriodGreaterThan = 789; // int | 
final int delegatorIdPeriodLessThan = 789; // int | 
final int delegatorIdPeriodGreaterThanOrEqual = 789; // int | 
final int delegatorIdPeriodLessThanOrEqual = 789; // int | 
final int delegatorIdPeriodEquals = 789; // int | 
final int delegatorIdPeriodNotEquals = 789; // int | 
final bool delegatorIdPeriodSpecified = true; // bool | 
final BuiltList<int> delegatorIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> delegatorIdPeriodNotIn = ; // BuiltList<int> | 
final int delegateeIdPeriodGreaterThan = 789; // int | 
final int delegateeIdPeriodLessThan = 789; // int | 
final int delegateeIdPeriodGreaterThanOrEqual = 789; // int | 
final int delegateeIdPeriodLessThanOrEqual = 789; // int | 
final int delegateeIdPeriodEquals = 789; // int | 
final int delegateeIdPeriodNotEquals = 789; // int | 
final bool delegateeIdPeriodSpecified = true; // bool | 
final BuiltList<int> delegateeIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> delegateeIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final BuiltList<String> sort = ; // BuiltList<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllProxyDelegations(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, scopePeriodEquals, scopePeriodNotEquals, scopePeriodSpecified, scopePeriodIn, scopePeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, delegatedDatePeriodGreaterThan, delegatedDatePeriodLessThan, delegatedDatePeriodGreaterThanOrEqual, delegatedDatePeriodLessThanOrEqual, delegatedDatePeriodEquals, delegatedDatePeriodNotEquals, delegatedDatePeriodSpecified, delegatedDatePeriodIn, delegatedDatePeriodNotIn, expiryDatePeriodGreaterThan, expiryDatePeriodLessThan, expiryDatePeriodGreaterThanOrEqual, expiryDatePeriodLessThanOrEqual, expiryDatePeriodEquals, expiryDatePeriodNotEquals, expiryDatePeriodSpecified, expiryDatePeriodIn, expiryDatePeriodNotIn, activePeriodEquals, activePeriodNotEquals, activePeriodSpecified, activePeriodIn, activePeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, delegatorIdPeriodGreaterThan, delegatorIdPeriodLessThan, delegatorIdPeriodGreaterThanOrEqual, delegatorIdPeriodLessThanOrEqual, delegatorIdPeriodEquals, delegatorIdPeriodNotEquals, delegatorIdPeriodSpecified, delegatorIdPeriodIn, delegatorIdPeriodNotIn, delegateeIdPeriodGreaterThan, delegateeIdPeriodLessThan, delegateeIdPeriodGreaterThanOrEqual, delegateeIdPeriodLessThanOrEqual, delegateeIdPeriodEquals, delegateeIdPeriodNotEquals, delegateeIdPeriodSpecified, delegateeIdPeriodIn, delegateeIdPeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ProxyDelegationResourceApi->getAllProxyDelegations: $e\n');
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
 **scopePeriodEquals** | **String**|  | [optional] 
 **scopePeriodNotEquals** | **String**|  | [optional] 
 **scopePeriodSpecified** | **bool**|  | [optional] 
 **scopePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **scopePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodEquals** | **String**|  | [optional] 
 **categoryPeriodNotEquals** | **String**|  | [optional] 
 **categoryPeriodSpecified** | **bool**|  | [optional] 
 **categoryPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **delegatedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **delegatedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **delegatedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **delegatedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **delegatedDatePeriodEquals** | **DateTime**|  | [optional] 
 **delegatedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **delegatedDatePeriodSpecified** | **bool**|  | [optional] 
 **delegatedDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **delegatedDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expiryDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **expiryDatePeriodLessThan** | **DateTime**|  | [optional] 
 **expiryDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **expiryDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **expiryDatePeriodEquals** | **DateTime**|  | [optional] 
 **expiryDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **expiryDatePeriodSpecified** | **bool**|  | [optional] 
 **expiryDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expiryDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **activePeriodEquals** | **bool**|  | [optional] 
 **activePeriodNotEquals** | **bool**|  | [optional] 
 **activePeriodSpecified** | **bool**|  | [optional] 
 **activePeriodIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **activePeriodNotIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **wardIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardIdPeriodLessThan** | **int**|  | [optional] 
 **wardIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodEquals** | **int**|  | [optional] 
 **wardIdPeriodNotEquals** | **int**|  | [optional] 
 **wardIdPeriodSpecified** | **bool**|  | [optional] 
 **wardIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **delegatorIdPeriodGreaterThan** | **int**|  | [optional] 
 **delegatorIdPeriodLessThan** | **int**|  | [optional] 
 **delegatorIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **delegatorIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **delegatorIdPeriodEquals** | **int**|  | [optional] 
 **delegatorIdPeriodNotEquals** | **int**|  | [optional] 
 **delegatorIdPeriodSpecified** | **bool**|  | [optional] 
 **delegatorIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **delegatorIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **delegateeIdPeriodGreaterThan** | **int**|  | [optional] 
 **delegateeIdPeriodLessThan** | **int**|  | [optional] 
 **delegateeIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **delegateeIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **delegateeIdPeriodEquals** | **int**|  | [optional] 
 **delegateeIdPeriodNotEquals** | **int**|  | [optional] 
 **delegateeIdPeriodSpecified** | **bool**|  | [optional] 
 **delegateeIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **delegateeIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**BuiltList&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**BuiltList&lt;ProxyDelegationDTO&gt;**](ProxyDelegationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getProxyDelegation**
> ProxyDelegationDTO getProxyDelegation(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getProxyDelegationResourceApi();
final int id = 789; // int | 

try {
    final response = api.getProxyDelegation(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ProxyDelegationResourceApi->getProxyDelegation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**ProxyDelegationDTO**](ProxyDelegationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateProxyDelegation**
> ProxyDelegationDTO partialUpdateProxyDelegation(id, proxyDelegationDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getProxyDelegationResourceApi();
final int id = 789; // int | 
final ProxyDelegationDTO proxyDelegationDTO = ; // ProxyDelegationDTO | 

try {
    final response = api.partialUpdateProxyDelegation(id, proxyDelegationDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ProxyDelegationResourceApi->partialUpdateProxyDelegation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **proxyDelegationDTO** | [**ProxyDelegationDTO**](ProxyDelegationDTO.md)|  | 

### Return type

[**ProxyDelegationDTO**](ProxyDelegationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateProxyDelegation**
> ProxyDelegationDTO updateProxyDelegation(id, proxyDelegationDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getProxyDelegationResourceApi();
final int id = 789; // int | 
final ProxyDelegationDTO proxyDelegationDTO = ; // ProxyDelegationDTO | 

try {
    final response = api.updateProxyDelegation(id, proxyDelegationDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ProxyDelegationResourceApi->updateProxyDelegation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **proxyDelegationDTO** | [**ProxyDelegationDTO**](ProxyDelegationDTO.md)|  | 

### Return type

[**ProxyDelegationDTO**](ProxyDelegationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

