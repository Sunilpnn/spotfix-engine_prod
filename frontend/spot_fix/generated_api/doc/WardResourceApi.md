# openapi.api.WardResourceApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countWards**](WardResourceApi.md#countwards) | **GET** /api/wards/count | 
[**createWard**](WardResourceApi.md#createward) | **POST** /api/wards | 
[**deleteWard**](WardResourceApi.md#deleteward) | **DELETE** /api/wards/{id} | 
[**getAllWards**](WardResourceApi.md#getallwards) | **GET** /api/wards | 
[**getWard**](WardResourceApi.md#getward) | **GET** /api/wards/{id} | 
[**partialUpdateWard**](WardResourceApi.md#partialupdateward) | **PATCH** /api/wards/{id} | 
[**updateWard**](WardResourceApi.md#updateward) | **PUT** /api/wards/{id} | 


# **countWards**
> int countWards(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, wardNumberPeriodGreaterThan, wardNumberPeriodLessThan, wardNumberPeriodGreaterThanOrEqual, wardNumberPeriodLessThanOrEqual, wardNumberPeriodEquals, wardNumberPeriodNotEquals, wardNumberPeriodSpecified, wardNumberPeriodIn, wardNumberPeriodNotIn, namePeriodContains, namePeriodDoesNotContain, namePeriodEquals, namePeriodNotEquals, namePeriodSpecified, namePeriodIn, namePeriodNotIn, delimitationYearPeriodGreaterThan, delimitationYearPeriodLessThan, delimitationYearPeriodGreaterThanOrEqual, delimitationYearPeriodLessThanOrEqual, delimitationYearPeriodEquals, delimitationYearPeriodNotEquals, delimitationYearPeriodSpecified, delimitationYearPeriodIn, delimitationYearPeriodNotIn, totalVotersPeriodGreaterThan, totalVotersPeriodLessThan, totalVotersPeriodGreaterThanOrEqual, totalVotersPeriodLessThanOrEqual, totalVotersPeriodEquals, totalVotersPeriodNotEquals, totalVotersPeriodSpecified, totalVotersPeriodIn, totalVotersPeriodNotIn, panchayatIdPeriodGreaterThan, panchayatIdPeriodLessThan, panchayatIdPeriodGreaterThanOrEqual, panchayatIdPeriodLessThanOrEqual, panchayatIdPeriodEquals, panchayatIdPeriodNotEquals, panchayatIdPeriodSpecified, panchayatIdPeriodIn, panchayatIdPeriodNotIn, distinct)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final int wardNumberPeriodGreaterThan = 56; // int | 
final int wardNumberPeriodLessThan = 56; // int | 
final int wardNumberPeriodGreaterThanOrEqual = 56; // int | 
final int wardNumberPeriodLessThanOrEqual = 56; // int | 
final int wardNumberPeriodEquals = 56; // int | 
final int wardNumberPeriodNotEquals = 56; // int | 
final bool wardNumberPeriodSpecified = true; // bool | 
final BuiltList<int> wardNumberPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> wardNumberPeriodNotIn = ; // BuiltList<int> | 
final String namePeriodContains = namePeriodContains_example; // String | 
final String namePeriodDoesNotContain = namePeriodDoesNotContain_example; // String | 
final String namePeriodEquals = namePeriodEquals_example; // String | 
final String namePeriodNotEquals = namePeriodNotEquals_example; // String | 
final bool namePeriodSpecified = true; // bool | 
final BuiltList<String> namePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> namePeriodNotIn = ; // BuiltList<String> | 
final int delimitationYearPeriodGreaterThan = 56; // int | 
final int delimitationYearPeriodLessThan = 56; // int | 
final int delimitationYearPeriodGreaterThanOrEqual = 56; // int | 
final int delimitationYearPeriodLessThanOrEqual = 56; // int | 
final int delimitationYearPeriodEquals = 56; // int | 
final int delimitationYearPeriodNotEquals = 56; // int | 
final bool delimitationYearPeriodSpecified = true; // bool | 
final BuiltList<int> delimitationYearPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> delimitationYearPeriodNotIn = ; // BuiltList<int> | 
final int totalVotersPeriodGreaterThan = 56; // int | 
final int totalVotersPeriodLessThan = 56; // int | 
final int totalVotersPeriodGreaterThanOrEqual = 56; // int | 
final int totalVotersPeriodLessThanOrEqual = 56; // int | 
final int totalVotersPeriodEquals = 56; // int | 
final int totalVotersPeriodNotEquals = 56; // int | 
final bool totalVotersPeriodSpecified = true; // bool | 
final BuiltList<int> totalVotersPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> totalVotersPeriodNotIn = ; // BuiltList<int> | 
final int panchayatIdPeriodGreaterThan = 789; // int | 
final int panchayatIdPeriodLessThan = 789; // int | 
final int panchayatIdPeriodGreaterThanOrEqual = 789; // int | 
final int panchayatIdPeriodLessThanOrEqual = 789; // int | 
final int panchayatIdPeriodEquals = 789; // int | 
final int panchayatIdPeriodNotEquals = 789; // int | 
final bool panchayatIdPeriodSpecified = true; // bool | 
final BuiltList<int> panchayatIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> panchayatIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 

try {
    final response = api.countWards(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, wardNumberPeriodGreaterThan, wardNumberPeriodLessThan, wardNumberPeriodGreaterThanOrEqual, wardNumberPeriodLessThanOrEqual, wardNumberPeriodEquals, wardNumberPeriodNotEquals, wardNumberPeriodSpecified, wardNumberPeriodIn, wardNumberPeriodNotIn, namePeriodContains, namePeriodDoesNotContain, namePeriodEquals, namePeriodNotEquals, namePeriodSpecified, namePeriodIn, namePeriodNotIn, delimitationYearPeriodGreaterThan, delimitationYearPeriodLessThan, delimitationYearPeriodGreaterThanOrEqual, delimitationYearPeriodLessThanOrEqual, delimitationYearPeriodEquals, delimitationYearPeriodNotEquals, delimitationYearPeriodSpecified, delimitationYearPeriodIn, delimitationYearPeriodNotIn, totalVotersPeriodGreaterThan, totalVotersPeriodLessThan, totalVotersPeriodGreaterThanOrEqual, totalVotersPeriodLessThanOrEqual, totalVotersPeriodEquals, totalVotersPeriodNotEquals, totalVotersPeriodSpecified, totalVotersPeriodIn, totalVotersPeriodNotIn, panchayatIdPeriodGreaterThan, panchayatIdPeriodLessThan, panchayatIdPeriodGreaterThanOrEqual, panchayatIdPeriodLessThanOrEqual, panchayatIdPeriodEquals, panchayatIdPeriodNotEquals, panchayatIdPeriodSpecified, panchayatIdPeriodIn, panchayatIdPeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardResourceApi->countWards: $e\n');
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
 **wardNumberPeriodGreaterThan** | **int**|  | [optional] 
 **wardNumberPeriodLessThan** | **int**|  | [optional] 
 **wardNumberPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardNumberPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardNumberPeriodEquals** | **int**|  | [optional] 
 **wardNumberPeriodNotEquals** | **int**|  | [optional] 
 **wardNumberPeriodSpecified** | **bool**|  | [optional] 
 **wardNumberPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardNumberPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **namePeriodContains** | **String**|  | [optional] 
 **namePeriodDoesNotContain** | **String**|  | [optional] 
 **namePeriodEquals** | **String**|  | [optional] 
 **namePeriodNotEquals** | **String**|  | [optional] 
 **namePeriodSpecified** | **bool**|  | [optional] 
 **namePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **namePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **delimitationYearPeriodGreaterThan** | **int**|  | [optional] 
 **delimitationYearPeriodLessThan** | **int**|  | [optional] 
 **delimitationYearPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **delimitationYearPeriodLessThanOrEqual** | **int**|  | [optional] 
 **delimitationYearPeriodEquals** | **int**|  | [optional] 
 **delimitationYearPeriodNotEquals** | **int**|  | [optional] 
 **delimitationYearPeriodSpecified** | **bool**|  | [optional] 
 **delimitationYearPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **delimitationYearPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **totalVotersPeriodGreaterThan** | **int**|  | [optional] 
 **totalVotersPeriodLessThan** | **int**|  | [optional] 
 **totalVotersPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **totalVotersPeriodLessThanOrEqual** | **int**|  | [optional] 
 **totalVotersPeriodEquals** | **int**|  | [optional] 
 **totalVotersPeriodNotEquals** | **int**|  | [optional] 
 **totalVotersPeriodSpecified** | **bool**|  | [optional] 
 **totalVotersPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **totalVotersPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **panchayatIdPeriodGreaterThan** | **int**|  | [optional] 
 **panchayatIdPeriodLessThan** | **int**|  | [optional] 
 **panchayatIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **panchayatIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **panchayatIdPeriodEquals** | **int**|  | [optional] 
 **panchayatIdPeriodNotEquals** | **int**|  | [optional] 
 **panchayatIdPeriodSpecified** | **bool**|  | [optional] 
 **panchayatIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **panchayatIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 

### Return type

**int**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createWard**
> WardDTO createWard(wardDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardResourceApi();
final WardDTO wardDTO = ; // WardDTO | 

try {
    final response = api.createWard(wardDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardResourceApi->createWard: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **wardDTO** | [**WardDTO**](WardDTO.md)|  | 

### Return type

[**WardDTO**](WardDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteWard**
> deleteWard(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardResourceApi();
final int id = 789; // int | 

try {
    api.deleteWard(id);
} on DioException catch (e) {
    print('Exception when calling WardResourceApi->deleteWard: $e\n');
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

# **getAllWards**
> BuiltList<WardDTO> getAllWards(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, wardNumberPeriodGreaterThan, wardNumberPeriodLessThan, wardNumberPeriodGreaterThanOrEqual, wardNumberPeriodLessThanOrEqual, wardNumberPeriodEquals, wardNumberPeriodNotEquals, wardNumberPeriodSpecified, wardNumberPeriodIn, wardNumberPeriodNotIn, namePeriodContains, namePeriodDoesNotContain, namePeriodEquals, namePeriodNotEquals, namePeriodSpecified, namePeriodIn, namePeriodNotIn, delimitationYearPeriodGreaterThan, delimitationYearPeriodLessThan, delimitationYearPeriodGreaterThanOrEqual, delimitationYearPeriodLessThanOrEqual, delimitationYearPeriodEquals, delimitationYearPeriodNotEquals, delimitationYearPeriodSpecified, delimitationYearPeriodIn, delimitationYearPeriodNotIn, totalVotersPeriodGreaterThan, totalVotersPeriodLessThan, totalVotersPeriodGreaterThanOrEqual, totalVotersPeriodLessThanOrEqual, totalVotersPeriodEquals, totalVotersPeriodNotEquals, totalVotersPeriodSpecified, totalVotersPeriodIn, totalVotersPeriodNotIn, panchayatIdPeriodGreaterThan, panchayatIdPeriodLessThan, panchayatIdPeriodGreaterThanOrEqual, panchayatIdPeriodLessThanOrEqual, panchayatIdPeriodEquals, panchayatIdPeriodNotEquals, panchayatIdPeriodSpecified, panchayatIdPeriodIn, panchayatIdPeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final int wardNumberPeriodGreaterThan = 56; // int | 
final int wardNumberPeriodLessThan = 56; // int | 
final int wardNumberPeriodGreaterThanOrEqual = 56; // int | 
final int wardNumberPeriodLessThanOrEqual = 56; // int | 
final int wardNumberPeriodEquals = 56; // int | 
final int wardNumberPeriodNotEquals = 56; // int | 
final bool wardNumberPeriodSpecified = true; // bool | 
final BuiltList<int> wardNumberPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> wardNumberPeriodNotIn = ; // BuiltList<int> | 
final String namePeriodContains = namePeriodContains_example; // String | 
final String namePeriodDoesNotContain = namePeriodDoesNotContain_example; // String | 
final String namePeriodEquals = namePeriodEquals_example; // String | 
final String namePeriodNotEquals = namePeriodNotEquals_example; // String | 
final bool namePeriodSpecified = true; // bool | 
final BuiltList<String> namePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> namePeriodNotIn = ; // BuiltList<String> | 
final int delimitationYearPeriodGreaterThan = 56; // int | 
final int delimitationYearPeriodLessThan = 56; // int | 
final int delimitationYearPeriodGreaterThanOrEqual = 56; // int | 
final int delimitationYearPeriodLessThanOrEqual = 56; // int | 
final int delimitationYearPeriodEquals = 56; // int | 
final int delimitationYearPeriodNotEquals = 56; // int | 
final bool delimitationYearPeriodSpecified = true; // bool | 
final BuiltList<int> delimitationYearPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> delimitationYearPeriodNotIn = ; // BuiltList<int> | 
final int totalVotersPeriodGreaterThan = 56; // int | 
final int totalVotersPeriodLessThan = 56; // int | 
final int totalVotersPeriodGreaterThanOrEqual = 56; // int | 
final int totalVotersPeriodLessThanOrEqual = 56; // int | 
final int totalVotersPeriodEquals = 56; // int | 
final int totalVotersPeriodNotEquals = 56; // int | 
final bool totalVotersPeriodSpecified = true; // bool | 
final BuiltList<int> totalVotersPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> totalVotersPeriodNotIn = ; // BuiltList<int> | 
final int panchayatIdPeriodGreaterThan = 789; // int | 
final int panchayatIdPeriodLessThan = 789; // int | 
final int panchayatIdPeriodGreaterThanOrEqual = 789; // int | 
final int panchayatIdPeriodLessThanOrEqual = 789; // int | 
final int panchayatIdPeriodEquals = 789; // int | 
final int panchayatIdPeriodNotEquals = 789; // int | 
final bool panchayatIdPeriodSpecified = true; // bool | 
final BuiltList<int> panchayatIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> panchayatIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final BuiltList<String> sort = ; // BuiltList<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllWards(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, wardNumberPeriodGreaterThan, wardNumberPeriodLessThan, wardNumberPeriodGreaterThanOrEqual, wardNumberPeriodLessThanOrEqual, wardNumberPeriodEquals, wardNumberPeriodNotEquals, wardNumberPeriodSpecified, wardNumberPeriodIn, wardNumberPeriodNotIn, namePeriodContains, namePeriodDoesNotContain, namePeriodEquals, namePeriodNotEquals, namePeriodSpecified, namePeriodIn, namePeriodNotIn, delimitationYearPeriodGreaterThan, delimitationYearPeriodLessThan, delimitationYearPeriodGreaterThanOrEqual, delimitationYearPeriodLessThanOrEqual, delimitationYearPeriodEquals, delimitationYearPeriodNotEquals, delimitationYearPeriodSpecified, delimitationYearPeriodIn, delimitationYearPeriodNotIn, totalVotersPeriodGreaterThan, totalVotersPeriodLessThan, totalVotersPeriodGreaterThanOrEqual, totalVotersPeriodLessThanOrEqual, totalVotersPeriodEquals, totalVotersPeriodNotEquals, totalVotersPeriodSpecified, totalVotersPeriodIn, totalVotersPeriodNotIn, panchayatIdPeriodGreaterThan, panchayatIdPeriodLessThan, panchayatIdPeriodGreaterThanOrEqual, panchayatIdPeriodLessThanOrEqual, panchayatIdPeriodEquals, panchayatIdPeriodNotEquals, panchayatIdPeriodSpecified, panchayatIdPeriodIn, panchayatIdPeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardResourceApi->getAllWards: $e\n');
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
 **wardNumberPeriodGreaterThan** | **int**|  | [optional] 
 **wardNumberPeriodLessThan** | **int**|  | [optional] 
 **wardNumberPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardNumberPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardNumberPeriodEquals** | **int**|  | [optional] 
 **wardNumberPeriodNotEquals** | **int**|  | [optional] 
 **wardNumberPeriodSpecified** | **bool**|  | [optional] 
 **wardNumberPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardNumberPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **namePeriodContains** | **String**|  | [optional] 
 **namePeriodDoesNotContain** | **String**|  | [optional] 
 **namePeriodEquals** | **String**|  | [optional] 
 **namePeriodNotEquals** | **String**|  | [optional] 
 **namePeriodSpecified** | **bool**|  | [optional] 
 **namePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **namePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **delimitationYearPeriodGreaterThan** | **int**|  | [optional] 
 **delimitationYearPeriodLessThan** | **int**|  | [optional] 
 **delimitationYearPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **delimitationYearPeriodLessThanOrEqual** | **int**|  | [optional] 
 **delimitationYearPeriodEquals** | **int**|  | [optional] 
 **delimitationYearPeriodNotEquals** | **int**|  | [optional] 
 **delimitationYearPeriodSpecified** | **bool**|  | [optional] 
 **delimitationYearPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **delimitationYearPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **totalVotersPeriodGreaterThan** | **int**|  | [optional] 
 **totalVotersPeriodLessThan** | **int**|  | [optional] 
 **totalVotersPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **totalVotersPeriodLessThanOrEqual** | **int**|  | [optional] 
 **totalVotersPeriodEquals** | **int**|  | [optional] 
 **totalVotersPeriodNotEquals** | **int**|  | [optional] 
 **totalVotersPeriodSpecified** | **bool**|  | [optional] 
 **totalVotersPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **totalVotersPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **panchayatIdPeriodGreaterThan** | **int**|  | [optional] 
 **panchayatIdPeriodLessThan** | **int**|  | [optional] 
 **panchayatIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **panchayatIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **panchayatIdPeriodEquals** | **int**|  | [optional] 
 **panchayatIdPeriodNotEquals** | **int**|  | [optional] 
 **panchayatIdPeriodSpecified** | **bool**|  | [optional] 
 **panchayatIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **panchayatIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**BuiltList&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**BuiltList&lt;WardDTO&gt;**](WardDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWard**
> WardDTO getWard(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardResourceApi();
final int id = 789; // int | 

try {
    final response = api.getWard(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardResourceApi->getWard: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**WardDTO**](WardDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateWard**
> WardDTO partialUpdateWard(id, wardDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardResourceApi();
final int id = 789; // int | 
final WardDTO wardDTO = ; // WardDTO | 

try {
    final response = api.partialUpdateWard(id, wardDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardResourceApi->partialUpdateWard: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **wardDTO** | [**WardDTO**](WardDTO.md)|  | 

### Return type

[**WardDTO**](WardDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWard**
> WardDTO updateWard(id, wardDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardResourceApi();
final int id = 789; // int | 
final WardDTO wardDTO = ; // WardDTO | 

try {
    final response = api.updateWard(id, wardDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardResourceApi->updateWard: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **wardDTO** | [**WardDTO**](WardDTO.md)|  | 

### Return type

[**WardDTO**](WardDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

