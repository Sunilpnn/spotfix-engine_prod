# spotfix_api.api.LocationResourceApi

## Load the API package
```dart
import 'package:spotfix_api/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countLocations**](LocationResourceApi.md#countlocations) | **GET** /api/locations/count | 
[**createLocation**](LocationResourceApi.md#createlocation) | **POST** /api/locations | 
[**deleteLocation**](LocationResourceApi.md#deletelocation) | **DELETE** /api/locations/{id} | 
[**getAllLocations**](LocationResourceApi.md#getalllocations) | **GET** /api/locations | 
[**getLocation**](LocationResourceApi.md#getlocation) | **GET** /api/locations/{id} | 
[**partialUpdateLocation**](LocationResourceApi.md#partialupdatelocation) | **PATCH** /api/locations/{id} | 
[**updateLocation**](LocationResourceApi.md#updatelocation) | **PUT** /api/locations/{id} | 


# **countLocations**
> int countLocations(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, addressTextPeriodContains, addressTextPeriodDoesNotContain, addressTextPeriodEquals, addressTextPeriodNotEquals, addressTextPeriodSpecified, addressTextPeriodIn, addressTextPeriodNotIn, landmarkPeriodContains, landmarkPeriodDoesNotContain, landmarkPeriodEquals, landmarkPeriodNotEquals, landmarkPeriodSpecified, landmarkPeriodIn, landmarkPeriodNotIn, latitudePeriodGreaterThan, latitudePeriodLessThan, latitudePeriodGreaterThanOrEqual, latitudePeriodLessThanOrEqual, latitudePeriodEquals, latitudePeriodNotEquals, latitudePeriodSpecified, latitudePeriodIn, latitudePeriodNotIn, longitudePeriodGreaterThan, longitudePeriodLessThan, longitudePeriodGreaterThanOrEqual, longitudePeriodLessThanOrEqual, longitudePeriodEquals, longitudePeriodNotEquals, longitudePeriodSpecified, longitudePeriodIn, longitudePeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, distinct)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getLocationResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final List<int> idPeriodIn = ; // List<int> | 
final List<int> idPeriodNotIn = ; // List<int> | 
final String addressTextPeriodContains = addressTextPeriodContains_example; // String | 
final String addressTextPeriodDoesNotContain = addressTextPeriodDoesNotContain_example; // String | 
final String addressTextPeriodEquals = addressTextPeriodEquals_example; // String | 
final String addressTextPeriodNotEquals = addressTextPeriodNotEquals_example; // String | 
final bool addressTextPeriodSpecified = true; // bool | 
final List<String> addressTextPeriodIn = ; // List<String> | 
final List<String> addressTextPeriodNotIn = ; // List<String> | 
final String landmarkPeriodContains = landmarkPeriodContains_example; // String | 
final String landmarkPeriodDoesNotContain = landmarkPeriodDoesNotContain_example; // String | 
final String landmarkPeriodEquals = landmarkPeriodEquals_example; // String | 
final String landmarkPeriodNotEquals = landmarkPeriodNotEquals_example; // String | 
final bool landmarkPeriodSpecified = true; // bool | 
final List<String> landmarkPeriodIn = ; // List<String> | 
final List<String> landmarkPeriodNotIn = ; // List<String> | 
final double latitudePeriodGreaterThan = 1.2; // double | 
final double latitudePeriodLessThan = 1.2; // double | 
final double latitudePeriodGreaterThanOrEqual = 1.2; // double | 
final double latitudePeriodLessThanOrEqual = 1.2; // double | 
final double latitudePeriodEquals = 1.2; // double | 
final double latitudePeriodNotEquals = 1.2; // double | 
final bool latitudePeriodSpecified = true; // bool | 
final List<double> latitudePeriodIn = ; // List<double> | 
final List<double> latitudePeriodNotIn = ; // List<double> | 
final double longitudePeriodGreaterThan = 1.2; // double | 
final double longitudePeriodLessThan = 1.2; // double | 
final double longitudePeriodGreaterThanOrEqual = 1.2; // double | 
final double longitudePeriodLessThanOrEqual = 1.2; // double | 
final double longitudePeriodEquals = 1.2; // double | 
final double longitudePeriodNotEquals = 1.2; // double | 
final bool longitudePeriodSpecified = true; // bool | 
final List<double> longitudePeriodIn = ; // List<double> | 
final List<double> longitudePeriodNotIn = ; // List<double> | 
final int wardIdPeriodGreaterThan = 789; // int | 
final int wardIdPeriodLessThan = 789; // int | 
final int wardIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardIdPeriodLessThanOrEqual = 789; // int | 
final int wardIdPeriodEquals = 789; // int | 
final int wardIdPeriodNotEquals = 789; // int | 
final bool wardIdPeriodSpecified = true; // bool | 
final List<int> wardIdPeriodIn = ; // List<int> | 
final List<int> wardIdPeriodNotIn = ; // List<int> | 
final bool distinct = true; // bool | 

try {
    final response = api.countLocations(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, addressTextPeriodContains, addressTextPeriodDoesNotContain, addressTextPeriodEquals, addressTextPeriodNotEquals, addressTextPeriodSpecified, addressTextPeriodIn, addressTextPeriodNotIn, landmarkPeriodContains, landmarkPeriodDoesNotContain, landmarkPeriodEquals, landmarkPeriodNotEquals, landmarkPeriodSpecified, landmarkPeriodIn, landmarkPeriodNotIn, latitudePeriodGreaterThan, latitudePeriodLessThan, latitudePeriodGreaterThanOrEqual, latitudePeriodLessThanOrEqual, latitudePeriodEquals, latitudePeriodNotEquals, latitudePeriodSpecified, latitudePeriodIn, latitudePeriodNotIn, longitudePeriodGreaterThan, longitudePeriodLessThan, longitudePeriodGreaterThanOrEqual, longitudePeriodLessThanOrEqual, longitudePeriodEquals, longitudePeriodNotEquals, longitudePeriodSpecified, longitudePeriodIn, longitudePeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling LocationResourceApi->countLocations: $e\n');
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
 **idPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **idPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **addressTextPeriodContains** | **String**|  | [optional] 
 **addressTextPeriodDoesNotContain** | **String**|  | [optional] 
 **addressTextPeriodEquals** | **String**|  | [optional] 
 **addressTextPeriodNotEquals** | **String**|  | [optional] 
 **addressTextPeriodSpecified** | **bool**|  | [optional] 
 **addressTextPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **addressTextPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **landmarkPeriodContains** | **String**|  | [optional] 
 **landmarkPeriodDoesNotContain** | **String**|  | [optional] 
 **landmarkPeriodEquals** | **String**|  | [optional] 
 **landmarkPeriodNotEquals** | **String**|  | [optional] 
 **landmarkPeriodSpecified** | **bool**|  | [optional] 
 **landmarkPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **landmarkPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **latitudePeriodGreaterThan** | **double**|  | [optional] 
 **latitudePeriodLessThan** | **double**|  | [optional] 
 **latitudePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **latitudePeriodLessThanOrEqual** | **double**|  | [optional] 
 **latitudePeriodEquals** | **double**|  | [optional] 
 **latitudePeriodNotEquals** | **double**|  | [optional] 
 **latitudePeriodSpecified** | **bool**|  | [optional] 
 **latitudePeriodIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **latitudePeriodNotIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **longitudePeriodGreaterThan** | **double**|  | [optional] 
 **longitudePeriodLessThan** | **double**|  | [optional] 
 **longitudePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **longitudePeriodLessThanOrEqual** | **double**|  | [optional] 
 **longitudePeriodEquals** | **double**|  | [optional] 
 **longitudePeriodNotEquals** | **double**|  | [optional] 
 **longitudePeriodSpecified** | **bool**|  | [optional] 
 **longitudePeriodIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **longitudePeriodNotIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **wardIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardIdPeriodLessThan** | **int**|  | [optional] 
 **wardIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodEquals** | **int**|  | [optional] 
 **wardIdPeriodNotEquals** | **int**|  | [optional] 
 **wardIdPeriodSpecified** | **bool**|  | [optional] 
 **wardIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 

### Return type

**int**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createLocation**
> LocationDTO createLocation(locationDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getLocationResourceApi();
final LocationDTO locationDTO = ; // LocationDTO | 

try {
    final response = api.createLocation(locationDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling LocationResourceApi->createLocation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **locationDTO** | [**LocationDTO**](LocationDTO.md)|  | 

### Return type

[**LocationDTO**](LocationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteLocation**
> deleteLocation(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getLocationResourceApi();
final int id = 789; // int | 

try {
    api.deleteLocation(id);
} on DioException catch (e) {
    print('Exception when calling LocationResourceApi->deleteLocation: $e\n');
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

# **getAllLocations**
> List<LocationDTO> getAllLocations(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, addressTextPeriodContains, addressTextPeriodDoesNotContain, addressTextPeriodEquals, addressTextPeriodNotEquals, addressTextPeriodSpecified, addressTextPeriodIn, addressTextPeriodNotIn, landmarkPeriodContains, landmarkPeriodDoesNotContain, landmarkPeriodEquals, landmarkPeriodNotEquals, landmarkPeriodSpecified, landmarkPeriodIn, landmarkPeriodNotIn, latitudePeriodGreaterThan, latitudePeriodLessThan, latitudePeriodGreaterThanOrEqual, latitudePeriodLessThanOrEqual, latitudePeriodEquals, latitudePeriodNotEquals, latitudePeriodSpecified, latitudePeriodIn, latitudePeriodNotIn, longitudePeriodGreaterThan, longitudePeriodLessThan, longitudePeriodGreaterThanOrEqual, longitudePeriodLessThanOrEqual, longitudePeriodEquals, longitudePeriodNotEquals, longitudePeriodSpecified, longitudePeriodIn, longitudePeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getLocationResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final List<int> idPeriodIn = ; // List<int> | 
final List<int> idPeriodNotIn = ; // List<int> | 
final String addressTextPeriodContains = addressTextPeriodContains_example; // String | 
final String addressTextPeriodDoesNotContain = addressTextPeriodDoesNotContain_example; // String | 
final String addressTextPeriodEquals = addressTextPeriodEquals_example; // String | 
final String addressTextPeriodNotEquals = addressTextPeriodNotEquals_example; // String | 
final bool addressTextPeriodSpecified = true; // bool | 
final List<String> addressTextPeriodIn = ; // List<String> | 
final List<String> addressTextPeriodNotIn = ; // List<String> | 
final String landmarkPeriodContains = landmarkPeriodContains_example; // String | 
final String landmarkPeriodDoesNotContain = landmarkPeriodDoesNotContain_example; // String | 
final String landmarkPeriodEquals = landmarkPeriodEquals_example; // String | 
final String landmarkPeriodNotEquals = landmarkPeriodNotEquals_example; // String | 
final bool landmarkPeriodSpecified = true; // bool | 
final List<String> landmarkPeriodIn = ; // List<String> | 
final List<String> landmarkPeriodNotIn = ; // List<String> | 
final double latitudePeriodGreaterThan = 1.2; // double | 
final double latitudePeriodLessThan = 1.2; // double | 
final double latitudePeriodGreaterThanOrEqual = 1.2; // double | 
final double latitudePeriodLessThanOrEqual = 1.2; // double | 
final double latitudePeriodEquals = 1.2; // double | 
final double latitudePeriodNotEquals = 1.2; // double | 
final bool latitudePeriodSpecified = true; // bool | 
final List<double> latitudePeriodIn = ; // List<double> | 
final List<double> latitudePeriodNotIn = ; // List<double> | 
final double longitudePeriodGreaterThan = 1.2; // double | 
final double longitudePeriodLessThan = 1.2; // double | 
final double longitudePeriodGreaterThanOrEqual = 1.2; // double | 
final double longitudePeriodLessThanOrEqual = 1.2; // double | 
final double longitudePeriodEquals = 1.2; // double | 
final double longitudePeriodNotEquals = 1.2; // double | 
final bool longitudePeriodSpecified = true; // bool | 
final List<double> longitudePeriodIn = ; // List<double> | 
final List<double> longitudePeriodNotIn = ; // List<double> | 
final int wardIdPeriodGreaterThan = 789; // int | 
final int wardIdPeriodLessThan = 789; // int | 
final int wardIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardIdPeriodLessThanOrEqual = 789; // int | 
final int wardIdPeriodEquals = 789; // int | 
final int wardIdPeriodNotEquals = 789; // int | 
final bool wardIdPeriodSpecified = true; // bool | 
final List<int> wardIdPeriodIn = ; // List<int> | 
final List<int> wardIdPeriodNotIn = ; // List<int> | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllLocations(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, addressTextPeriodContains, addressTextPeriodDoesNotContain, addressTextPeriodEquals, addressTextPeriodNotEquals, addressTextPeriodSpecified, addressTextPeriodIn, addressTextPeriodNotIn, landmarkPeriodContains, landmarkPeriodDoesNotContain, landmarkPeriodEquals, landmarkPeriodNotEquals, landmarkPeriodSpecified, landmarkPeriodIn, landmarkPeriodNotIn, latitudePeriodGreaterThan, latitudePeriodLessThan, latitudePeriodGreaterThanOrEqual, latitudePeriodLessThanOrEqual, latitudePeriodEquals, latitudePeriodNotEquals, latitudePeriodSpecified, latitudePeriodIn, latitudePeriodNotIn, longitudePeriodGreaterThan, longitudePeriodLessThan, longitudePeriodGreaterThanOrEqual, longitudePeriodLessThanOrEqual, longitudePeriodEquals, longitudePeriodNotEquals, longitudePeriodSpecified, longitudePeriodIn, longitudePeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling LocationResourceApi->getAllLocations: $e\n');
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
 **idPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **idPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **addressTextPeriodContains** | **String**|  | [optional] 
 **addressTextPeriodDoesNotContain** | **String**|  | [optional] 
 **addressTextPeriodEquals** | **String**|  | [optional] 
 **addressTextPeriodNotEquals** | **String**|  | [optional] 
 **addressTextPeriodSpecified** | **bool**|  | [optional] 
 **addressTextPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **addressTextPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **landmarkPeriodContains** | **String**|  | [optional] 
 **landmarkPeriodDoesNotContain** | **String**|  | [optional] 
 **landmarkPeriodEquals** | **String**|  | [optional] 
 **landmarkPeriodNotEquals** | **String**|  | [optional] 
 **landmarkPeriodSpecified** | **bool**|  | [optional] 
 **landmarkPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **landmarkPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **latitudePeriodGreaterThan** | **double**|  | [optional] 
 **latitudePeriodLessThan** | **double**|  | [optional] 
 **latitudePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **latitudePeriodLessThanOrEqual** | **double**|  | [optional] 
 **latitudePeriodEquals** | **double**|  | [optional] 
 **latitudePeriodNotEquals** | **double**|  | [optional] 
 **latitudePeriodSpecified** | **bool**|  | [optional] 
 **latitudePeriodIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **latitudePeriodNotIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **longitudePeriodGreaterThan** | **double**|  | [optional] 
 **longitudePeriodLessThan** | **double**|  | [optional] 
 **longitudePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **longitudePeriodLessThanOrEqual** | **double**|  | [optional] 
 **longitudePeriodEquals** | **double**|  | [optional] 
 **longitudePeriodNotEquals** | **double**|  | [optional] 
 **longitudePeriodSpecified** | **bool**|  | [optional] 
 **longitudePeriodIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **longitudePeriodNotIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **wardIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardIdPeriodLessThan** | **int**|  | [optional] 
 **wardIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodEquals** | **int**|  | [optional] 
 **wardIdPeriodNotEquals** | **int**|  | [optional] 
 **wardIdPeriodSpecified** | **bool**|  | [optional] 
 **wardIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**List&lt;LocationDTO&gt;**](LocationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getLocation**
> LocationDTO getLocation(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getLocationResourceApi();
final int id = 789; // int | 

try {
    final response = api.getLocation(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling LocationResourceApi->getLocation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**LocationDTO**](LocationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateLocation**
> LocationDTO partialUpdateLocation(id, locationDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getLocationResourceApi();
final int id = 789; // int | 
final LocationDTO locationDTO = ; // LocationDTO | 

try {
    final response = api.partialUpdateLocation(id, locationDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling LocationResourceApi->partialUpdateLocation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **locationDTO** | [**LocationDTO**](LocationDTO.md)|  | 

### Return type

[**LocationDTO**](LocationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateLocation**
> LocationDTO updateLocation(id, locationDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getLocationResourceApi();
final int id = 789; // int | 
final LocationDTO locationDTO = ; // LocationDTO | 

try {
    final response = api.updateLocation(id, locationDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling LocationResourceApi->updateLocation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **locationDTO** | [**LocationDTO**](LocationDTO.md)|  | 

### Return type

[**LocationDTO**](LocationDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

