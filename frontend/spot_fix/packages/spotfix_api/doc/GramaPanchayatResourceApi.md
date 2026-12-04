# spotfix_api.api.GramaPanchayatResourceApi

## Load the API package
```dart
import 'package:spotfix_api/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createGramaPanchayat**](GramaPanchayatResourceApi.md#creategramapanchayat) | **POST** /api/grama-panchayats | 
[**deleteGramaPanchayat**](GramaPanchayatResourceApi.md#deletegramapanchayat) | **DELETE** /api/grama-panchayats/{id} | 
[**getAllGramaPanchayats**](GramaPanchayatResourceApi.md#getallgramapanchayats) | **GET** /api/grama-panchayats | 
[**getGramaPanchayat**](GramaPanchayatResourceApi.md#getgramapanchayat) | **GET** /api/grama-panchayats/{id} | 
[**partialUpdateGramaPanchayat**](GramaPanchayatResourceApi.md#partialupdategramapanchayat) | **PATCH** /api/grama-panchayats/{id} | 
[**updateGramaPanchayat**](GramaPanchayatResourceApi.md#updategramapanchayat) | **PUT** /api/grama-panchayats/{id} | 


# **createGramaPanchayat**
> GramaPanchayatDTO createGramaPanchayat(gramaPanchayatDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getGramaPanchayatResourceApi();
final GramaPanchayatDTO gramaPanchayatDTO = ; // GramaPanchayatDTO | 

try {
    final response = api.createGramaPanchayat(gramaPanchayatDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling GramaPanchayatResourceApi->createGramaPanchayat: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **gramaPanchayatDTO** | [**GramaPanchayatDTO**](GramaPanchayatDTO.md)|  | 

### Return type

[**GramaPanchayatDTO**](GramaPanchayatDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteGramaPanchayat**
> deleteGramaPanchayat(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getGramaPanchayatResourceApi();
final int id = 789; // int | 

try {
    api.deleteGramaPanchayat(id);
} on DioException catch (e) {
    print('Exception when calling GramaPanchayatResourceApi->deleteGramaPanchayat: $e\n');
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

# **getAllGramaPanchayats**
> List<GramaPanchayatDTO> getAllGramaPanchayats(page, size, sort)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getGramaPanchayatResourceApi();
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllGramaPanchayats(page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling GramaPanchayatResourceApi->getAllGramaPanchayats: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**List&lt;GramaPanchayatDTO&gt;**](GramaPanchayatDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getGramaPanchayat**
> GramaPanchayatDTO getGramaPanchayat(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getGramaPanchayatResourceApi();
final int id = 789; // int | 

try {
    final response = api.getGramaPanchayat(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling GramaPanchayatResourceApi->getGramaPanchayat: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**GramaPanchayatDTO**](GramaPanchayatDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateGramaPanchayat**
> GramaPanchayatDTO partialUpdateGramaPanchayat(id, gramaPanchayatDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getGramaPanchayatResourceApi();
final int id = 789; // int | 
final GramaPanchayatDTO gramaPanchayatDTO = ; // GramaPanchayatDTO | 

try {
    final response = api.partialUpdateGramaPanchayat(id, gramaPanchayatDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling GramaPanchayatResourceApi->partialUpdateGramaPanchayat: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **gramaPanchayatDTO** | [**GramaPanchayatDTO**](GramaPanchayatDTO.md)|  | 

### Return type

[**GramaPanchayatDTO**](GramaPanchayatDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateGramaPanchayat**
> GramaPanchayatDTO updateGramaPanchayat(id, gramaPanchayatDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getGramaPanchayatResourceApi();
final int id = 789; // int | 
final GramaPanchayatDTO gramaPanchayatDTO = ; // GramaPanchayatDTO | 

try {
    final response = api.updateGramaPanchayat(id, gramaPanchayatDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling GramaPanchayatResourceApi->updateGramaPanchayat: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **gramaPanchayatDTO** | [**GramaPanchayatDTO**](GramaPanchayatDTO.md)|  | 

### Return type

[**GramaPanchayatDTO**](GramaPanchayatDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

