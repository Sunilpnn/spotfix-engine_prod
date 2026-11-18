# openapi.api.WardDashboardResourceApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getAllWardDashboard**](WardDashboardResourceApi.md#getallwarddashboard) | **GET** /api/ward-dashboard | 
[**getWardDashboardByWardId**](WardDashboardResourceApi.md#getwarddashboardbywardid) | **GET** /api/ward-dashboard/ward/{wardId} | 


# **getAllWardDashboard**
> BuiltList<WardDashboardDTO> getAllWardDashboard()



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardDashboardResourceApi();

try {
    final response = api.getAllWardDashboard();
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardDashboardResourceApi->getAllWardDashboard: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;WardDashboardDTO&gt;**](WardDashboardDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWardDashboardByWardId**
> WardDashboardDTO getWardDashboardByWardId(wardId)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardDashboardResourceApi();
final int wardId = 789; // int | 

try {
    final response = api.getWardDashboardByWardId(wardId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardDashboardResourceApi->getWardDashboardByWardId: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **wardId** | **int**|  | 

### Return type

[**WardDashboardDTO**](WardDashboardDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

