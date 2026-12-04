# spotfix_api.api.WardBudgetAllocationResourceApi

## Load the API package
```dart
import 'package:spotfix_api/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createWardBudgetAllocation**](WardBudgetAllocationResourceApi.md#createwardbudgetallocation) | **POST** /api/ward-budget-allocations | 
[**deleteWardBudgetAllocation**](WardBudgetAllocationResourceApi.md#deletewardbudgetallocation) | **DELETE** /api/ward-budget-allocations/{id} | 
[**getAllWardBudgetAllocations**](WardBudgetAllocationResourceApi.md#getallwardbudgetallocations) | **GET** /api/ward-budget-allocations | 
[**getWardBudgetAllocation**](WardBudgetAllocationResourceApi.md#getwardbudgetallocation) | **GET** /api/ward-budget-allocations/{id} | 
[**partialUpdateWardBudgetAllocation**](WardBudgetAllocationResourceApi.md#partialupdatewardbudgetallocation) | **PATCH** /api/ward-budget-allocations/{id} | 
[**updateWardBudgetAllocation**](WardBudgetAllocationResourceApi.md#updatewardbudgetallocation) | **PUT** /api/ward-budget-allocations/{id} | 


# **createWardBudgetAllocation**
> WardBudgetAllocationDTO createWardBudgetAllocation(wardBudgetAllocationDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardBudgetAllocationResourceApi();
final WardBudgetAllocationDTO wardBudgetAllocationDTO = ; // WardBudgetAllocationDTO | 

try {
    final response = api.createWardBudgetAllocation(wardBudgetAllocationDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardBudgetAllocationResourceApi->createWardBudgetAllocation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **wardBudgetAllocationDTO** | [**WardBudgetAllocationDTO**](WardBudgetAllocationDTO.md)|  | 

### Return type

[**WardBudgetAllocationDTO**](WardBudgetAllocationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteWardBudgetAllocation**
> deleteWardBudgetAllocation(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardBudgetAllocationResourceApi();
final int id = 789; // int | 

try {
    api.deleteWardBudgetAllocation(id);
} on DioException catch (e) {
    print('Exception when calling WardBudgetAllocationResourceApi->deleteWardBudgetAllocation: $e\n');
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

# **getAllWardBudgetAllocations**
> List<WardBudgetAllocationDTO> getAllWardBudgetAllocations(page, size, sort)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardBudgetAllocationResourceApi();
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllWardBudgetAllocations(page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardBudgetAllocationResourceApi->getAllWardBudgetAllocations: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**List&lt;WardBudgetAllocationDTO&gt;**](WardBudgetAllocationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWardBudgetAllocation**
> WardBudgetAllocationDTO getWardBudgetAllocation(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardBudgetAllocationResourceApi();
final int id = 789; // int | 

try {
    final response = api.getWardBudgetAllocation(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardBudgetAllocationResourceApi->getWardBudgetAllocation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**WardBudgetAllocationDTO**](WardBudgetAllocationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateWardBudgetAllocation**
> WardBudgetAllocationDTO partialUpdateWardBudgetAllocation(id, wardBudgetAllocationDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardBudgetAllocationResourceApi();
final int id = 789; // int | 
final WardBudgetAllocationDTO wardBudgetAllocationDTO = ; // WardBudgetAllocationDTO | 

try {
    final response = api.partialUpdateWardBudgetAllocation(id, wardBudgetAllocationDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardBudgetAllocationResourceApi->partialUpdateWardBudgetAllocation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **wardBudgetAllocationDTO** | [**WardBudgetAllocationDTO**](WardBudgetAllocationDTO.md)|  | 

### Return type

[**WardBudgetAllocationDTO**](WardBudgetAllocationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWardBudgetAllocation**
> WardBudgetAllocationDTO updateWardBudgetAllocation(id, wardBudgetAllocationDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardBudgetAllocationResourceApi();
final int id = 789; // int | 
final WardBudgetAllocationDTO wardBudgetAllocationDTO = ; // WardBudgetAllocationDTO | 

try {
    final response = api.updateWardBudgetAllocation(id, wardBudgetAllocationDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardBudgetAllocationResourceApi->updateWardBudgetAllocation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **wardBudgetAllocationDTO** | [**WardBudgetAllocationDTO**](WardBudgetAllocationDTO.md)|  | 

### Return type

[**WardBudgetAllocationDTO**](WardBudgetAllocationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

