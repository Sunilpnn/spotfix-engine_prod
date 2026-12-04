# spotfix_api.api.WardProposalVoteResourceApi

## Load the API package
```dart
import 'package:spotfix_api/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createWardProposalVote**](WardProposalVoteResourceApi.md#createwardproposalvote) | **POST** /api/ward-proposal-votes | 
[**deleteWardProposalVote**](WardProposalVoteResourceApi.md#deletewardproposalvote) | **DELETE** /api/ward-proposal-votes/{id} | 
[**getAllWardProposalVotes**](WardProposalVoteResourceApi.md#getallwardproposalvotes) | **GET** /api/ward-proposal-votes | 
[**getWardProposalVote**](WardProposalVoteResourceApi.md#getwardproposalvote) | **GET** /api/ward-proposal-votes/{id} | 
[**partialUpdateWardProposalVote**](WardProposalVoteResourceApi.md#partialupdatewardproposalvote) | **PATCH** /api/ward-proposal-votes/{id} | 
[**updateWardProposalVote**](WardProposalVoteResourceApi.md#updatewardproposalvote) | **PUT** /api/ward-proposal-votes/{id} | 


# **createWardProposalVote**
> WardProposalVoteDTO createWardProposalVote(wardProposalVoteDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardProposalVoteResourceApi();
final WardProposalVoteDTO wardProposalVoteDTO = ; // WardProposalVoteDTO | 

try {
    final response = api.createWardProposalVote(wardProposalVoteDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardProposalVoteResourceApi->createWardProposalVote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **wardProposalVoteDTO** | [**WardProposalVoteDTO**](WardProposalVoteDTO.md)|  | 

### Return type

[**WardProposalVoteDTO**](WardProposalVoteDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteWardProposalVote**
> deleteWardProposalVote(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardProposalVoteResourceApi();
final int id = 789; // int | 

try {
    api.deleteWardProposalVote(id);
} on DioException catch (e) {
    print('Exception when calling WardProposalVoteResourceApi->deleteWardProposalVote: $e\n');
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

# **getAllWardProposalVotes**
> List<WardProposalVoteDTO> getAllWardProposalVotes(page, size, sort, eagerload)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardProposalVoteResourceApi();
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.
final bool eagerload = true; // bool | 

try {
    final response = api.getAllWardProposalVotes(page, size, sort, eagerload);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardProposalVoteResourceApi->getAllWardProposalVotes: $e\n');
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

[**List&lt;WardProposalVoteDTO&gt;**](WardProposalVoteDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWardProposalVote**
> WardProposalVoteDTO getWardProposalVote(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardProposalVoteResourceApi();
final int id = 789; // int | 

try {
    final response = api.getWardProposalVote(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardProposalVoteResourceApi->getWardProposalVote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**WardProposalVoteDTO**](WardProposalVoteDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateWardProposalVote**
> WardProposalVoteDTO partialUpdateWardProposalVote(id, wardProposalVoteDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardProposalVoteResourceApi();
final int id = 789; // int | 
final WardProposalVoteDTO wardProposalVoteDTO = ; // WardProposalVoteDTO | 

try {
    final response = api.partialUpdateWardProposalVote(id, wardProposalVoteDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardProposalVoteResourceApi->partialUpdateWardProposalVote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **wardProposalVoteDTO** | [**WardProposalVoteDTO**](WardProposalVoteDTO.md)|  | 

### Return type

[**WardProposalVoteDTO**](WardProposalVoteDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWardProposalVote**
> WardProposalVoteDTO updateWardProposalVote(id, wardProposalVoteDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWardProposalVoteResourceApi();
final int id = 789; // int | 
final WardProposalVoteDTO wardProposalVoteDTO = ; // WardProposalVoteDTO | 

try {
    final response = api.updateWardProposalVote(id, wardProposalVoteDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WardProposalVoteResourceApi->updateWardProposalVote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **wardProposalVoteDTO** | [**WardProposalVoteDTO**](WardProposalVoteDTO.md)|  | 

### Return type

[**WardProposalVoteDTO**](WardProposalVoteDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

