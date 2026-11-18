# openapi.api.WardMemberRatingResourceApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countWardMemberRatings**](WardMemberRatingResourceApi.md#countwardmemberratings) | **GET** /api/ward-member-ratings/count | 
[**createWardMemberRating**](WardMemberRatingResourceApi.md#createwardmemberrating) | **POST** /api/ward-member-ratings | 
[**deleteWardMemberRating**](WardMemberRatingResourceApi.md#deletewardmemberrating) | **DELETE** /api/ward-member-ratings/{id} | 
[**getAllWardMemberRatings**](WardMemberRatingResourceApi.md#getallwardmemberratings) | **GET** /api/ward-member-ratings | 
[**getWardMemberRating**](WardMemberRatingResourceApi.md#getwardmemberrating) | **GET** /api/ward-member-ratings/{id} | 
[**partialUpdateWardMemberRating**](WardMemberRatingResourceApi.md#partialupdatewardmemberrating) | **PATCH** /api/ward-member-ratings/{id} | 
[**updateWardMemberRating**](WardMemberRatingResourceApi.md#updatewardmemberrating) | **PUT** /api/ward-member-ratings/{id} | 


# **countWardMemberRatings**
> int countWardMemberRatings(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, ratingScorePeriodGreaterThan, ratingScorePeriodLessThan, ratingScorePeriodGreaterThanOrEqual, ratingScorePeriodLessThanOrEqual, ratingScorePeriodEquals, ratingScorePeriodNotEquals, ratingScorePeriodSpecified, ratingScorePeriodIn, ratingScorePeriodNotIn, responsivenessScorePeriodGreaterThan, responsivenessScorePeriodLessThan, responsivenessScorePeriodGreaterThanOrEqual, responsivenessScorePeriodLessThanOrEqual, responsivenessScorePeriodEquals, responsivenessScorePeriodNotEquals, responsivenessScorePeriodSpecified, responsivenessScorePeriodIn, responsivenessScorePeriodNotIn, executionScorePeriodGreaterThan, executionScorePeriodLessThan, executionScorePeriodGreaterThanOrEqual, executionScorePeriodLessThanOrEqual, executionScorePeriodEquals, executionScorePeriodNotEquals, executionScorePeriodSpecified, executionScorePeriodIn, executionScorePeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, wardTenureIdPeriodGreaterThan, wardTenureIdPeriodLessThan, wardTenureIdPeriodGreaterThanOrEqual, wardTenureIdPeriodLessThanOrEqual, wardTenureIdPeriodEquals, wardTenureIdPeriodNotEquals, wardTenureIdPeriodSpecified, wardTenureIdPeriodIn, wardTenureIdPeriodNotIn, citizenIdPeriodGreaterThan, citizenIdPeriodLessThan, citizenIdPeriodGreaterThanOrEqual, citizenIdPeriodLessThanOrEqual, citizenIdPeriodEquals, citizenIdPeriodNotEquals, citizenIdPeriodSpecified, citizenIdPeriodIn, citizenIdPeriodNotIn, distinct)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardMemberRatingResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final int ratingScorePeriodGreaterThan = 56; // int | 
final int ratingScorePeriodLessThan = 56; // int | 
final int ratingScorePeriodGreaterThanOrEqual = 56; // int | 
final int ratingScorePeriodLessThanOrEqual = 56; // int | 
final int ratingScorePeriodEquals = 56; // int | 
final int ratingScorePeriodNotEquals = 56; // int | 
final bool ratingScorePeriodSpecified = true; // bool | 
final BuiltList<int> ratingScorePeriodIn = ; // BuiltList<int> | 
final BuiltList<int> ratingScorePeriodNotIn = ; // BuiltList<int> | 
final int responsivenessScorePeriodGreaterThan = 56; // int | 
final int responsivenessScorePeriodLessThan = 56; // int | 
final int responsivenessScorePeriodGreaterThanOrEqual = 56; // int | 
final int responsivenessScorePeriodLessThanOrEqual = 56; // int | 
final int responsivenessScorePeriodEquals = 56; // int | 
final int responsivenessScorePeriodNotEquals = 56; // int | 
final bool responsivenessScorePeriodSpecified = true; // bool | 
final BuiltList<int> responsivenessScorePeriodIn = ; // BuiltList<int> | 
final BuiltList<int> responsivenessScorePeriodNotIn = ; // BuiltList<int> | 
final int executionScorePeriodGreaterThan = 56; // int | 
final int executionScorePeriodLessThan = 56; // int | 
final int executionScorePeriodGreaterThanOrEqual = 56; // int | 
final int executionScorePeriodLessThanOrEqual = 56; // int | 
final int executionScorePeriodEquals = 56; // int | 
final int executionScorePeriodNotEquals = 56; // int | 
final bool executionScorePeriodSpecified = true; // bool | 
final BuiltList<int> executionScorePeriodIn = ; // BuiltList<int> | 
final BuiltList<int> executionScorePeriodNotIn = ; // BuiltList<int> | 
final DateTime createdDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool createdDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> createdDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> createdDatePeriodNotIn = ; // BuiltList<DateTime> | 
final int wardTenureIdPeriodGreaterThan = 789; // int | 
final int wardTenureIdPeriodLessThan = 789; // int | 
final int wardTenureIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardTenureIdPeriodLessThanOrEqual = 789; // int | 
final int wardTenureIdPeriodEquals = 789; // int | 
final int wardTenureIdPeriodNotEquals = 789; // int | 
final bool wardTenureIdPeriodSpecified = true; // bool | 
final BuiltList<int> wardTenureIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> wardTenureIdPeriodNotIn = ; // BuiltList<int> | 
final int citizenIdPeriodGreaterThan = 789; // int | 
final int citizenIdPeriodLessThan = 789; // int | 
final int citizenIdPeriodGreaterThanOrEqual = 789; // int | 
final int citizenIdPeriodLessThanOrEqual = 789; // int | 
final int citizenIdPeriodEquals = 789; // int | 
final int citizenIdPeriodNotEquals = 789; // int | 
final bool citizenIdPeriodSpecified = true; // bool | 
final BuiltList<int> citizenIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> citizenIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 

try {
    final response = api.countWardMemberRatings(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, ratingScorePeriodGreaterThan, ratingScorePeriodLessThan, ratingScorePeriodGreaterThanOrEqual, ratingScorePeriodLessThanOrEqual, ratingScorePeriodEquals, ratingScorePeriodNotEquals, ratingScorePeriodSpecified, ratingScorePeriodIn, ratingScorePeriodNotIn, responsivenessScorePeriodGreaterThan, responsivenessScorePeriodLessThan, responsivenessScorePeriodGreaterThanOrEqual, responsivenessScorePeriodLessThanOrEqual, responsivenessScorePeriodEquals, responsivenessScorePeriodNotEquals, responsivenessScorePeriodSpecified, responsivenessScorePeriodIn, responsivenessScorePeriodNotIn, executionScorePeriodGreaterThan, executionScorePeriodLessThan, executionScorePeriodGreaterThanOrEqual, executionScorePeriodLessThanOrEqual, executionScorePeriodEquals, executionScorePeriodNotEquals, executionScorePeriodSpecified, executionScorePeriodIn, executionScorePeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, wardTenureIdPeriodGreaterThan, wardTenureIdPeriodLessThan, wardTenureIdPeriodGreaterThanOrEqual, wardTenureIdPeriodLessThanOrEqual, wardTenureIdPeriodEquals, wardTenureIdPeriodNotEquals, wardTenureIdPeriodSpecified, wardTenureIdPeriodIn, wardTenureIdPeriodNotIn, citizenIdPeriodGreaterThan, citizenIdPeriodLessThan, citizenIdPeriodGreaterThanOrEqual, citizenIdPeriodLessThanOrEqual, citizenIdPeriodEquals, citizenIdPeriodNotEquals, citizenIdPeriodSpecified, citizenIdPeriodIn, citizenIdPeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardMemberRatingResourceApi->countWardMemberRatings: $e\n');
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
 **ratingScorePeriodGreaterThan** | **int**|  | [optional] 
 **ratingScorePeriodLessThan** | **int**|  | [optional] 
 **ratingScorePeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **ratingScorePeriodLessThanOrEqual** | **int**|  | [optional] 
 **ratingScorePeriodEquals** | **int**|  | [optional] 
 **ratingScorePeriodNotEquals** | **int**|  | [optional] 
 **ratingScorePeriodSpecified** | **bool**|  | [optional] 
 **ratingScorePeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **ratingScorePeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **responsivenessScorePeriodGreaterThan** | **int**|  | [optional] 
 **responsivenessScorePeriodLessThan** | **int**|  | [optional] 
 **responsivenessScorePeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **responsivenessScorePeriodLessThanOrEqual** | **int**|  | [optional] 
 **responsivenessScorePeriodEquals** | **int**|  | [optional] 
 **responsivenessScorePeriodNotEquals** | **int**|  | [optional] 
 **responsivenessScorePeriodSpecified** | **bool**|  | [optional] 
 **responsivenessScorePeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **responsivenessScorePeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **executionScorePeriodGreaterThan** | **int**|  | [optional] 
 **executionScorePeriodLessThan** | **int**|  | [optional] 
 **executionScorePeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **executionScorePeriodLessThanOrEqual** | **int**|  | [optional] 
 **executionScorePeriodEquals** | **int**|  | [optional] 
 **executionScorePeriodNotEquals** | **int**|  | [optional] 
 **executionScorePeriodSpecified** | **bool**|  | [optional] 
 **executionScorePeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **executionScorePeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **createdDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThan** | **DateTime**|  | [optional] 
 **createdDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodSpecified** | **bool**|  | [optional] 
 **createdDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **createdDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **wardTenureIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardTenureIdPeriodLessThan** | **int**|  | [optional] 
 **wardTenureIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardTenureIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardTenureIdPeriodEquals** | **int**|  | [optional] 
 **wardTenureIdPeriodNotEquals** | **int**|  | [optional] 
 **wardTenureIdPeriodSpecified** | **bool**|  | [optional] 
 **wardTenureIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardTenureIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **citizenIdPeriodGreaterThan** | **int**|  | [optional] 
 **citizenIdPeriodLessThan** | **int**|  | [optional] 
 **citizenIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **citizenIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **citizenIdPeriodEquals** | **int**|  | [optional] 
 **citizenIdPeriodNotEquals** | **int**|  | [optional] 
 **citizenIdPeriodSpecified** | **bool**|  | [optional] 
 **citizenIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **citizenIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 

### Return type

**int**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createWardMemberRating**
> WardMemberRatingDTO createWardMemberRating(wardMemberRatingDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardMemberRatingResourceApi();
final WardMemberRatingDTO wardMemberRatingDTO = ; // WardMemberRatingDTO | 

try {
    final response = api.createWardMemberRating(wardMemberRatingDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardMemberRatingResourceApi->createWardMemberRating: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **wardMemberRatingDTO** | [**WardMemberRatingDTO**](WardMemberRatingDTO.md)|  | 

### Return type

[**WardMemberRatingDTO**](WardMemberRatingDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteWardMemberRating**
> deleteWardMemberRating(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardMemberRatingResourceApi();
final int id = 789; // int | 

try {
    api.deleteWardMemberRating(id);
} on DioException catch (e) {
    print('Exception when calling WardMemberRatingResourceApi->deleteWardMemberRating: $e\n');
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

# **getAllWardMemberRatings**
> BuiltList<WardMemberRatingDTO> getAllWardMemberRatings(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, ratingScorePeriodGreaterThan, ratingScorePeriodLessThan, ratingScorePeriodGreaterThanOrEqual, ratingScorePeriodLessThanOrEqual, ratingScorePeriodEquals, ratingScorePeriodNotEquals, ratingScorePeriodSpecified, ratingScorePeriodIn, ratingScorePeriodNotIn, responsivenessScorePeriodGreaterThan, responsivenessScorePeriodLessThan, responsivenessScorePeriodGreaterThanOrEqual, responsivenessScorePeriodLessThanOrEqual, responsivenessScorePeriodEquals, responsivenessScorePeriodNotEquals, responsivenessScorePeriodSpecified, responsivenessScorePeriodIn, responsivenessScorePeriodNotIn, executionScorePeriodGreaterThan, executionScorePeriodLessThan, executionScorePeriodGreaterThanOrEqual, executionScorePeriodLessThanOrEqual, executionScorePeriodEquals, executionScorePeriodNotEquals, executionScorePeriodSpecified, executionScorePeriodIn, executionScorePeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, wardTenureIdPeriodGreaterThan, wardTenureIdPeriodLessThan, wardTenureIdPeriodGreaterThanOrEqual, wardTenureIdPeriodLessThanOrEqual, wardTenureIdPeriodEquals, wardTenureIdPeriodNotEquals, wardTenureIdPeriodSpecified, wardTenureIdPeriodIn, wardTenureIdPeriodNotIn, citizenIdPeriodGreaterThan, citizenIdPeriodLessThan, citizenIdPeriodGreaterThanOrEqual, citizenIdPeriodLessThanOrEqual, citizenIdPeriodEquals, citizenIdPeriodNotEquals, citizenIdPeriodSpecified, citizenIdPeriodIn, citizenIdPeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardMemberRatingResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final int ratingScorePeriodGreaterThan = 56; // int | 
final int ratingScorePeriodLessThan = 56; // int | 
final int ratingScorePeriodGreaterThanOrEqual = 56; // int | 
final int ratingScorePeriodLessThanOrEqual = 56; // int | 
final int ratingScorePeriodEquals = 56; // int | 
final int ratingScorePeriodNotEquals = 56; // int | 
final bool ratingScorePeriodSpecified = true; // bool | 
final BuiltList<int> ratingScorePeriodIn = ; // BuiltList<int> | 
final BuiltList<int> ratingScorePeriodNotIn = ; // BuiltList<int> | 
final int responsivenessScorePeriodGreaterThan = 56; // int | 
final int responsivenessScorePeriodLessThan = 56; // int | 
final int responsivenessScorePeriodGreaterThanOrEqual = 56; // int | 
final int responsivenessScorePeriodLessThanOrEqual = 56; // int | 
final int responsivenessScorePeriodEquals = 56; // int | 
final int responsivenessScorePeriodNotEquals = 56; // int | 
final bool responsivenessScorePeriodSpecified = true; // bool | 
final BuiltList<int> responsivenessScorePeriodIn = ; // BuiltList<int> | 
final BuiltList<int> responsivenessScorePeriodNotIn = ; // BuiltList<int> | 
final int executionScorePeriodGreaterThan = 56; // int | 
final int executionScorePeriodLessThan = 56; // int | 
final int executionScorePeriodGreaterThanOrEqual = 56; // int | 
final int executionScorePeriodLessThanOrEqual = 56; // int | 
final int executionScorePeriodEquals = 56; // int | 
final int executionScorePeriodNotEquals = 56; // int | 
final bool executionScorePeriodSpecified = true; // bool | 
final BuiltList<int> executionScorePeriodIn = ; // BuiltList<int> | 
final BuiltList<int> executionScorePeriodNotIn = ; // BuiltList<int> | 
final DateTime createdDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool createdDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> createdDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> createdDatePeriodNotIn = ; // BuiltList<DateTime> | 
final int wardTenureIdPeriodGreaterThan = 789; // int | 
final int wardTenureIdPeriodLessThan = 789; // int | 
final int wardTenureIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardTenureIdPeriodLessThanOrEqual = 789; // int | 
final int wardTenureIdPeriodEquals = 789; // int | 
final int wardTenureIdPeriodNotEquals = 789; // int | 
final bool wardTenureIdPeriodSpecified = true; // bool | 
final BuiltList<int> wardTenureIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> wardTenureIdPeriodNotIn = ; // BuiltList<int> | 
final int citizenIdPeriodGreaterThan = 789; // int | 
final int citizenIdPeriodLessThan = 789; // int | 
final int citizenIdPeriodGreaterThanOrEqual = 789; // int | 
final int citizenIdPeriodLessThanOrEqual = 789; // int | 
final int citizenIdPeriodEquals = 789; // int | 
final int citizenIdPeriodNotEquals = 789; // int | 
final bool citizenIdPeriodSpecified = true; // bool | 
final BuiltList<int> citizenIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> citizenIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final BuiltList<String> sort = ; // BuiltList<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllWardMemberRatings(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, ratingScorePeriodGreaterThan, ratingScorePeriodLessThan, ratingScorePeriodGreaterThanOrEqual, ratingScorePeriodLessThanOrEqual, ratingScorePeriodEquals, ratingScorePeriodNotEquals, ratingScorePeriodSpecified, ratingScorePeriodIn, ratingScorePeriodNotIn, responsivenessScorePeriodGreaterThan, responsivenessScorePeriodLessThan, responsivenessScorePeriodGreaterThanOrEqual, responsivenessScorePeriodLessThanOrEqual, responsivenessScorePeriodEquals, responsivenessScorePeriodNotEquals, responsivenessScorePeriodSpecified, responsivenessScorePeriodIn, responsivenessScorePeriodNotIn, executionScorePeriodGreaterThan, executionScorePeriodLessThan, executionScorePeriodGreaterThanOrEqual, executionScorePeriodLessThanOrEqual, executionScorePeriodEquals, executionScorePeriodNotEquals, executionScorePeriodSpecified, executionScorePeriodIn, executionScorePeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, wardTenureIdPeriodGreaterThan, wardTenureIdPeriodLessThan, wardTenureIdPeriodGreaterThanOrEqual, wardTenureIdPeriodLessThanOrEqual, wardTenureIdPeriodEquals, wardTenureIdPeriodNotEquals, wardTenureIdPeriodSpecified, wardTenureIdPeriodIn, wardTenureIdPeriodNotIn, citizenIdPeriodGreaterThan, citizenIdPeriodLessThan, citizenIdPeriodGreaterThanOrEqual, citizenIdPeriodLessThanOrEqual, citizenIdPeriodEquals, citizenIdPeriodNotEquals, citizenIdPeriodSpecified, citizenIdPeriodIn, citizenIdPeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardMemberRatingResourceApi->getAllWardMemberRatings: $e\n');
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
 **ratingScorePeriodGreaterThan** | **int**|  | [optional] 
 **ratingScorePeriodLessThan** | **int**|  | [optional] 
 **ratingScorePeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **ratingScorePeriodLessThanOrEqual** | **int**|  | [optional] 
 **ratingScorePeriodEquals** | **int**|  | [optional] 
 **ratingScorePeriodNotEquals** | **int**|  | [optional] 
 **ratingScorePeriodSpecified** | **bool**|  | [optional] 
 **ratingScorePeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **ratingScorePeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **responsivenessScorePeriodGreaterThan** | **int**|  | [optional] 
 **responsivenessScorePeriodLessThan** | **int**|  | [optional] 
 **responsivenessScorePeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **responsivenessScorePeriodLessThanOrEqual** | **int**|  | [optional] 
 **responsivenessScorePeriodEquals** | **int**|  | [optional] 
 **responsivenessScorePeriodNotEquals** | **int**|  | [optional] 
 **responsivenessScorePeriodSpecified** | **bool**|  | [optional] 
 **responsivenessScorePeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **responsivenessScorePeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **executionScorePeriodGreaterThan** | **int**|  | [optional] 
 **executionScorePeriodLessThan** | **int**|  | [optional] 
 **executionScorePeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **executionScorePeriodLessThanOrEqual** | **int**|  | [optional] 
 **executionScorePeriodEquals** | **int**|  | [optional] 
 **executionScorePeriodNotEquals** | **int**|  | [optional] 
 **executionScorePeriodSpecified** | **bool**|  | [optional] 
 **executionScorePeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **executionScorePeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **createdDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThan** | **DateTime**|  | [optional] 
 **createdDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodSpecified** | **bool**|  | [optional] 
 **createdDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **createdDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **wardTenureIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardTenureIdPeriodLessThan** | **int**|  | [optional] 
 **wardTenureIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardTenureIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardTenureIdPeriodEquals** | **int**|  | [optional] 
 **wardTenureIdPeriodNotEquals** | **int**|  | [optional] 
 **wardTenureIdPeriodSpecified** | **bool**|  | [optional] 
 **wardTenureIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardTenureIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **citizenIdPeriodGreaterThan** | **int**|  | [optional] 
 **citizenIdPeriodLessThan** | **int**|  | [optional] 
 **citizenIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **citizenIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **citizenIdPeriodEquals** | **int**|  | [optional] 
 **citizenIdPeriodNotEquals** | **int**|  | [optional] 
 **citizenIdPeriodSpecified** | **bool**|  | [optional] 
 **citizenIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **citizenIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**BuiltList&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**BuiltList&lt;WardMemberRatingDTO&gt;**](WardMemberRatingDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWardMemberRating**
> WardMemberRatingDTO getWardMemberRating(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardMemberRatingResourceApi();
final int id = 789; // int | 

try {
    final response = api.getWardMemberRating(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardMemberRatingResourceApi->getWardMemberRating: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**WardMemberRatingDTO**](WardMemberRatingDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateWardMemberRating**
> WardMemberRatingDTO partialUpdateWardMemberRating(id, wardMemberRatingDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardMemberRatingResourceApi();
final int id = 789; // int | 
final WardMemberRatingDTO wardMemberRatingDTO = ; // WardMemberRatingDTO | 

try {
    final response = api.partialUpdateWardMemberRating(id, wardMemberRatingDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardMemberRatingResourceApi->partialUpdateWardMemberRating: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **wardMemberRatingDTO** | [**WardMemberRatingDTO**](WardMemberRatingDTO.md)|  | 

### Return type

[**WardMemberRatingDTO**](WardMemberRatingDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWardMemberRating**
> WardMemberRatingDTO updateWardMemberRating(id, wardMemberRatingDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getWardMemberRatingResourceApi();
final int id = 789; // int | 
final WardMemberRatingDTO wardMemberRatingDTO = ; // WardMemberRatingDTO | 

try {
    final response = api.updateWardMemberRating(id, wardMemberRatingDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardMemberRatingResourceApi->updateWardMemberRating: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **wardMemberRatingDTO** | [**WardMemberRatingDTO**](WardMemberRatingDTO.md)|  | 

### Return type

[**WardMemberRatingDTO**](WardMemberRatingDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

