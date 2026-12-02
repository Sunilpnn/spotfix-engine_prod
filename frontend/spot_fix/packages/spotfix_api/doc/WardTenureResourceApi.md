# spotfix_api.api.WardTenureResourceApi

## Load the API package
```dart
import 'package:spotfix_api/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createWardTenure**](WardTenureResourceApi.md#createwardtenure) | **POST** /api/ward-tenures | 
[**deleteWardTenure**](WardTenureResourceApi.md#deletewardtenure) | **DELETE** /api/ward-tenures/{id} | 
[**getAllWardTenures**](WardTenureResourceApi.md#getallwardtenures) | **GET** /api/ward-tenures | 
[**getWardTenure**](WardTenureResourceApi.md#getwardtenure) | **GET** /api/ward-tenures/{id} | 
[**partialUpdateWardTenure**](WardTenureResourceApi.md#partialupdatewardtenure) | **PATCH** /api/ward-tenures/{id} | 
[**updateWardTenure**](WardTenureResourceApi.md#updatewardtenure) | **PUT** /api/ward-tenures/{id} | 


# **createWardTenure**
> WardTenureDTO createWardTenure(wardTenureDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardTenureResourceApi();
final WardTenureDTO wardTenureDTO = ; // WardTenureDTO | 

try {
    final response = api.createWardTenure(wardTenureDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardTenureResourceApi->createWardTenure: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **wardTenureDTO** | [**WardTenureDTO**](WardTenureDTO.md)|  | 

### Return type

[**WardTenureDTO**](WardTenureDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteWardTenure**
> deleteWardTenure(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardTenureResourceApi();
final int id = 789; // int | 

try {
    api.deleteWardTenure(id);
} on DioException catch (e) {
    print('Exception when calling WardTenureResourceApi->deleteWardTenure: $e\n');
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

# **getAllWardTenures**
> List<WardTenureDTO> getAllWardTenures(page, size, sort, eagerload)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardTenureResourceApi();
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.
final bool eagerload = true; // bool | 

try {
    final response = api.getAllWardTenures(page, size, sort, eagerload);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardTenureResourceApi->getAllWardTenures: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 
 **eagerload** | **bool**|  | [optional] [default to true]

### Return type

[**List&lt;WardTenureDTO&gt;**](WardTenureDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWardTenure**
> WardTenureDTO getWardTenure(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardTenureResourceApi();
final int id = 789; // int | 

try {
    final response = api.getWardTenure(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardTenureResourceApi->getWardTenure: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**WardTenureDTO**](WardTenureDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateWardTenure**
> WardTenureDTO partialUpdateWardTenure(id, wardTenureDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardTenureResourceApi();
final int id = 789; // int | 
final WardTenureDTO wardTenureDTO = ; // WardTenureDTO | 

try {
    final response = api.partialUpdateWardTenure(id, wardTenureDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardTenureResourceApi->partialUpdateWardTenure: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **wardTenureDTO** | [**WardTenureDTO**](WardTenureDTO.md)|  | 

### Return type

[**WardTenureDTO**](WardTenureDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWardTenure**
> WardTenureDTO updateWardTenure(id, wardTenureDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardTenureResourceApi();
final int id = 789; // int | 
final WardTenureDTO wardTenureDTO = ; // WardTenureDTO | 

try {
    final response = api.updateWardTenure(id, wardTenureDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardTenureResourceApi->updateWardTenure: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **wardTenureDTO** | [**WardTenureDTO**](WardTenureDTO.md)|  | 

### Return type

[**WardTenureDTO**](WardTenureDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

