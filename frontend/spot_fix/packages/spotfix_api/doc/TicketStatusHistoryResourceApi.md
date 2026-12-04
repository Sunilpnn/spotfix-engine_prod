# spotfix_api.api.TicketStatusHistoryResourceApi

## Load the API package
```dart
import 'package:spotfix_api/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countTicketStatusHistories**](TicketStatusHistoryResourceApi.md#countticketstatushistories) | **GET** /api/ticket-status-histories/count | 
[**createTicketStatusHistory**](TicketStatusHistoryResourceApi.md#createticketstatushistory) | **POST** /api/ticket-status-histories | 
[**deleteTicketStatusHistory**](TicketStatusHistoryResourceApi.md#deleteticketstatushistory) | **DELETE** /api/ticket-status-histories/{id} | 
[**getAllTicketStatusHistories**](TicketStatusHistoryResourceApi.md#getallticketstatushistories) | **GET** /api/ticket-status-histories | 
[**getTicketStatusHistory**](TicketStatusHistoryResourceApi.md#getticketstatushistory) | **GET** /api/ticket-status-histories/{id} | 
[**partialUpdateTicketStatusHistory**](TicketStatusHistoryResourceApi.md#partialupdateticketstatushistory) | **PATCH** /api/ticket-status-histories/{id} | 
[**updateTicketStatusHistory**](TicketStatusHistoryResourceApi.md#updateticketstatushistory) | **PUT** /api/ticket-status-histories/{id} | 


# **countTicketStatusHistories**
> int countTicketStatusHistories(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, oldStatusPeriodEquals, oldStatusPeriodNotEquals, oldStatusPeriodSpecified, oldStatusPeriodIn, oldStatusPeriodNotIn, newStatusPeriodEquals, newStatusPeriodNotEquals, newStatusPeriodSpecified, newStatusPeriodIn, newStatusPeriodNotIn, changedDatePeriodGreaterThan, changedDatePeriodLessThan, changedDatePeriodGreaterThanOrEqual, changedDatePeriodLessThanOrEqual, changedDatePeriodEquals, changedDatePeriodNotEquals, changedDatePeriodSpecified, changedDatePeriodIn, changedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, changedByIdPeriodGreaterThan, changedByIdPeriodLessThan, changedByIdPeriodGreaterThanOrEqual, changedByIdPeriodLessThanOrEqual, changedByIdPeriodEquals, changedByIdPeriodNotEquals, changedByIdPeriodSpecified, changedByIdPeriodIn, changedByIdPeriodNotIn, distinct)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketStatusHistoryResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final List<int> idPeriodIn = ; // List<int> | 
final List<int> idPeriodNotIn = ; // List<int> | 
final String oldStatusPeriodEquals = oldStatusPeriodEquals_example; // String | 
final String oldStatusPeriodNotEquals = oldStatusPeriodNotEquals_example; // String | 
final bool oldStatusPeriodSpecified = true; // bool | 
final List<String> oldStatusPeriodIn = ; // List<String> | 
final List<String> oldStatusPeriodNotIn = ; // List<String> | 
final String newStatusPeriodEquals = newStatusPeriodEquals_example; // String | 
final String newStatusPeriodNotEquals = newStatusPeriodNotEquals_example; // String | 
final bool newStatusPeriodSpecified = true; // bool | 
final List<String> newStatusPeriodIn = ; // List<String> | 
final List<String> newStatusPeriodNotIn = ; // List<String> | 
final DateTime changedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime changedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime changedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime changedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime changedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime changedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool changedDatePeriodSpecified = true; // bool | 
final List<DateTime> changedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> changedDatePeriodNotIn = ; // List<DateTime> | 
final int ticketIdPeriodGreaterThan = 789; // int | 
final int ticketIdPeriodLessThan = 789; // int | 
final int ticketIdPeriodGreaterThanOrEqual = 789; // int | 
final int ticketIdPeriodLessThanOrEqual = 789; // int | 
final int ticketIdPeriodEquals = 789; // int | 
final int ticketIdPeriodNotEquals = 789; // int | 
final bool ticketIdPeriodSpecified = true; // bool | 
final List<int> ticketIdPeriodIn = ; // List<int> | 
final List<int> ticketIdPeriodNotIn = ; // List<int> | 
final int changedByIdPeriodGreaterThan = 789; // int | 
final int changedByIdPeriodLessThan = 789; // int | 
final int changedByIdPeriodGreaterThanOrEqual = 789; // int | 
final int changedByIdPeriodLessThanOrEqual = 789; // int | 
final int changedByIdPeriodEquals = 789; // int | 
final int changedByIdPeriodNotEquals = 789; // int | 
final bool changedByIdPeriodSpecified = true; // bool | 
final List<int> changedByIdPeriodIn = ; // List<int> | 
final List<int> changedByIdPeriodNotIn = ; // List<int> | 
final bool distinct = true; // bool | 

try {
    final response = api.countTicketStatusHistories(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, oldStatusPeriodEquals, oldStatusPeriodNotEquals, oldStatusPeriodSpecified, oldStatusPeriodIn, oldStatusPeriodNotIn, newStatusPeriodEquals, newStatusPeriodNotEquals, newStatusPeriodSpecified, newStatusPeriodIn, newStatusPeriodNotIn, changedDatePeriodGreaterThan, changedDatePeriodLessThan, changedDatePeriodGreaterThanOrEqual, changedDatePeriodLessThanOrEqual, changedDatePeriodEquals, changedDatePeriodNotEquals, changedDatePeriodSpecified, changedDatePeriodIn, changedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, changedByIdPeriodGreaterThan, changedByIdPeriodLessThan, changedByIdPeriodGreaterThanOrEqual, changedByIdPeriodLessThanOrEqual, changedByIdPeriodEquals, changedByIdPeriodNotEquals, changedByIdPeriodSpecified, changedByIdPeriodIn, changedByIdPeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketStatusHistoryResourceApi->countTicketStatusHistories: $e\n');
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
 **oldStatusPeriodEquals** | **String**|  | [optional] 
 **oldStatusPeriodNotEquals** | **String**|  | [optional] 
 **oldStatusPeriodSpecified** | **bool**|  | [optional] 
 **oldStatusPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **oldStatusPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **newStatusPeriodEquals** | **String**|  | [optional] 
 **newStatusPeriodNotEquals** | **String**|  | [optional] 
 **newStatusPeriodSpecified** | **bool**|  | [optional] 
 **newStatusPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **newStatusPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **changedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **changedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **changedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **changedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **changedDatePeriodEquals** | **DateTime**|  | [optional] 
 **changedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **changedDatePeriodSpecified** | **bool**|  | [optional] 
 **changedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **changedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **ticketIdPeriodGreaterThan** | **int**|  | [optional] 
 **ticketIdPeriodLessThan** | **int**|  | [optional] 
 **ticketIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodEquals** | **int**|  | [optional] 
 **ticketIdPeriodNotEquals** | **int**|  | [optional] 
 **ticketIdPeriodSpecified** | **bool**|  | [optional] 
 **ticketIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **ticketIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **changedByIdPeriodGreaterThan** | **int**|  | [optional] 
 **changedByIdPeriodLessThan** | **int**|  | [optional] 
 **changedByIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **changedByIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **changedByIdPeriodEquals** | **int**|  | [optional] 
 **changedByIdPeriodNotEquals** | **int**|  | [optional] 
 **changedByIdPeriodSpecified** | **bool**|  | [optional] 
 **changedByIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **changedByIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 

### Return type

**int**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createTicketStatusHistory**
> TicketStatusHistoryDTO createTicketStatusHistory(ticketStatusHistoryDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketStatusHistoryResourceApi();
final TicketStatusHistoryDTO ticketStatusHistoryDTO = ; // TicketStatusHistoryDTO | 

try {
    final response = api.createTicketStatusHistory(ticketStatusHistoryDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketStatusHistoryResourceApi->createTicketStatusHistory: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ticketStatusHistoryDTO** | [**TicketStatusHistoryDTO**](TicketStatusHistoryDTO.md)|  | 

### Return type

[**TicketStatusHistoryDTO**](TicketStatusHistoryDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteTicketStatusHistory**
> deleteTicketStatusHistory(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketStatusHistoryResourceApi();
final int id = 789; // int | 

try {
    api.deleteTicketStatusHistory(id);
} on DioException catch (e) {
    print('Exception when calling TicketStatusHistoryResourceApi->deleteTicketStatusHistory: $e\n');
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

# **getAllTicketStatusHistories**
> List<TicketStatusHistoryDTO> getAllTicketStatusHistories(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, oldStatusPeriodEquals, oldStatusPeriodNotEquals, oldStatusPeriodSpecified, oldStatusPeriodIn, oldStatusPeriodNotIn, newStatusPeriodEquals, newStatusPeriodNotEquals, newStatusPeriodSpecified, newStatusPeriodIn, newStatusPeriodNotIn, changedDatePeriodGreaterThan, changedDatePeriodLessThan, changedDatePeriodGreaterThanOrEqual, changedDatePeriodLessThanOrEqual, changedDatePeriodEquals, changedDatePeriodNotEquals, changedDatePeriodSpecified, changedDatePeriodIn, changedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, changedByIdPeriodGreaterThan, changedByIdPeriodLessThan, changedByIdPeriodGreaterThanOrEqual, changedByIdPeriodLessThanOrEqual, changedByIdPeriodEquals, changedByIdPeriodNotEquals, changedByIdPeriodSpecified, changedByIdPeriodIn, changedByIdPeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketStatusHistoryResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final List<int> idPeriodIn = ; // List<int> | 
final List<int> idPeriodNotIn = ; // List<int> | 
final String oldStatusPeriodEquals = oldStatusPeriodEquals_example; // String | 
final String oldStatusPeriodNotEquals = oldStatusPeriodNotEquals_example; // String | 
final bool oldStatusPeriodSpecified = true; // bool | 
final List<String> oldStatusPeriodIn = ; // List<String> | 
final List<String> oldStatusPeriodNotIn = ; // List<String> | 
final String newStatusPeriodEquals = newStatusPeriodEquals_example; // String | 
final String newStatusPeriodNotEquals = newStatusPeriodNotEquals_example; // String | 
final bool newStatusPeriodSpecified = true; // bool | 
final List<String> newStatusPeriodIn = ; // List<String> | 
final List<String> newStatusPeriodNotIn = ; // List<String> | 
final DateTime changedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime changedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime changedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime changedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime changedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime changedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool changedDatePeriodSpecified = true; // bool | 
final List<DateTime> changedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> changedDatePeriodNotIn = ; // List<DateTime> | 
final int ticketIdPeriodGreaterThan = 789; // int | 
final int ticketIdPeriodLessThan = 789; // int | 
final int ticketIdPeriodGreaterThanOrEqual = 789; // int | 
final int ticketIdPeriodLessThanOrEqual = 789; // int | 
final int ticketIdPeriodEquals = 789; // int | 
final int ticketIdPeriodNotEquals = 789; // int | 
final bool ticketIdPeriodSpecified = true; // bool | 
final List<int> ticketIdPeriodIn = ; // List<int> | 
final List<int> ticketIdPeriodNotIn = ; // List<int> | 
final int changedByIdPeriodGreaterThan = 789; // int | 
final int changedByIdPeriodLessThan = 789; // int | 
final int changedByIdPeriodGreaterThanOrEqual = 789; // int | 
final int changedByIdPeriodLessThanOrEqual = 789; // int | 
final int changedByIdPeriodEquals = 789; // int | 
final int changedByIdPeriodNotEquals = 789; // int | 
final bool changedByIdPeriodSpecified = true; // bool | 
final List<int> changedByIdPeriodIn = ; // List<int> | 
final List<int> changedByIdPeriodNotIn = ; // List<int> | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllTicketStatusHistories(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, oldStatusPeriodEquals, oldStatusPeriodNotEquals, oldStatusPeriodSpecified, oldStatusPeriodIn, oldStatusPeriodNotIn, newStatusPeriodEquals, newStatusPeriodNotEquals, newStatusPeriodSpecified, newStatusPeriodIn, newStatusPeriodNotIn, changedDatePeriodGreaterThan, changedDatePeriodLessThan, changedDatePeriodGreaterThanOrEqual, changedDatePeriodLessThanOrEqual, changedDatePeriodEquals, changedDatePeriodNotEquals, changedDatePeriodSpecified, changedDatePeriodIn, changedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, changedByIdPeriodGreaterThan, changedByIdPeriodLessThan, changedByIdPeriodGreaterThanOrEqual, changedByIdPeriodLessThanOrEqual, changedByIdPeriodEquals, changedByIdPeriodNotEquals, changedByIdPeriodSpecified, changedByIdPeriodIn, changedByIdPeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketStatusHistoryResourceApi->getAllTicketStatusHistories: $e\n');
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
 **oldStatusPeriodEquals** | **String**|  | [optional] 
 **oldStatusPeriodNotEquals** | **String**|  | [optional] 
 **oldStatusPeriodSpecified** | **bool**|  | [optional] 
 **oldStatusPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **oldStatusPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **newStatusPeriodEquals** | **String**|  | [optional] 
 **newStatusPeriodNotEquals** | **String**|  | [optional] 
 **newStatusPeriodSpecified** | **bool**|  | [optional] 
 **newStatusPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **newStatusPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **changedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **changedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **changedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **changedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **changedDatePeriodEquals** | **DateTime**|  | [optional] 
 **changedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **changedDatePeriodSpecified** | **bool**|  | [optional] 
 **changedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **changedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **ticketIdPeriodGreaterThan** | **int**|  | [optional] 
 **ticketIdPeriodLessThan** | **int**|  | [optional] 
 **ticketIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodEquals** | **int**|  | [optional] 
 **ticketIdPeriodNotEquals** | **int**|  | [optional] 
 **ticketIdPeriodSpecified** | **bool**|  | [optional] 
 **ticketIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **ticketIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **changedByIdPeriodGreaterThan** | **int**|  | [optional] 
 **changedByIdPeriodLessThan** | **int**|  | [optional] 
 **changedByIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **changedByIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **changedByIdPeriodEquals** | **int**|  | [optional] 
 **changedByIdPeriodNotEquals** | **int**|  | [optional] 
 **changedByIdPeriodSpecified** | **bool**|  | [optional] 
 **changedByIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **changedByIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**List&lt;TicketStatusHistoryDTO&gt;**](TicketStatusHistoryDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTicketStatusHistory**
> TicketStatusHistoryDTO getTicketStatusHistory(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketStatusHistoryResourceApi();
final int id = 789; // int | 

try {
    final response = api.getTicketStatusHistory(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketStatusHistoryResourceApi->getTicketStatusHistory: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**TicketStatusHistoryDTO**](TicketStatusHistoryDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateTicketStatusHistory**
> TicketStatusHistoryDTO partialUpdateTicketStatusHistory(id, ticketStatusHistoryDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketStatusHistoryResourceApi();
final int id = 789; // int | 
final TicketStatusHistoryDTO ticketStatusHistoryDTO = ; // TicketStatusHistoryDTO | 

try {
    final response = api.partialUpdateTicketStatusHistory(id, ticketStatusHistoryDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketStatusHistoryResourceApi->partialUpdateTicketStatusHistory: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **ticketStatusHistoryDTO** | [**TicketStatusHistoryDTO**](TicketStatusHistoryDTO.md)|  | 

### Return type

[**TicketStatusHistoryDTO**](TicketStatusHistoryDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateTicketStatusHistory**
> TicketStatusHistoryDTO updateTicketStatusHistory(id, ticketStatusHistoryDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketStatusHistoryResourceApi();
final int id = 789; // int | 
final TicketStatusHistoryDTO ticketStatusHistoryDTO = ; // TicketStatusHistoryDTO | 

try {
    final response = api.updateTicketStatusHistory(id, ticketStatusHistoryDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketStatusHistoryResourceApi->updateTicketStatusHistory: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **ticketStatusHistoryDTO** | [**TicketStatusHistoryDTO**](TicketStatusHistoryDTO.md)|  | 

### Return type

[**TicketStatusHistoryDTO**](TicketStatusHistoryDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

