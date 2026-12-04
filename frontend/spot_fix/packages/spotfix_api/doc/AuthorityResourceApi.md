# spotfix_api.api.AuthorityResourceApi

## Load the API package
```dart
import 'package:spotfix_api/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createAuthority**](AuthorityResourceApi.md#createauthority) | **POST** /api/authorities | 
[**deleteAuthority**](AuthorityResourceApi.md#deleteauthority) | **DELETE** /api/authorities/{id} | 
[**getAllAuthorities**](AuthorityResourceApi.md#getallauthorities) | **GET** /api/authorities | 
[**getAuthority**](AuthorityResourceApi.md#getauthority) | **GET** /api/authorities/{id} | 


# **createAuthority**
> Authority createAuthority(authority)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getAuthorityResourceApi();
final Authority authority = ; // Authority | 

try {
    final response = api.createAuthority(authority);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthorityResourceApi->createAuthority: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **authority** | [**Authority**](Authority.md)|  | 

### Return type

[**Authority**](Authority.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteAuthority**
> deleteAuthority(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getAuthorityResourceApi();
final String id = id_example; // String | 

try {
    api.deleteAuthority(id);
} on DioException catch (e) {
    print('Exception when calling AuthorityResourceApi->deleteAuthority: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAllAuthorities**
> List<Authority> getAllAuthorities()



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getAuthorityResourceApi();

try {
    final response = api.getAllAuthorities();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthorityResourceApi->getAllAuthorities: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List&lt;Authority&gt;**](Authority.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAuthority**
> Authority getAuthority(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getAuthorityResourceApi();
final String id = id_example; // String | 

try {
    final response = api.getAuthority(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthorityResourceApi->getAuthority: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**Authority**](Authority.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

