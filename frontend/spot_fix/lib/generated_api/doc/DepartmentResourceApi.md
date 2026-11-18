# openapi.api.DepartmentResourceApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countDepartments**](DepartmentResourceApi.md#countdepartments) | **GET** /api/departments/count | 
[**createDepartment**](DepartmentResourceApi.md#createdepartment) | **POST** /api/departments | 
[**deleteDepartment**](DepartmentResourceApi.md#deletedepartment) | **DELETE** /api/departments/{id} | 
[**getAllDepartments**](DepartmentResourceApi.md#getalldepartments) | **GET** /api/departments | 
[**getDepartment**](DepartmentResourceApi.md#getdepartment) | **GET** /api/departments/{id} | 
[**partialUpdateDepartment**](DepartmentResourceApi.md#partialupdatedepartment) | **PATCH** /api/departments/{id} | 
[**updateDepartment**](DepartmentResourceApi.md#updatedepartment) | **PUT** /api/departments/{id} | 


# **countDepartments**
> int countDepartments(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, namePeriodContains, namePeriodDoesNotContain, namePeriodEquals, namePeriodNotEquals, namePeriodSpecified, namePeriodIn, namePeriodNotIn, contactEmailPeriodContains, contactEmailPeriodDoesNotContain, contactEmailPeriodEquals, contactEmailPeriodNotEquals, contactEmailPeriodSpecified, contactEmailPeriodIn, contactEmailPeriodNotIn, contactPhonePeriodContains, contactPhonePeriodDoesNotContain, contactPhonePeriodEquals, contactPhonePeriodNotEquals, contactPhonePeriodSpecified, contactPhonePeriodIn, contactPhonePeriodNotIn, activePeriodEquals, activePeriodNotEquals, activePeriodSpecified, activePeriodIn, activePeriodNotIn, distinct)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getDepartmentResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String namePeriodContains = namePeriodContains_example; // String | 
final String namePeriodDoesNotContain = namePeriodDoesNotContain_example; // String | 
final String namePeriodEquals = namePeriodEquals_example; // String | 
final String namePeriodNotEquals = namePeriodNotEquals_example; // String | 
final bool namePeriodSpecified = true; // bool | 
final BuiltList<String> namePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> namePeriodNotIn = ; // BuiltList<String> | 
final String contactEmailPeriodContains = contactEmailPeriodContains_example; // String | 
final String contactEmailPeriodDoesNotContain = contactEmailPeriodDoesNotContain_example; // String | 
final String contactEmailPeriodEquals = contactEmailPeriodEquals_example; // String | 
final String contactEmailPeriodNotEquals = contactEmailPeriodNotEquals_example; // String | 
final bool contactEmailPeriodSpecified = true; // bool | 
final BuiltList<String> contactEmailPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> contactEmailPeriodNotIn = ; // BuiltList<String> | 
final String contactPhonePeriodContains = contactPhonePeriodContains_example; // String | 
final String contactPhonePeriodDoesNotContain = contactPhonePeriodDoesNotContain_example; // String | 
final String contactPhonePeriodEquals = contactPhonePeriodEquals_example; // String | 
final String contactPhonePeriodNotEquals = contactPhonePeriodNotEquals_example; // String | 
final bool contactPhonePeriodSpecified = true; // bool | 
final BuiltList<String> contactPhonePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> contactPhonePeriodNotIn = ; // BuiltList<String> | 
final bool activePeriodEquals = true; // bool | 
final bool activePeriodNotEquals = true; // bool | 
final bool activePeriodSpecified = true; // bool | 
final BuiltList<bool> activePeriodIn = ; // BuiltList<bool> | 
final BuiltList<bool> activePeriodNotIn = ; // BuiltList<bool> | 
final bool distinct = true; // bool | 

try {
    final response = api.countDepartments(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, namePeriodContains, namePeriodDoesNotContain, namePeriodEquals, namePeriodNotEquals, namePeriodSpecified, namePeriodIn, namePeriodNotIn, contactEmailPeriodContains, contactEmailPeriodDoesNotContain, contactEmailPeriodEquals, contactEmailPeriodNotEquals, contactEmailPeriodSpecified, contactEmailPeriodIn, contactEmailPeriodNotIn, contactPhonePeriodContains, contactPhonePeriodDoesNotContain, contactPhonePeriodEquals, contactPhonePeriodNotEquals, contactPhonePeriodSpecified, contactPhonePeriodIn, contactPhonePeriodNotIn, activePeriodEquals, activePeriodNotEquals, activePeriodSpecified, activePeriodIn, activePeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DepartmentResourceApi->countDepartments: $e\n');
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
 **namePeriodContains** | **String**|  | [optional] 
 **namePeriodDoesNotContain** | **String**|  | [optional] 
 **namePeriodEquals** | **String**|  | [optional] 
 **namePeriodNotEquals** | **String**|  | [optional] 
 **namePeriodSpecified** | **bool**|  | [optional] 
 **namePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **namePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contactEmailPeriodContains** | **String**|  | [optional] 
 **contactEmailPeriodDoesNotContain** | **String**|  | [optional] 
 **contactEmailPeriodEquals** | **String**|  | [optional] 
 **contactEmailPeriodNotEquals** | **String**|  | [optional] 
 **contactEmailPeriodSpecified** | **bool**|  | [optional] 
 **contactEmailPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contactEmailPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contactPhonePeriodContains** | **String**|  | [optional] 
 **contactPhonePeriodDoesNotContain** | **String**|  | [optional] 
 **contactPhonePeriodEquals** | **String**|  | [optional] 
 **contactPhonePeriodNotEquals** | **String**|  | [optional] 
 **contactPhonePeriodSpecified** | **bool**|  | [optional] 
 **contactPhonePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contactPhonePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **activePeriodEquals** | **bool**|  | [optional] 
 **activePeriodNotEquals** | **bool**|  | [optional] 
 **activePeriodSpecified** | **bool**|  | [optional] 
 **activePeriodIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **activePeriodNotIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 

### Return type

**int**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createDepartment**
> DepartmentDTO createDepartment(departmentDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getDepartmentResourceApi();
final DepartmentDTO departmentDTO = ; // DepartmentDTO | 

try {
    final response = api.createDepartment(departmentDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DepartmentResourceApi->createDepartment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **departmentDTO** | [**DepartmentDTO**](DepartmentDTO.md)|  | 

### Return type

[**DepartmentDTO**](DepartmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteDepartment**
> deleteDepartment(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getDepartmentResourceApi();
final int id = 789; // int | 

try {
    api.deleteDepartment(id);
} on DioException catch (e) {
    print('Exception when calling DepartmentResourceApi->deleteDepartment: $e\n');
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

# **getAllDepartments**
> BuiltList<DepartmentDTO> getAllDepartments(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, namePeriodContains, namePeriodDoesNotContain, namePeriodEquals, namePeriodNotEquals, namePeriodSpecified, namePeriodIn, namePeriodNotIn, contactEmailPeriodContains, contactEmailPeriodDoesNotContain, contactEmailPeriodEquals, contactEmailPeriodNotEquals, contactEmailPeriodSpecified, contactEmailPeriodIn, contactEmailPeriodNotIn, contactPhonePeriodContains, contactPhonePeriodDoesNotContain, contactPhonePeriodEquals, contactPhonePeriodNotEquals, contactPhonePeriodSpecified, contactPhonePeriodIn, contactPhonePeriodNotIn, activePeriodEquals, activePeriodNotEquals, activePeriodSpecified, activePeriodIn, activePeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getDepartmentResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String namePeriodContains = namePeriodContains_example; // String | 
final String namePeriodDoesNotContain = namePeriodDoesNotContain_example; // String | 
final String namePeriodEquals = namePeriodEquals_example; // String | 
final String namePeriodNotEquals = namePeriodNotEquals_example; // String | 
final bool namePeriodSpecified = true; // bool | 
final BuiltList<String> namePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> namePeriodNotIn = ; // BuiltList<String> | 
final String contactEmailPeriodContains = contactEmailPeriodContains_example; // String | 
final String contactEmailPeriodDoesNotContain = contactEmailPeriodDoesNotContain_example; // String | 
final String contactEmailPeriodEquals = contactEmailPeriodEquals_example; // String | 
final String contactEmailPeriodNotEquals = contactEmailPeriodNotEquals_example; // String | 
final bool contactEmailPeriodSpecified = true; // bool | 
final BuiltList<String> contactEmailPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> contactEmailPeriodNotIn = ; // BuiltList<String> | 
final String contactPhonePeriodContains = contactPhonePeriodContains_example; // String | 
final String contactPhonePeriodDoesNotContain = contactPhonePeriodDoesNotContain_example; // String | 
final String contactPhonePeriodEquals = contactPhonePeriodEquals_example; // String | 
final String contactPhonePeriodNotEquals = contactPhonePeriodNotEquals_example; // String | 
final bool contactPhonePeriodSpecified = true; // bool | 
final BuiltList<String> contactPhonePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> contactPhonePeriodNotIn = ; // BuiltList<String> | 
final bool activePeriodEquals = true; // bool | 
final bool activePeriodNotEquals = true; // bool | 
final bool activePeriodSpecified = true; // bool | 
final BuiltList<bool> activePeriodIn = ; // BuiltList<bool> | 
final BuiltList<bool> activePeriodNotIn = ; // BuiltList<bool> | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final BuiltList<String> sort = ; // BuiltList<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllDepartments(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, namePeriodContains, namePeriodDoesNotContain, namePeriodEquals, namePeriodNotEquals, namePeriodSpecified, namePeriodIn, namePeriodNotIn, contactEmailPeriodContains, contactEmailPeriodDoesNotContain, contactEmailPeriodEquals, contactEmailPeriodNotEquals, contactEmailPeriodSpecified, contactEmailPeriodIn, contactEmailPeriodNotIn, contactPhonePeriodContains, contactPhonePeriodDoesNotContain, contactPhonePeriodEquals, contactPhonePeriodNotEquals, contactPhonePeriodSpecified, contactPhonePeriodIn, contactPhonePeriodNotIn, activePeriodEquals, activePeriodNotEquals, activePeriodSpecified, activePeriodIn, activePeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DepartmentResourceApi->getAllDepartments: $e\n');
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
 **namePeriodContains** | **String**|  | [optional] 
 **namePeriodDoesNotContain** | **String**|  | [optional] 
 **namePeriodEquals** | **String**|  | [optional] 
 **namePeriodNotEquals** | **String**|  | [optional] 
 **namePeriodSpecified** | **bool**|  | [optional] 
 **namePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **namePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contactEmailPeriodContains** | **String**|  | [optional] 
 **contactEmailPeriodDoesNotContain** | **String**|  | [optional] 
 **contactEmailPeriodEquals** | **String**|  | [optional] 
 **contactEmailPeriodNotEquals** | **String**|  | [optional] 
 **contactEmailPeriodSpecified** | **bool**|  | [optional] 
 **contactEmailPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contactEmailPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contactPhonePeriodContains** | **String**|  | [optional] 
 **contactPhonePeriodDoesNotContain** | **String**|  | [optional] 
 **contactPhonePeriodEquals** | **String**|  | [optional] 
 **contactPhonePeriodNotEquals** | **String**|  | [optional] 
 **contactPhonePeriodSpecified** | **bool**|  | [optional] 
 **contactPhonePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **contactPhonePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **activePeriodEquals** | **bool**|  | [optional] 
 **activePeriodNotEquals** | **bool**|  | [optional] 
 **activePeriodSpecified** | **bool**|  | [optional] 
 **activePeriodIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **activePeriodNotIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**BuiltList&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**BuiltList&lt;DepartmentDTO&gt;**](DepartmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getDepartment**
> DepartmentDTO getDepartment(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getDepartmentResourceApi();
final int id = 789; // int | 

try {
    final response = api.getDepartment(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DepartmentResourceApi->getDepartment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**DepartmentDTO**](DepartmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateDepartment**
> DepartmentDTO partialUpdateDepartment(id, departmentDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getDepartmentResourceApi();
final int id = 789; // int | 
final DepartmentDTO departmentDTO = ; // DepartmentDTO | 

try {
    final response = api.partialUpdateDepartment(id, departmentDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DepartmentResourceApi->partialUpdateDepartment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **departmentDTO** | [**DepartmentDTO**](DepartmentDTO.md)|  | 

### Return type

[**DepartmentDTO**](DepartmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateDepartment**
> DepartmentDTO updateDepartment(id, departmentDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getDepartmentResourceApi();
final int id = 789; // int | 
final DepartmentDTO departmentDTO = ; // DepartmentDTO | 

try {
    final response = api.updateDepartment(id, departmentDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling DepartmentResourceApi->updateDepartment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **departmentDTO** | [**DepartmentDTO**](DepartmentDTO.md)|  | 

### Return type

[**DepartmentDTO**](DepartmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

