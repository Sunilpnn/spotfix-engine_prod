# openapi.api.CommentResourceApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countComments**](CommentResourceApi.md#countcomments) | **GET** /api/comments/count | 
[**createComment**](CommentResourceApi.md#createcomment) | **POST** /api/comments | 
[**deleteComment**](CommentResourceApi.md#deletecomment) | **DELETE** /api/comments/{id} | 
[**getAllComments**](CommentResourceApi.md#getallcomments) | **GET** /api/comments | 
[**getComment**](CommentResourceApi.md#getcomment) | **GET** /api/comments/{id} | 
[**partialUpdateComment**](CommentResourceApi.md#partialupdatecomment) | **PATCH** /api/comments/{id} | 
[**updateComment**](CommentResourceApi.md#updatecomment) | **PUT** /api/comments/{id} | 


# **countComments**
> int countComments(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, wardProposalIdPeriodGreaterThan, wardProposalIdPeriodLessThan, wardProposalIdPeriodGreaterThanOrEqual, wardProposalIdPeriodLessThanOrEqual, wardProposalIdPeriodEquals, wardProposalIdPeriodNotEquals, wardProposalIdPeriodSpecified, wardProposalIdPeriodIn, wardProposalIdPeriodNotIn, userIdPeriodGreaterThan, userIdPeriodLessThan, userIdPeriodGreaterThanOrEqual, userIdPeriodLessThanOrEqual, userIdPeriodEquals, userIdPeriodNotEquals, userIdPeriodSpecified, userIdPeriodIn, userIdPeriodNotIn, distinct)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getCommentResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String titlePeriodContains = titlePeriodContains_example; // String | 
final String titlePeriodDoesNotContain = titlePeriodDoesNotContain_example; // String | 
final String titlePeriodEquals = titlePeriodEquals_example; // String | 
final String titlePeriodNotEquals = titlePeriodNotEquals_example; // String | 
final bool titlePeriodSpecified = true; // bool | 
final BuiltList<String> titlePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> titlePeriodNotIn = ; // BuiltList<String> | 
final DateTime createdDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool createdDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> createdDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> createdDatePeriodNotIn = ; // BuiltList<DateTime> | 
final DateTime updatedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool updatedDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> updatedDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> updatedDatePeriodNotIn = ; // BuiltList<DateTime> | 
final bool deletedPeriodEquals = true; // bool | 
final bool deletedPeriodNotEquals = true; // bool | 
final bool deletedPeriodSpecified = true; // bool | 
final BuiltList<bool> deletedPeriodIn = ; // BuiltList<bool> | 
final BuiltList<bool> deletedPeriodNotIn = ; // BuiltList<bool> | 
final DateTime deletedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool deletedDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> deletedDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> deletedDatePeriodNotIn = ; // BuiltList<DateTime> | 
final int ticketIdPeriodGreaterThan = 789; // int | 
final int ticketIdPeriodLessThan = 789; // int | 
final int ticketIdPeriodGreaterThanOrEqual = 789; // int | 
final int ticketIdPeriodLessThanOrEqual = 789; // int | 
final int ticketIdPeriodEquals = 789; // int | 
final int ticketIdPeriodNotEquals = 789; // int | 
final bool ticketIdPeriodSpecified = true; // bool | 
final BuiltList<int> ticketIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> ticketIdPeriodNotIn = ; // BuiltList<int> | 
final int wardProposalIdPeriodGreaterThan = 789; // int | 
final int wardProposalIdPeriodLessThan = 789; // int | 
final int wardProposalIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardProposalIdPeriodLessThanOrEqual = 789; // int | 
final int wardProposalIdPeriodEquals = 789; // int | 
final int wardProposalIdPeriodNotEquals = 789; // int | 
final bool wardProposalIdPeriodSpecified = true; // bool | 
final BuiltList<int> wardProposalIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> wardProposalIdPeriodNotIn = ; // BuiltList<int> | 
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
    final response = api.countComments(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, wardProposalIdPeriodGreaterThan, wardProposalIdPeriodLessThan, wardProposalIdPeriodGreaterThanOrEqual, wardProposalIdPeriodLessThanOrEqual, wardProposalIdPeriodEquals, wardProposalIdPeriodNotEquals, wardProposalIdPeriodSpecified, wardProposalIdPeriodIn, wardProposalIdPeriodNotIn, userIdPeriodGreaterThan, userIdPeriodLessThan, userIdPeriodGreaterThanOrEqual, userIdPeriodLessThanOrEqual, userIdPeriodEquals, userIdPeriodNotEquals, userIdPeriodSpecified, userIdPeriodIn, userIdPeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling CommentResourceApi->countComments: $e\n');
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
 **titlePeriodContains** | **String**|  | [optional] 
 **titlePeriodDoesNotContain** | **String**|  | [optional] 
 **titlePeriodEquals** | **String**|  | [optional] 
 **titlePeriodNotEquals** | **String**|  | [optional] 
 **titlePeriodSpecified** | **bool**|  | [optional] 
 **titlePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **titlePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **createdDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThan** | **DateTime**|  | [optional] 
 **createdDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodSpecified** | **bool**|  | [optional] 
 **createdDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **createdDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **updatedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **updatedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **updatedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **updatedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **updatedDatePeriodEquals** | **DateTime**|  | [optional] 
 **updatedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **updatedDatePeriodSpecified** | **bool**|  | [optional] 
 **updatedDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **updatedDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **deletedPeriodEquals** | **bool**|  | [optional] 
 **deletedPeriodNotEquals** | **bool**|  | [optional] 
 **deletedPeriodSpecified** | **bool**|  | [optional] 
 **deletedPeriodIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **deletedPeriodNotIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **deletedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **deletedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **deletedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **deletedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **deletedDatePeriodEquals** | **DateTime**|  | [optional] 
 **deletedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **deletedDatePeriodSpecified** | **bool**|  | [optional] 
 **deletedDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **deletedDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **ticketIdPeriodGreaterThan** | **int**|  | [optional] 
 **ticketIdPeriodLessThan** | **int**|  | [optional] 
 **ticketIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodEquals** | **int**|  | [optional] 
 **ticketIdPeriodNotEquals** | **int**|  | [optional] 
 **ticketIdPeriodSpecified** | **bool**|  | [optional] 
 **ticketIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **ticketIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardProposalIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardProposalIdPeriodLessThan** | **int**|  | [optional] 
 **wardProposalIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardProposalIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardProposalIdPeriodEquals** | **int**|  | [optional] 
 **wardProposalIdPeriodNotEquals** | **int**|  | [optional] 
 **wardProposalIdPeriodSpecified** | **bool**|  | [optional] 
 **wardProposalIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardProposalIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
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

# **createComment**
> CommentDTO createComment(commentDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getCommentResourceApi();
final CommentDTO commentDTO = ; // CommentDTO | 

try {
    final response = api.createComment(commentDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling CommentResourceApi->createComment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **commentDTO** | [**CommentDTO**](CommentDTO.md)|  | 

### Return type

[**CommentDTO**](CommentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteComment**
> deleteComment(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getCommentResourceApi();
final int id = 789; // int | 

try {
    api.deleteComment(id);
} on DioException catch (e) {
    print('Exception when calling CommentResourceApi->deleteComment: $e\n');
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

# **getAllComments**
> BuiltList<CommentDTO> getAllComments(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, wardProposalIdPeriodGreaterThan, wardProposalIdPeriodLessThan, wardProposalIdPeriodGreaterThanOrEqual, wardProposalIdPeriodLessThanOrEqual, wardProposalIdPeriodEquals, wardProposalIdPeriodNotEquals, wardProposalIdPeriodSpecified, wardProposalIdPeriodIn, wardProposalIdPeriodNotIn, userIdPeriodGreaterThan, userIdPeriodLessThan, userIdPeriodGreaterThanOrEqual, userIdPeriodLessThanOrEqual, userIdPeriodEquals, userIdPeriodNotEquals, userIdPeriodSpecified, userIdPeriodIn, userIdPeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getCommentResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String titlePeriodContains = titlePeriodContains_example; // String | 
final String titlePeriodDoesNotContain = titlePeriodDoesNotContain_example; // String | 
final String titlePeriodEquals = titlePeriodEquals_example; // String | 
final String titlePeriodNotEquals = titlePeriodNotEquals_example; // String | 
final bool titlePeriodSpecified = true; // bool | 
final BuiltList<String> titlePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> titlePeriodNotIn = ; // BuiltList<String> | 
final DateTime createdDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool createdDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> createdDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> createdDatePeriodNotIn = ; // BuiltList<DateTime> | 
final DateTime updatedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool updatedDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> updatedDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> updatedDatePeriodNotIn = ; // BuiltList<DateTime> | 
final bool deletedPeriodEquals = true; // bool | 
final bool deletedPeriodNotEquals = true; // bool | 
final bool deletedPeriodSpecified = true; // bool | 
final BuiltList<bool> deletedPeriodIn = ; // BuiltList<bool> | 
final BuiltList<bool> deletedPeriodNotIn = ; // BuiltList<bool> | 
final DateTime deletedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool deletedDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> deletedDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> deletedDatePeriodNotIn = ; // BuiltList<DateTime> | 
final int ticketIdPeriodGreaterThan = 789; // int | 
final int ticketIdPeriodLessThan = 789; // int | 
final int ticketIdPeriodGreaterThanOrEqual = 789; // int | 
final int ticketIdPeriodLessThanOrEqual = 789; // int | 
final int ticketIdPeriodEquals = 789; // int | 
final int ticketIdPeriodNotEquals = 789; // int | 
final bool ticketIdPeriodSpecified = true; // bool | 
final BuiltList<int> ticketIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> ticketIdPeriodNotIn = ; // BuiltList<int> | 
final int wardProposalIdPeriodGreaterThan = 789; // int | 
final int wardProposalIdPeriodLessThan = 789; // int | 
final int wardProposalIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardProposalIdPeriodLessThanOrEqual = 789; // int | 
final int wardProposalIdPeriodEquals = 789; // int | 
final int wardProposalIdPeriodNotEquals = 789; // int | 
final bool wardProposalIdPeriodSpecified = true; // bool | 
final BuiltList<int> wardProposalIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> wardProposalIdPeriodNotIn = ; // BuiltList<int> | 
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
    final response = api.getAllComments(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, wardProposalIdPeriodGreaterThan, wardProposalIdPeriodLessThan, wardProposalIdPeriodGreaterThanOrEqual, wardProposalIdPeriodLessThanOrEqual, wardProposalIdPeriodEquals, wardProposalIdPeriodNotEquals, wardProposalIdPeriodSpecified, wardProposalIdPeriodIn, wardProposalIdPeriodNotIn, userIdPeriodGreaterThan, userIdPeriodLessThan, userIdPeriodGreaterThanOrEqual, userIdPeriodLessThanOrEqual, userIdPeriodEquals, userIdPeriodNotEquals, userIdPeriodSpecified, userIdPeriodIn, userIdPeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling CommentResourceApi->getAllComments: $e\n');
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
 **titlePeriodContains** | **String**|  | [optional] 
 **titlePeriodDoesNotContain** | **String**|  | [optional] 
 **titlePeriodEquals** | **String**|  | [optional] 
 **titlePeriodNotEquals** | **String**|  | [optional] 
 **titlePeriodSpecified** | **bool**|  | [optional] 
 **titlePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **titlePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **createdDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThan** | **DateTime**|  | [optional] 
 **createdDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodSpecified** | **bool**|  | [optional] 
 **createdDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **createdDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **updatedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **updatedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **updatedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **updatedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **updatedDatePeriodEquals** | **DateTime**|  | [optional] 
 **updatedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **updatedDatePeriodSpecified** | **bool**|  | [optional] 
 **updatedDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **updatedDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **deletedPeriodEquals** | **bool**|  | [optional] 
 **deletedPeriodNotEquals** | **bool**|  | [optional] 
 **deletedPeriodSpecified** | **bool**|  | [optional] 
 **deletedPeriodIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **deletedPeriodNotIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **deletedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **deletedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **deletedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **deletedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **deletedDatePeriodEquals** | **DateTime**|  | [optional] 
 **deletedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **deletedDatePeriodSpecified** | **bool**|  | [optional] 
 **deletedDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **deletedDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **ticketIdPeriodGreaterThan** | **int**|  | [optional] 
 **ticketIdPeriodLessThan** | **int**|  | [optional] 
 **ticketIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodEquals** | **int**|  | [optional] 
 **ticketIdPeriodNotEquals** | **int**|  | [optional] 
 **ticketIdPeriodSpecified** | **bool**|  | [optional] 
 **ticketIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **ticketIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardProposalIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardProposalIdPeriodLessThan** | **int**|  | [optional] 
 **wardProposalIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardProposalIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardProposalIdPeriodEquals** | **int**|  | [optional] 
 **wardProposalIdPeriodNotEquals** | **int**|  | [optional] 
 **wardProposalIdPeriodSpecified** | **bool**|  | [optional] 
 **wardProposalIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardProposalIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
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

[**BuiltList&lt;CommentDTO&gt;**](CommentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getComment**
> CommentDTO getComment(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getCommentResourceApi();
final int id = 789; // int | 

try {
    final response = api.getComment(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling CommentResourceApi->getComment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**CommentDTO**](CommentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateComment**
> CommentDTO partialUpdateComment(id, commentDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getCommentResourceApi();
final int id = 789; // int | 
final CommentDTO commentDTO = ; // CommentDTO | 

try {
    final response = api.partialUpdateComment(id, commentDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling CommentResourceApi->partialUpdateComment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **commentDTO** | [**CommentDTO**](CommentDTO.md)|  | 

### Return type

[**CommentDTO**](CommentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateComment**
> CommentDTO updateComment(id, commentDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getCommentResourceApi();
final int id = 789; // int | 
final CommentDTO commentDTO = ; // CommentDTO | 

try {
    final response = api.updateComment(id, commentDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling CommentResourceApi->updateComment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **commentDTO** | [**CommentDTO**](CommentDTO.md)|  | 

### Return type

[**CommentDTO**](CommentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

