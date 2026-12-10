# openapi.api.AuthenticateControllerApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**authenticateWithGoogle**](AuthenticateControllerApi.md#authenticatewithgoogle) | **POST** /api/authenticate/google | Sign in with a Google ID token
[**authorize**](AuthenticateControllerApi.md#authorize) | **POST** /api/authenticate | 
[**isAuthenticated**](AuthenticateControllerApi.md#isauthenticated) | **GET** /api/authenticate | 
[**refreshToken**](AuthenticateControllerApi.md#refreshtoken) | **POST** /api/authenticate/refresh | Refresh access and refresh tokens


# **authenticateWithGoogle**
> JWTToken authenticateWithGoogle(googleLoginVM)

Sign in with a Google ID token

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getAuthenticateControllerApi();
final GoogleLoginVM googleLoginVM = ; // GoogleLoginVM | 

try {
    final response = api.authenticateWithGoogle(googleLoginVM);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticateControllerApi->authenticateWithGoogle: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **googleLoginVM** | [**GoogleLoginVM**](GoogleLoginVM.md)|  | 

### Return type

[**JWTToken**](JWTToken.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authorize**
> JWTToken authorize(loginVM)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getAuthenticateControllerApi();
final LoginVM loginVM = ; // LoginVM | 

try {
    final response = api.authorize(loginVM);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticateControllerApi->authorize: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **loginVM** | [**LoginVM**](LoginVM.md)|  | 

### Return type

[**JWTToken**](JWTToken.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **isAuthenticated**
> isAuthenticated()



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getAuthenticateControllerApi();

try {
    api.isAuthenticated();
} on DioException catch (e) {
    print('Exception when calling AuthenticateControllerApi->isAuthenticated: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **refreshToken**
> JWTToken refreshToken(refreshTokenVM)

Refresh access and refresh tokens

### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getAuthenticateControllerApi();
final RefreshTokenVM refreshTokenVM = ; // RefreshTokenVM | 

try {
    final response = api.refreshToken(refreshTokenVM);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthenticateControllerApi->refreshToken: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **refreshTokenVM** | [**RefreshTokenVM**](RefreshTokenVM.md)|  | 

### Return type

[**JWTToken**](JWTToken.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

