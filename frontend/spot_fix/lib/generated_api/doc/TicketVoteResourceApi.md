# openapi.api.TicketVoteResourceApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countTicketVotes**](TicketVoteResourceApi.md#countticketvotes) | **GET** /api/ticket-votes/count | 
[**createTicketVote**](TicketVoteResourceApi.md#createticketvote) | **POST** /api/ticket-votes | 
[**deleteTicketVote**](TicketVoteResourceApi.md#deleteticketvote) | **DELETE** /api/ticket-votes/{id} | 
[**getAllTicketVotes**](TicketVoteResourceApi.md#getallticketvotes) | **GET** /api/ticket-votes | 
[**getTicketVote**](TicketVoteResourceApi.md#getticketvote) | **GET** /api/ticket-votes/{id} | 
[**partialUpdateTicketVote**](TicketVoteResourceApi.md#partialupdateticketvote) | **PATCH** /api/ticket-votes/{id} | 
[**updateTicketVote**](TicketVoteResourceApi.md#updateticketvote) | **PUT** /api/ticket-votes/{id} | 


# **countTicketVotes**
> int countTicketVotes(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, voteTypePeriodEquals, voteTypePeriodNotEquals, voteTypePeriodSpecified, voteTypePeriodIn, voteTypePeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, userIdPeriodGreaterThan, userIdPeriodLessThan, userIdPeriodGreaterThanOrEqual, userIdPeriodLessThanOrEqual, userIdPeriodEquals, userIdPeriodNotEquals, userIdPeriodSpecified, userIdPeriodIn, userIdPeriodNotIn, distinct)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getTicketVoteResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String voteTypePeriodEquals = voteTypePeriodEquals_example; // String | 
final String voteTypePeriodNotEquals = voteTypePeriodNotEquals_example; // String | 
final bool voteTypePeriodSpecified = true; // bool | 
final BuiltList<String> voteTypePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> voteTypePeriodNotIn = ; // BuiltList<String> | 
final DateTime createdDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool createdDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> createdDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> createdDatePeriodNotIn = ; // BuiltList<DateTime> | 
final int ticketIdPeriodGreaterThan = 789; // int | 
final int ticketIdPeriodLessThan = 789; // int | 
final int ticketIdPeriodGreaterThanOrEqual = 789; // int | 
final int ticketIdPeriodLessThanOrEqual = 789; // int | 
final int ticketIdPeriodEquals = 789; // int | 
final int ticketIdPeriodNotEquals = 789; // int | 
final bool ticketIdPeriodSpecified = true; // bool | 
final BuiltList<int> ticketIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> ticketIdPeriodNotIn = ; // BuiltList<int> | 
final int userIdPeriodGreaterThan = 789; // int | 
final int userIdPeriodLessThan = 789; // int | 
final int userIdPeriodGreaterThanOrEqual = 789; // int | 
final int userIdPeriodLessThanOrEqual = 789; // int | 
final int userIdPeriodEquals = 789; // int | 
final int userIdPeriodNotEquals = 789; // int | 
final bool userIdPeriodSpecified = true; // bool | 
final BuiltList<int> userIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> userIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 

try {
    final response = api.countTicketVotes(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, voteTypePeriodEquals, voteTypePeriodNotEquals, voteTypePeriodSpecified, voteTypePeriodIn, voteTypePeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, userIdPeriodGreaterThan, userIdPeriodLessThan, userIdPeriodGreaterThanOrEqual, userIdPeriodLessThanOrEqual, userIdPeriodEquals, userIdPeriodNotEquals, userIdPeriodSpecified, userIdPeriodIn, userIdPeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketVoteResourceApi->countTicketVotes: $e\n');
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
 **voteTypePeriodEquals** | **String**|  | [optional] 
 **voteTypePeriodNotEquals** | **String**|  | [optional] 
 **voteTypePeriodSpecified** | **bool**|  | [optional] 
 **voteTypePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **voteTypePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **createdDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThan** | **DateTime**|  | [optional] 
 **createdDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodSpecified** | **bool**|  | [optional] 
 **createdDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **createdDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **ticketIdPeriodGreaterThan** | **int**|  | [optional] 
 **ticketIdPeriodLessThan** | **int**|  | [optional] 
 **ticketIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodEquals** | **int**|  | [optional] 
 **ticketIdPeriodNotEquals** | **int**|  | [optional] 
 **ticketIdPeriodSpecified** | **bool**|  | [optional] 
 **ticketIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **ticketIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **userIdPeriodGreaterThan** | **int**|  | [optional] 
 **userIdPeriodLessThan** | **int**|  | [optional] 
 **userIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **userIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **userIdPeriodEquals** | **int**|  | [optional] 
 **userIdPeriodNotEquals** | **int**|  | [optional] 
 **userIdPeriodSpecified** | **bool**|  | [optional] 
 **userIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **userIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 

### Return type

**int**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createTicketVote**
> TicketVoteDTO createTicketVote(ticketVoteDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getTicketVoteResourceApi();
final TicketVoteDTO ticketVoteDTO = ; // TicketVoteDTO | 

try {
    final response = api.createTicketVote(ticketVoteDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketVoteResourceApi->createTicketVote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ticketVoteDTO** | [**TicketVoteDTO**](TicketVoteDTO.md)|  | 

### Return type

[**TicketVoteDTO**](TicketVoteDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteTicketVote**
> deleteTicketVote(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getTicketVoteResourceApi();
final int id = 789; // int | 

try {
    api.deleteTicketVote(id);
} on DioException catch (e) {
    print('Exception when calling TicketVoteResourceApi->deleteTicketVote: $e\n');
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

# **getAllTicketVotes**
> BuiltList<TicketVoteDTO> getAllTicketVotes(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, voteTypePeriodEquals, voteTypePeriodNotEquals, voteTypePeriodSpecified, voteTypePeriodIn, voteTypePeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, userIdPeriodGreaterThan, userIdPeriodLessThan, userIdPeriodGreaterThanOrEqual, userIdPeriodLessThanOrEqual, userIdPeriodEquals, userIdPeriodNotEquals, userIdPeriodSpecified, userIdPeriodIn, userIdPeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getTicketVoteResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String voteTypePeriodEquals = voteTypePeriodEquals_example; // String | 
final String voteTypePeriodNotEquals = voteTypePeriodNotEquals_example; // String | 
final bool voteTypePeriodSpecified = true; // bool | 
final BuiltList<String> voteTypePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> voteTypePeriodNotIn = ; // BuiltList<String> | 
final DateTime createdDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool createdDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> createdDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> createdDatePeriodNotIn = ; // BuiltList<DateTime> | 
final int ticketIdPeriodGreaterThan = 789; // int | 
final int ticketIdPeriodLessThan = 789; // int | 
final int ticketIdPeriodGreaterThanOrEqual = 789; // int | 
final int ticketIdPeriodLessThanOrEqual = 789; // int | 
final int ticketIdPeriodEquals = 789; // int | 
final int ticketIdPeriodNotEquals = 789; // int | 
final bool ticketIdPeriodSpecified = true; // bool | 
final BuiltList<int> ticketIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> ticketIdPeriodNotIn = ; // BuiltList<int> | 
final int userIdPeriodGreaterThan = 789; // int | 
final int userIdPeriodLessThan = 789; // int | 
final int userIdPeriodGreaterThanOrEqual = 789; // int | 
final int userIdPeriodLessThanOrEqual = 789; // int | 
final int userIdPeriodEquals = 789; // int | 
final int userIdPeriodNotEquals = 789; // int | 
final bool userIdPeriodSpecified = true; // bool | 
final BuiltList<int> userIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> userIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final BuiltList<String> sort = ; // BuiltList<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllTicketVotes(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, voteTypePeriodEquals, voteTypePeriodNotEquals, voteTypePeriodSpecified, voteTypePeriodIn, voteTypePeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, userIdPeriodGreaterThan, userIdPeriodLessThan, userIdPeriodGreaterThanOrEqual, userIdPeriodLessThanOrEqual, userIdPeriodEquals, userIdPeriodNotEquals, userIdPeriodSpecified, userIdPeriodIn, userIdPeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketVoteResourceApi->getAllTicketVotes: $e\n');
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
 **voteTypePeriodEquals** | **String**|  | [optional] 
 **voteTypePeriodNotEquals** | **String**|  | [optional] 
 **voteTypePeriodSpecified** | **bool**|  | [optional] 
 **voteTypePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **voteTypePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **createdDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThan** | **DateTime**|  | [optional] 
 **createdDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodSpecified** | **bool**|  | [optional] 
 **createdDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **createdDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **ticketIdPeriodGreaterThan** | **int**|  | [optional] 
 **ticketIdPeriodLessThan** | **int**|  | [optional] 
 **ticketIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodEquals** | **int**|  | [optional] 
 **ticketIdPeriodNotEquals** | **int**|  | [optional] 
 **ticketIdPeriodSpecified** | **bool**|  | [optional] 
 **ticketIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **ticketIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **userIdPeriodGreaterThan** | **int**|  | [optional] 
 **userIdPeriodLessThan** | **int**|  | [optional] 
 **userIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **userIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **userIdPeriodEquals** | **int**|  | [optional] 
 **userIdPeriodNotEquals** | **int**|  | [optional] 
 **userIdPeriodSpecified** | **bool**|  | [optional] 
 **userIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **userIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**BuiltList&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**BuiltList&lt;TicketVoteDTO&gt;**](TicketVoteDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTicketVote**
> TicketVoteDTO getTicketVote(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getTicketVoteResourceApi();
final int id = 789; // int | 

try {
    final response = api.getTicketVote(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketVoteResourceApi->getTicketVote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**TicketVoteDTO**](TicketVoteDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateTicketVote**
> TicketVoteDTO partialUpdateTicketVote(id, ticketVoteDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getTicketVoteResourceApi();
final int id = 789; // int | 
final TicketVoteDTO ticketVoteDTO = ; // TicketVoteDTO | 

try {
    final response = api.partialUpdateTicketVote(id, ticketVoteDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketVoteResourceApi->partialUpdateTicketVote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **ticketVoteDTO** | [**TicketVoteDTO**](TicketVoteDTO.md)|  | 

### Return type

[**TicketVoteDTO**](TicketVoteDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateTicketVote**
> TicketVoteDTO updateTicketVote(id, ticketVoteDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getTicketVoteResourceApi();
final int id = 789; // int | 
final TicketVoteDTO ticketVoteDTO = ; // TicketVoteDTO | 

try {
    final response = api.updateTicketVote(id, ticketVoteDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketVoteResourceApi->updateTicketVote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **ticketVoteDTO** | [**TicketVoteDTO**](TicketVoteDTO.md)|  | 

### Return type

[**TicketVoteDTO**](TicketVoteDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

