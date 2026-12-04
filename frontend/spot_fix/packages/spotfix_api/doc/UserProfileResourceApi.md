# spotfix_api.api.UserProfileResourceApi

## Load the API package
```dart
import 'package:spotfix_api/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createUserProfile**](UserProfileResourceApi.md#createuserprofile) | **POST** /api/user-profiles | 
[**deleteUserProfile**](UserProfileResourceApi.md#deleteuserprofile) | **DELETE** /api/user-profiles/{id} | 
[**getAllUserProfiles**](UserProfileResourceApi.md#getalluserprofiles) | **GET** /api/user-profiles | 
[**getUserProfile**](UserProfileResourceApi.md#getuserprofile) | **GET** /api/user-profiles/{id} | 
[**partialUpdateUserProfile**](UserProfileResourceApi.md#partialupdateuserprofile) | **PATCH** /api/user-profiles/{id} | 
[**updateUserProfile**](UserProfileResourceApi.md#updateuserprofile) | **PUT** /api/user-profiles/{id} | 


# **createUserProfile**
> UserProfileDTO createUserProfile(userProfileDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getUserProfileResourceApi();
final UserProfileDTO userProfileDTO = ; // UserProfileDTO | 

try {
    final response = api.createUserProfile(userProfileDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling UserProfileResourceApi->createUserProfile: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userProfileDTO** | [**UserProfileDTO**](UserProfileDTO.md)|  | 

### Return type

[**UserProfileDTO**](UserProfileDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteUserProfile**
> deleteUserProfile(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getUserProfileResourceApi();
final int id = 789; // int | 

try {
    api.deleteUserProfile(id);
} on DioException catch (e) {
    print('Exception when calling UserProfileResourceApi->deleteUserProfile: $e\n');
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

# **getAllUserProfiles**
> List<UserProfileDTO> getAllUserProfiles(page, size, sort, eagerload)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getUserProfileResourceApi();
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.
final bool eagerload = true; // bool | 

try {
    final response = api.getAllUserProfiles(page, size, sort, eagerload);
    print(response);
} on DioException catch (e) {
    print('Exception when calling UserProfileResourceApi->getAllUserProfiles: $e\n');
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

[**List&lt;UserProfileDTO&gt;**](UserProfileDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getUserProfile**
> UserProfileDTO getUserProfile(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getUserProfileResourceApi();
final int id = 789; // int | 

try {
    final response = api.getUserProfile(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling UserProfileResourceApi->getUserProfile: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**UserProfileDTO**](UserProfileDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateUserProfile**
> UserProfileDTO partialUpdateUserProfile(id, userProfileDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getUserProfileResourceApi();
final int id = 789; // int | 
final UserProfileDTO userProfileDTO = ; // UserProfileDTO | 

try {
    final response = api.partialUpdateUserProfile(id, userProfileDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling UserProfileResourceApi->partialUpdateUserProfile: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **userProfileDTO** | [**UserProfileDTO**](UserProfileDTO.md)|  | 

### Return type

[**UserProfileDTO**](UserProfileDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateUserProfile**
> UserProfileDTO updateUserProfile(id, userProfileDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getUserProfileResourceApi();
final int id = 789; // int | 
final UserProfileDTO userProfileDTO = ; // UserProfileDTO | 

try {
    final response = api.updateUserProfile(id, userProfileDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling UserProfileResourceApi->updateUserProfile: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **userProfileDTO** | [**UserProfileDTO**](UserProfileDTO.md)|  | 

### Return type

[**UserProfileDTO**](UserProfileDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

