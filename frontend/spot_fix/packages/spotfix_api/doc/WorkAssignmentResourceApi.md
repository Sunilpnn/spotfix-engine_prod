# spotfix_api.api.WorkAssignmentResourceApi

## Load the API package
```dart
import 'package:spotfix_api/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createWorkAssignment**](WorkAssignmentResourceApi.md#createworkassignment) | **POST** /api/work-assignments | 
[**deleteWorkAssignment**](WorkAssignmentResourceApi.md#deleteworkassignment) | **DELETE** /api/work-assignments/{id} | 
[**getAllWorkAssignments**](WorkAssignmentResourceApi.md#getallworkassignments) | **GET** /api/work-assignments | 
[**getWorkAssignment**](WorkAssignmentResourceApi.md#getworkassignment) | **GET** /api/work-assignments/{id} | 
[**partialUpdateWorkAssignment**](WorkAssignmentResourceApi.md#partialupdateworkassignment) | **PATCH** /api/work-assignments/{id} | 
[**updateWorkAssignment**](WorkAssignmentResourceApi.md#updateworkassignment) | **PUT** /api/work-assignments/{id} | 


# **createWorkAssignment**
> WorkAssignmentDTO createWorkAssignment(workAssignmentDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWorkAssignmentResourceApi();
final WorkAssignmentDTO workAssignmentDTO = ; // WorkAssignmentDTO | 

try {
    final response = api.createWorkAssignment(workAssignmentDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WorkAssignmentResourceApi->createWorkAssignment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **workAssignmentDTO** | [**WorkAssignmentDTO**](WorkAssignmentDTO.md)|  | 

### Return type

[**WorkAssignmentDTO**](WorkAssignmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteWorkAssignment**
> deleteWorkAssignment(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWorkAssignmentResourceApi();
final int id = 789; // int | 

try {
    api.deleteWorkAssignment(id);
} on DioException catch (e) {
    print('Exception when calling WorkAssignmentResourceApi->deleteWorkAssignment: $e\n');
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

# **getAllWorkAssignments**
> List<WorkAssignmentDTO> getAllWorkAssignments(page, size, sort, eagerload)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWorkAssignmentResourceApi();
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.
final bool eagerload = true; // bool | 

try {
    final response = api.getAllWorkAssignments(page, size, sort, eagerload);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WorkAssignmentResourceApi->getAllWorkAssignments: $e\n');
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

[**List&lt;WorkAssignmentDTO&gt;**](WorkAssignmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWorkAssignment**
> WorkAssignmentDTO getWorkAssignment(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWorkAssignmentResourceApi();
final int id = 789; // int | 

try {
    final response = api.getWorkAssignment(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WorkAssignmentResourceApi->getWorkAssignment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**WorkAssignmentDTO**](WorkAssignmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateWorkAssignment**
> WorkAssignmentDTO partialUpdateWorkAssignment(id, workAssignmentDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWorkAssignmentResourceApi();
final int id = 789; // int | 
final WorkAssignmentDTO workAssignmentDTO = ; // WorkAssignmentDTO | 

try {
    final response = api.partialUpdateWorkAssignment(id, workAssignmentDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WorkAssignmentResourceApi->partialUpdateWorkAssignment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **workAssignmentDTO** | [**WorkAssignmentDTO**](WorkAssignmentDTO.md)|  | 

### Return type

[**WorkAssignmentDTO**](WorkAssignmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWorkAssignment**
> WorkAssignmentDTO updateWorkAssignment(id, workAssignmentDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWorkAssignmentResourceApi();
final int id = 789; // int | 
final WorkAssignmentDTO workAssignmentDTO = ; // WorkAssignmentDTO | 

try {
    final response = api.updateWorkAssignment(id, workAssignmentDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WorkAssignmentResourceApi->updateWorkAssignment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **workAssignmentDTO** | [**WorkAssignmentDTO**](WorkAssignmentDTO.md)|  | 

### Return type

[**WorkAssignmentDTO**](WorkAssignmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

