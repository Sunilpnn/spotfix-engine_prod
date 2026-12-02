# spotfix_api.api.PointTransactionResourceApi

## Load the API package
```dart
import 'package:spotfix_api/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createPointTransaction**](PointTransactionResourceApi.md#createpointtransaction) | **POST** /api/point-transactions | 
[**deletePointTransaction**](PointTransactionResourceApi.md#deletepointtransaction) | **DELETE** /api/point-transactions/{id} | 
[**getAllPointTransactions**](PointTransactionResourceApi.md#getallpointtransactions) | **GET** /api/point-transactions | 
[**getPointTransaction**](PointTransactionResourceApi.md#getpointtransaction) | **GET** /api/point-transactions/{id} | 
[**partialUpdatePointTransaction**](PointTransactionResourceApi.md#partialupdatepointtransaction) | **PATCH** /api/point-transactions/{id} | 
[**updatePointTransaction**](PointTransactionResourceApi.md#updatepointtransaction) | **PUT** /api/point-transactions/{id} | 


# **createPointTransaction**
> PointTransactionDTO createPointTransaction(pointTransactionDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getPointTransactionResourceApi();
final PointTransactionDTO pointTransactionDTO = ; // PointTransactionDTO | 

try {
    final response = api.createPointTransaction(pointTransactionDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PointTransactionResourceApi->createPointTransaction: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **pointTransactionDTO** | [**PointTransactionDTO**](PointTransactionDTO.md)|  | 

### Return type

[**PointTransactionDTO**](PointTransactionDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deletePointTransaction**
> deletePointTransaction(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getPointTransactionResourceApi();
final int id = 789; // int | 

try {
    api.deletePointTransaction(id);
} on DioException catch (e) {
    print('Exception when calling PointTransactionResourceApi->deletePointTransaction: $e\n');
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

# **getAllPointTransactions**
> List<PointTransactionDTO> getAllPointTransactions(page, size, sort, eagerload)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getPointTransactionResourceApi();
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.
final bool eagerload = true; // bool | 

try {
    final response = api.getAllPointTransactions(page, size, sort, eagerload);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PointTransactionResourceApi->getAllPointTransactions: $e\n');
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

[**List&lt;PointTransactionDTO&gt;**](PointTransactionDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPointTransaction**
> PointTransactionDTO getPointTransaction(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getPointTransactionResourceApi();
final int id = 789; // int | 

try {
    final response = api.getPointTransaction(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PointTransactionResourceApi->getPointTransaction: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**PointTransactionDTO**](PointTransactionDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdatePointTransaction**
> PointTransactionDTO partialUpdatePointTransaction(id, pointTransactionDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getPointTransactionResourceApi();
final int id = 789; // int | 
final PointTransactionDTO pointTransactionDTO = ; // PointTransactionDTO | 

try {
    final response = api.partialUpdatePointTransaction(id, pointTransactionDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PointTransactionResourceApi->partialUpdatePointTransaction: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **pointTransactionDTO** | [**PointTransactionDTO**](PointTransactionDTO.md)|  | 

### Return type

[**PointTransactionDTO**](PointTransactionDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updatePointTransaction**
> PointTransactionDTO updatePointTransaction(id, pointTransactionDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getPointTransactionResourceApi();
final int id = 789; // int | 
final PointTransactionDTO pointTransactionDTO = ; // PointTransactionDTO | 

try {
    final response = api.updatePointTransaction(id, pointTransactionDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling PointTransactionResourceApi->updatePointTransaction: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **pointTransactionDTO** | [**PointTransactionDTO**](PointTransactionDTO.md)|  | 

### Return type

[**PointTransactionDTO**](PointTransactionDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

