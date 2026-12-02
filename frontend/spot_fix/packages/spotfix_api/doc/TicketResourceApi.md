# spotfix_api.api.TicketResourceApi

## Load the API package
```dart
import 'package:spotfix_api/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countTickets**](TicketResourceApi.md#counttickets) | **GET** /api/tickets/count | 
[**createTicket**](TicketResourceApi.md#createticket) | **POST** /api/tickets | 
[**deleteTicket**](TicketResourceApi.md#deleteticket) | **DELETE** /api/tickets/{id} | 
[**getAllTickets**](TicketResourceApi.md#getalltickets) | **GET** /api/tickets | 
[**getTicket**](TicketResourceApi.md#getticket) | **GET** /api/tickets/{id} | 
[**partialUpdateTicket**](TicketResourceApi.md#partialupdateticket) | **PATCH** /api/tickets/{id} | 
[**updateTicket**](TicketResourceApi.md#updateticket) | **PUT** /api/tickets/{id} | 


# **countTickets**
> int countTickets(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, priorityPeriodEquals, priorityPeriodNotEquals, priorityPeriodSpecified, priorityPeriodIn, priorityPeriodNotIn, visibilityPeriodEquals, visibilityPeriodNotEquals, visibilityPeriodSpecified, visibilityPeriodIn, visibilityPeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, expectedResolutionDatePeriodGreaterThan, expectedResolutionDatePeriodLessThan, expectedResolutionDatePeriodGreaterThanOrEqual, expectedResolutionDatePeriodLessThanOrEqual, expectedResolutionDatePeriodEquals, expectedResolutionDatePeriodNotEquals, expectedResolutionDatePeriodSpecified, expectedResolutionDatePeriodIn, expectedResolutionDatePeriodNotIn, resolvedDatePeriodGreaterThan, resolvedDatePeriodLessThan, resolvedDatePeriodGreaterThanOrEqual, resolvedDatePeriodLessThanOrEqual, resolvedDatePeriodEquals, resolvedDatePeriodNotEquals, resolvedDatePeriodSpecified, resolvedDatePeriodIn, resolvedDatePeriodNotIn, aiDuplicatePeriodEquals, aiDuplicatePeriodNotEquals, aiDuplicatePeriodSpecified, aiDuplicatePeriodIn, aiDuplicatePeriodNotIn, duplicateScorePeriodGreaterThan, duplicateScorePeriodLessThan, duplicateScorePeriodGreaterThanOrEqual, duplicateScorePeriodLessThanOrEqual, duplicateScorePeriodEquals, duplicateScorePeriodNotEquals, duplicateScorePeriodSpecified, duplicateScorePeriodIn, duplicateScorePeriodNotIn, aiConfidencePeriodGreaterThan, aiConfidencePeriodLessThan, aiConfidencePeriodGreaterThanOrEqual, aiConfidencePeriodLessThanOrEqual, aiConfidencePeriodEquals, aiConfidencePeriodNotEquals, aiConfidencePeriodSpecified, aiConfidencePeriodIn, aiConfidencePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, reportedByIdPeriodGreaterThan, reportedByIdPeriodLessThan, reportedByIdPeriodGreaterThanOrEqual, reportedByIdPeriodLessThanOrEqual, reportedByIdPeriodEquals, reportedByIdPeriodNotEquals, reportedByIdPeriodSpecified, reportedByIdPeriodIn, reportedByIdPeriodNotIn, locationIdPeriodGreaterThan, locationIdPeriodLessThan, locationIdPeriodGreaterThanOrEqual, locationIdPeriodLessThanOrEqual, locationIdPeriodEquals, locationIdPeriodNotEquals, locationIdPeriodSpecified, locationIdPeriodIn, locationIdPeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, assignedDepartmentIdPeriodGreaterThan, assignedDepartmentIdPeriodLessThan, assignedDepartmentIdPeriodGreaterThanOrEqual, assignedDepartmentIdPeriodLessThanOrEqual, assignedDepartmentIdPeriodEquals, assignedDepartmentIdPeriodNotEquals, assignedDepartmentIdPeriodSpecified, assignedDepartmentIdPeriodIn, assignedDepartmentIdPeriodNotIn, duplicateTicketIdPeriodGreaterThan, duplicateTicketIdPeriodLessThan, duplicateTicketIdPeriodGreaterThanOrEqual, duplicateTicketIdPeriodLessThanOrEqual, duplicateTicketIdPeriodEquals, duplicateTicketIdPeriodNotEquals, duplicateTicketIdPeriodSpecified, duplicateTicketIdPeriodIn, duplicateTicketIdPeriodNotIn, distinct)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final List<int> idPeriodIn = ; // List<int> | 
final List<int> idPeriodNotIn = ; // List<int> | 
final String titlePeriodContains = titlePeriodContains_example; // String | 
final String titlePeriodDoesNotContain = titlePeriodDoesNotContain_example; // String | 
final String titlePeriodEquals = titlePeriodEquals_example; // String | 
final String titlePeriodNotEquals = titlePeriodNotEquals_example; // String | 
final bool titlePeriodSpecified = true; // bool | 
final List<String> titlePeriodIn = ; // List<String> | 
final List<String> titlePeriodNotIn = ; // List<String> | 
final String statusPeriodEquals = statusPeriodEquals_example; // String | 
final String statusPeriodNotEquals = statusPeriodNotEquals_example; // String | 
final bool statusPeriodSpecified = true; // bool | 
final List<String> statusPeriodIn = ; // List<String> | 
final List<String> statusPeriodNotIn = ; // List<String> | 
final String priorityPeriodEquals = priorityPeriodEquals_example; // String | 
final String priorityPeriodNotEquals = priorityPeriodNotEquals_example; // String | 
final bool priorityPeriodSpecified = true; // bool | 
final List<String> priorityPeriodIn = ; // List<String> | 
final List<String> priorityPeriodNotIn = ; // List<String> | 
final String visibilityPeriodEquals = visibilityPeriodEquals_example; // String | 
final String visibilityPeriodNotEquals = visibilityPeriodNotEquals_example; // String | 
final bool visibilityPeriodSpecified = true; // bool | 
final List<String> visibilityPeriodIn = ; // List<String> | 
final List<String> visibilityPeriodNotIn = ; // List<String> | 
final String categoryPeriodEquals = categoryPeriodEquals_example; // String | 
final String categoryPeriodNotEquals = categoryPeriodNotEquals_example; // String | 
final bool categoryPeriodSpecified = true; // bool | 
final List<String> categoryPeriodIn = ; // List<String> | 
final List<String> categoryPeriodNotIn = ; // List<String> | 
final DateTime createdDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool createdDatePeriodSpecified = true; // bool | 
final List<DateTime> createdDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> createdDatePeriodNotIn = ; // List<DateTime> | 
final DateTime updatedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool updatedDatePeriodSpecified = true; // bool | 
final List<DateTime> updatedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> updatedDatePeriodNotIn = ; // List<DateTime> | 
final DateTime expectedResolutionDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool expectedResolutionDatePeriodSpecified = true; // bool | 
final List<DateTime> expectedResolutionDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> expectedResolutionDatePeriodNotIn = ; // List<DateTime> | 
final DateTime resolvedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool resolvedDatePeriodSpecified = true; // bool | 
final List<DateTime> resolvedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> resolvedDatePeriodNotIn = ; // List<DateTime> | 
final bool aiDuplicatePeriodEquals = true; // bool | 
final bool aiDuplicatePeriodNotEquals = true; // bool | 
final bool aiDuplicatePeriodSpecified = true; // bool | 
final List<bool> aiDuplicatePeriodIn = ; // List<bool> | 
final List<bool> aiDuplicatePeriodNotIn = ; // List<bool> | 
final double duplicateScorePeriodGreaterThan = 1.2; // double | 
final double duplicateScorePeriodLessThan = 1.2; // double | 
final double duplicateScorePeriodGreaterThanOrEqual = 1.2; // double | 
final double duplicateScorePeriodLessThanOrEqual = 1.2; // double | 
final double duplicateScorePeriodEquals = 1.2; // double | 
final double duplicateScorePeriodNotEquals = 1.2; // double | 
final bool duplicateScorePeriodSpecified = true; // bool | 
final List<double> duplicateScorePeriodIn = ; // List<double> | 
final List<double> duplicateScorePeriodNotIn = ; // List<double> | 
final double aiConfidencePeriodGreaterThan = 1.2; // double | 
final double aiConfidencePeriodLessThan = 1.2; // double | 
final double aiConfidencePeriodGreaterThanOrEqual = 1.2; // double | 
final double aiConfidencePeriodLessThanOrEqual = 1.2; // double | 
final double aiConfidencePeriodEquals = 1.2; // double | 
final double aiConfidencePeriodNotEquals = 1.2; // double | 
final bool aiConfidencePeriodSpecified = true; // bool | 
final List<double> aiConfidencePeriodIn = ; // List<double> | 
final List<double> aiConfidencePeriodNotIn = ; // List<double> | 
final bool deletedPeriodEquals = true; // bool | 
final bool deletedPeriodNotEquals = true; // bool | 
final bool deletedPeriodSpecified = true; // bool | 
final List<bool> deletedPeriodIn = ; // List<bool> | 
final List<bool> deletedPeriodNotIn = ; // List<bool> | 
final DateTime deletedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool deletedDatePeriodSpecified = true; // bool | 
final List<DateTime> deletedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> deletedDatePeriodNotIn = ; // List<DateTime> | 
final int reportedByIdPeriodGreaterThan = 789; // int | 
final int reportedByIdPeriodLessThan = 789; // int | 
final int reportedByIdPeriodGreaterThanOrEqual = 789; // int | 
final int reportedByIdPeriodLessThanOrEqual = 789; // int | 
final int reportedByIdPeriodEquals = 789; // int | 
final int reportedByIdPeriodNotEquals = 789; // int | 
final bool reportedByIdPeriodSpecified = true; // bool | 
final List<int> reportedByIdPeriodIn = ; // List<int> | 
final List<int> reportedByIdPeriodNotIn = ; // List<int> | 
final int locationIdPeriodGreaterThan = 789; // int | 
final int locationIdPeriodLessThan = 789; // int | 
final int locationIdPeriodGreaterThanOrEqual = 789; // int | 
final int locationIdPeriodLessThanOrEqual = 789; // int | 
final int locationIdPeriodEquals = 789; // int | 
final int locationIdPeriodNotEquals = 789; // int | 
final bool locationIdPeriodSpecified = true; // bool | 
final List<int> locationIdPeriodIn = ; // List<int> | 
final List<int> locationIdPeriodNotIn = ; // List<int> | 
final int wardIdPeriodGreaterThan = 789; // int | 
final int wardIdPeriodLessThan = 789; // int | 
final int wardIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardIdPeriodLessThanOrEqual = 789; // int | 
final int wardIdPeriodEquals = 789; // int | 
final int wardIdPeriodNotEquals = 789; // int | 
final bool wardIdPeriodSpecified = true; // bool | 
final List<int> wardIdPeriodIn = ; // List<int> | 
final List<int> wardIdPeriodNotIn = ; // List<int> | 
final int assignedDepartmentIdPeriodGreaterThan = 789; // int | 
final int assignedDepartmentIdPeriodLessThan = 789; // int | 
final int assignedDepartmentIdPeriodGreaterThanOrEqual = 789; // int | 
final int assignedDepartmentIdPeriodLessThanOrEqual = 789; // int | 
final int assignedDepartmentIdPeriodEquals = 789; // int | 
final int assignedDepartmentIdPeriodNotEquals = 789; // int | 
final bool assignedDepartmentIdPeriodSpecified = true; // bool | 
final List<int> assignedDepartmentIdPeriodIn = ; // List<int> | 
final List<int> assignedDepartmentIdPeriodNotIn = ; // List<int> | 
final int duplicateTicketIdPeriodGreaterThan = 789; // int | 
final int duplicateTicketIdPeriodLessThan = 789; // int | 
final int duplicateTicketIdPeriodGreaterThanOrEqual = 789; // int | 
final int duplicateTicketIdPeriodLessThanOrEqual = 789; // int | 
final int duplicateTicketIdPeriodEquals = 789; // int | 
final int duplicateTicketIdPeriodNotEquals = 789; // int | 
final bool duplicateTicketIdPeriodSpecified = true; // bool | 
final List<int> duplicateTicketIdPeriodIn = ; // List<int> | 
final List<int> duplicateTicketIdPeriodNotIn = ; // List<int> | 
final bool distinct = true; // bool | 

try {
    final response = api.countTickets(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, priorityPeriodEquals, priorityPeriodNotEquals, priorityPeriodSpecified, priorityPeriodIn, priorityPeriodNotIn, visibilityPeriodEquals, visibilityPeriodNotEquals, visibilityPeriodSpecified, visibilityPeriodIn, visibilityPeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, expectedResolutionDatePeriodGreaterThan, expectedResolutionDatePeriodLessThan, expectedResolutionDatePeriodGreaterThanOrEqual, expectedResolutionDatePeriodLessThanOrEqual, expectedResolutionDatePeriodEquals, expectedResolutionDatePeriodNotEquals, expectedResolutionDatePeriodSpecified, expectedResolutionDatePeriodIn, expectedResolutionDatePeriodNotIn, resolvedDatePeriodGreaterThan, resolvedDatePeriodLessThan, resolvedDatePeriodGreaterThanOrEqual, resolvedDatePeriodLessThanOrEqual, resolvedDatePeriodEquals, resolvedDatePeriodNotEquals, resolvedDatePeriodSpecified, resolvedDatePeriodIn, resolvedDatePeriodNotIn, aiDuplicatePeriodEquals, aiDuplicatePeriodNotEquals, aiDuplicatePeriodSpecified, aiDuplicatePeriodIn, aiDuplicatePeriodNotIn, duplicateScorePeriodGreaterThan, duplicateScorePeriodLessThan, duplicateScorePeriodGreaterThanOrEqual, duplicateScorePeriodLessThanOrEqual, duplicateScorePeriodEquals, duplicateScorePeriodNotEquals, duplicateScorePeriodSpecified, duplicateScorePeriodIn, duplicateScorePeriodNotIn, aiConfidencePeriodGreaterThan, aiConfidencePeriodLessThan, aiConfidencePeriodGreaterThanOrEqual, aiConfidencePeriodLessThanOrEqual, aiConfidencePeriodEquals, aiConfidencePeriodNotEquals, aiConfidencePeriodSpecified, aiConfidencePeriodIn, aiConfidencePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, reportedByIdPeriodGreaterThan, reportedByIdPeriodLessThan, reportedByIdPeriodGreaterThanOrEqual, reportedByIdPeriodLessThanOrEqual, reportedByIdPeriodEquals, reportedByIdPeriodNotEquals, reportedByIdPeriodSpecified, reportedByIdPeriodIn, reportedByIdPeriodNotIn, locationIdPeriodGreaterThan, locationIdPeriodLessThan, locationIdPeriodGreaterThanOrEqual, locationIdPeriodLessThanOrEqual, locationIdPeriodEquals, locationIdPeriodNotEquals, locationIdPeriodSpecified, locationIdPeriodIn, locationIdPeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, assignedDepartmentIdPeriodGreaterThan, assignedDepartmentIdPeriodLessThan, assignedDepartmentIdPeriodGreaterThanOrEqual, assignedDepartmentIdPeriodLessThanOrEqual, assignedDepartmentIdPeriodEquals, assignedDepartmentIdPeriodNotEquals, assignedDepartmentIdPeriodSpecified, assignedDepartmentIdPeriodIn, assignedDepartmentIdPeriodNotIn, duplicateTicketIdPeriodGreaterThan, duplicateTicketIdPeriodLessThan, duplicateTicketIdPeriodGreaterThanOrEqual, duplicateTicketIdPeriodLessThanOrEqual, duplicateTicketIdPeriodEquals, duplicateTicketIdPeriodNotEquals, duplicateTicketIdPeriodSpecified, duplicateTicketIdPeriodIn, duplicateTicketIdPeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketResourceApi->countTickets: $e\n');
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
 **titlePeriodContains** | **String**|  | [optional] 
 **titlePeriodDoesNotContain** | **String**|  | [optional] 
 **titlePeriodEquals** | **String**|  | [optional] 
 **titlePeriodNotEquals** | **String**|  | [optional] 
 **titlePeriodSpecified** | **bool**|  | [optional] 
 **titlePeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **titlePeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **statusPeriodEquals** | **String**|  | [optional] 
 **statusPeriodNotEquals** | **String**|  | [optional] 
 **statusPeriodSpecified** | **bool**|  | [optional] 
 **statusPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **statusPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **priorityPeriodEquals** | **String**|  | [optional] 
 **priorityPeriodNotEquals** | **String**|  | [optional] 
 **priorityPeriodSpecified** | **bool**|  | [optional] 
 **priorityPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **priorityPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **visibilityPeriodEquals** | **String**|  | [optional] 
 **visibilityPeriodNotEquals** | **String**|  | [optional] 
 **visibilityPeriodSpecified** | **bool**|  | [optional] 
 **visibilityPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **visibilityPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodEquals** | **String**|  | [optional] 
 **categoryPeriodNotEquals** | **String**|  | [optional] 
 **categoryPeriodSpecified** | **bool**|  | [optional] 
 **categoryPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **createdDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThan** | **DateTime**|  | [optional] 
 **createdDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodSpecified** | **bool**|  | [optional] 
 **createdDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **createdDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **updatedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **updatedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **updatedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **updatedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **updatedDatePeriodEquals** | **DateTime**|  | [optional] 
 **updatedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **updatedDatePeriodSpecified** | **bool**|  | [optional] 
 **updatedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **updatedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expectedResolutionDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodLessThan** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodEquals** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodSpecified** | **bool**|  | [optional] 
 **expectedResolutionDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expectedResolutionDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **resolvedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **resolvedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **resolvedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **resolvedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **resolvedDatePeriodEquals** | **DateTime**|  | [optional] 
 **resolvedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **resolvedDatePeriodSpecified** | **bool**|  | [optional] 
 **resolvedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **resolvedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **aiDuplicatePeriodEquals** | **bool**|  | [optional] 
 **aiDuplicatePeriodNotEquals** | **bool**|  | [optional] 
 **aiDuplicatePeriodSpecified** | **bool**|  | [optional] 
 **aiDuplicatePeriodIn** | [**List&lt;bool&gt;**](bool.md)|  | [optional] 
 **aiDuplicatePeriodNotIn** | [**List&lt;bool&gt;**](bool.md)|  | [optional] 
 **duplicateScorePeriodGreaterThan** | **double**|  | [optional] 
 **duplicateScorePeriodLessThan** | **double**|  | [optional] 
 **duplicateScorePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **duplicateScorePeriodLessThanOrEqual** | **double**|  | [optional] 
 **duplicateScorePeriodEquals** | **double**|  | [optional] 
 **duplicateScorePeriodNotEquals** | **double**|  | [optional] 
 **duplicateScorePeriodSpecified** | **bool**|  | [optional] 
 **duplicateScorePeriodIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **duplicateScorePeriodNotIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **aiConfidencePeriodGreaterThan** | **double**|  | [optional] 
 **aiConfidencePeriodLessThan** | **double**|  | [optional] 
 **aiConfidencePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **aiConfidencePeriodLessThanOrEqual** | **double**|  | [optional] 
 **aiConfidencePeriodEquals** | **double**|  | [optional] 
 **aiConfidencePeriodNotEquals** | **double**|  | [optional] 
 **aiConfidencePeriodSpecified** | **bool**|  | [optional] 
 **aiConfidencePeriodIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **aiConfidencePeriodNotIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **deletedPeriodEquals** | **bool**|  | [optional] 
 **deletedPeriodNotEquals** | **bool**|  | [optional] 
 **deletedPeriodSpecified** | **bool**|  | [optional] 
 **deletedPeriodIn** | [**List&lt;bool&gt;**](bool.md)|  | [optional] 
 **deletedPeriodNotIn** | [**List&lt;bool&gt;**](bool.md)|  | [optional] 
 **deletedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **deletedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **deletedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **deletedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **deletedDatePeriodEquals** | **DateTime**|  | [optional] 
 **deletedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **deletedDatePeriodSpecified** | **bool**|  | [optional] 
 **deletedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **deletedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **reportedByIdPeriodGreaterThan** | **int**|  | [optional] 
 **reportedByIdPeriodLessThan** | **int**|  | [optional] 
 **reportedByIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **reportedByIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **reportedByIdPeriodEquals** | **int**|  | [optional] 
 **reportedByIdPeriodNotEquals** | **int**|  | [optional] 
 **reportedByIdPeriodSpecified** | **bool**|  | [optional] 
 **reportedByIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **reportedByIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **locationIdPeriodGreaterThan** | **int**|  | [optional] 
 **locationIdPeriodLessThan** | **int**|  | [optional] 
 **locationIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **locationIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **locationIdPeriodEquals** | **int**|  | [optional] 
 **locationIdPeriodNotEquals** | **int**|  | [optional] 
 **locationIdPeriodSpecified** | **bool**|  | [optional] 
 **locationIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **locationIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardIdPeriodLessThan** | **int**|  | [optional] 
 **wardIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodEquals** | **int**|  | [optional] 
 **wardIdPeriodNotEquals** | **int**|  | [optional] 
 **wardIdPeriodSpecified** | **bool**|  | [optional] 
 **wardIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **assignedDepartmentIdPeriodGreaterThan** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodLessThan** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodEquals** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodNotEquals** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodSpecified** | **bool**|  | [optional] 
 **assignedDepartmentIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **assignedDepartmentIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **duplicateTicketIdPeriodGreaterThan** | **int**|  | [optional] 
 **duplicateTicketIdPeriodLessThan** | **int**|  | [optional] 
 **duplicateTicketIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **duplicateTicketIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **duplicateTicketIdPeriodEquals** | **int**|  | [optional] 
 **duplicateTicketIdPeriodNotEquals** | **int**|  | [optional] 
 **duplicateTicketIdPeriodSpecified** | **bool**|  | [optional] 
 **duplicateTicketIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **duplicateTicketIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 

### Return type

**int**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createTicket**
> TicketDTO createTicket(ticketDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketResourceApi();
final TicketDTO ticketDTO = ; // TicketDTO | 

try {
    final response = api.createTicket(ticketDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketResourceApi->createTicket: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ticketDTO** | [**TicketDTO**](TicketDTO.md)|  | 

### Return type

[**TicketDTO**](TicketDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteTicket**
> deleteTicket(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketResourceApi();
final int id = 789; // int | 

try {
    api.deleteTicket(id);
} on DioException catch (e) {
    print('Exception when calling TicketResourceApi->deleteTicket: $e\n');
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

# **getAllTickets**
> List<TicketDTO> getAllTickets(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, priorityPeriodEquals, priorityPeriodNotEquals, priorityPeriodSpecified, priorityPeriodIn, priorityPeriodNotIn, visibilityPeriodEquals, visibilityPeriodNotEquals, visibilityPeriodSpecified, visibilityPeriodIn, visibilityPeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, expectedResolutionDatePeriodGreaterThan, expectedResolutionDatePeriodLessThan, expectedResolutionDatePeriodGreaterThanOrEqual, expectedResolutionDatePeriodLessThanOrEqual, expectedResolutionDatePeriodEquals, expectedResolutionDatePeriodNotEquals, expectedResolutionDatePeriodSpecified, expectedResolutionDatePeriodIn, expectedResolutionDatePeriodNotIn, resolvedDatePeriodGreaterThan, resolvedDatePeriodLessThan, resolvedDatePeriodGreaterThanOrEqual, resolvedDatePeriodLessThanOrEqual, resolvedDatePeriodEquals, resolvedDatePeriodNotEquals, resolvedDatePeriodSpecified, resolvedDatePeriodIn, resolvedDatePeriodNotIn, aiDuplicatePeriodEquals, aiDuplicatePeriodNotEquals, aiDuplicatePeriodSpecified, aiDuplicatePeriodIn, aiDuplicatePeriodNotIn, duplicateScorePeriodGreaterThan, duplicateScorePeriodLessThan, duplicateScorePeriodGreaterThanOrEqual, duplicateScorePeriodLessThanOrEqual, duplicateScorePeriodEquals, duplicateScorePeriodNotEquals, duplicateScorePeriodSpecified, duplicateScorePeriodIn, duplicateScorePeriodNotIn, aiConfidencePeriodGreaterThan, aiConfidencePeriodLessThan, aiConfidencePeriodGreaterThanOrEqual, aiConfidencePeriodLessThanOrEqual, aiConfidencePeriodEquals, aiConfidencePeriodNotEquals, aiConfidencePeriodSpecified, aiConfidencePeriodIn, aiConfidencePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, reportedByIdPeriodGreaterThan, reportedByIdPeriodLessThan, reportedByIdPeriodGreaterThanOrEqual, reportedByIdPeriodLessThanOrEqual, reportedByIdPeriodEquals, reportedByIdPeriodNotEquals, reportedByIdPeriodSpecified, reportedByIdPeriodIn, reportedByIdPeriodNotIn, locationIdPeriodGreaterThan, locationIdPeriodLessThan, locationIdPeriodGreaterThanOrEqual, locationIdPeriodLessThanOrEqual, locationIdPeriodEquals, locationIdPeriodNotEquals, locationIdPeriodSpecified, locationIdPeriodIn, locationIdPeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, assignedDepartmentIdPeriodGreaterThan, assignedDepartmentIdPeriodLessThan, assignedDepartmentIdPeriodGreaterThanOrEqual, assignedDepartmentIdPeriodLessThanOrEqual, assignedDepartmentIdPeriodEquals, assignedDepartmentIdPeriodNotEquals, assignedDepartmentIdPeriodSpecified, assignedDepartmentIdPeriodIn, assignedDepartmentIdPeriodNotIn, duplicateTicketIdPeriodGreaterThan, duplicateTicketIdPeriodLessThan, duplicateTicketIdPeriodGreaterThanOrEqual, duplicateTicketIdPeriodLessThanOrEqual, duplicateTicketIdPeriodEquals, duplicateTicketIdPeriodNotEquals, duplicateTicketIdPeriodSpecified, duplicateTicketIdPeriodIn, duplicateTicketIdPeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final List<int> idPeriodIn = ; // List<int> | 
final List<int> idPeriodNotIn = ; // List<int> | 
final String titlePeriodContains = titlePeriodContains_example; // String | 
final String titlePeriodDoesNotContain = titlePeriodDoesNotContain_example; // String | 
final String titlePeriodEquals = titlePeriodEquals_example; // String | 
final String titlePeriodNotEquals = titlePeriodNotEquals_example; // String | 
final bool titlePeriodSpecified = true; // bool | 
final List<String> titlePeriodIn = ; // List<String> | 
final List<String> titlePeriodNotIn = ; // List<String> | 
final String statusPeriodEquals = statusPeriodEquals_example; // String | 
final String statusPeriodNotEquals = statusPeriodNotEquals_example; // String | 
final bool statusPeriodSpecified = true; // bool | 
final List<String> statusPeriodIn = ; // List<String> | 
final List<String> statusPeriodNotIn = ; // List<String> | 
final String priorityPeriodEquals = priorityPeriodEquals_example; // String | 
final String priorityPeriodNotEquals = priorityPeriodNotEquals_example; // String | 
final bool priorityPeriodSpecified = true; // bool | 
final List<String> priorityPeriodIn = ; // List<String> | 
final List<String> priorityPeriodNotIn = ; // List<String> | 
final String visibilityPeriodEquals = visibilityPeriodEquals_example; // String | 
final String visibilityPeriodNotEquals = visibilityPeriodNotEquals_example; // String | 
final bool visibilityPeriodSpecified = true; // bool | 
final List<String> visibilityPeriodIn = ; // List<String> | 
final List<String> visibilityPeriodNotIn = ; // List<String> | 
final String categoryPeriodEquals = categoryPeriodEquals_example; // String | 
final String categoryPeriodNotEquals = categoryPeriodNotEquals_example; // String | 
final bool categoryPeriodSpecified = true; // bool | 
final List<String> categoryPeriodIn = ; // List<String> | 
final List<String> categoryPeriodNotIn = ; // List<String> | 
final DateTime createdDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime createdDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool createdDatePeriodSpecified = true; // bool | 
final List<DateTime> createdDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> createdDatePeriodNotIn = ; // List<DateTime> | 
final DateTime updatedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool updatedDatePeriodSpecified = true; // bool | 
final List<DateTime> updatedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> updatedDatePeriodNotIn = ; // List<DateTime> | 
final DateTime expectedResolutionDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool expectedResolutionDatePeriodSpecified = true; // bool | 
final List<DateTime> expectedResolutionDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> expectedResolutionDatePeriodNotIn = ; // List<DateTime> | 
final DateTime resolvedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool resolvedDatePeriodSpecified = true; // bool | 
final List<DateTime> resolvedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> resolvedDatePeriodNotIn = ; // List<DateTime> | 
final bool aiDuplicatePeriodEquals = true; // bool | 
final bool aiDuplicatePeriodNotEquals = true; // bool | 
final bool aiDuplicatePeriodSpecified = true; // bool | 
final List<bool> aiDuplicatePeriodIn = ; // List<bool> | 
final List<bool> aiDuplicatePeriodNotIn = ; // List<bool> | 
final double duplicateScorePeriodGreaterThan = 1.2; // double | 
final double duplicateScorePeriodLessThan = 1.2; // double | 
final double duplicateScorePeriodGreaterThanOrEqual = 1.2; // double | 
final double duplicateScorePeriodLessThanOrEqual = 1.2; // double | 
final double duplicateScorePeriodEquals = 1.2; // double | 
final double duplicateScorePeriodNotEquals = 1.2; // double | 
final bool duplicateScorePeriodSpecified = true; // bool | 
final List<double> duplicateScorePeriodIn = ; // List<double> | 
final List<double> duplicateScorePeriodNotIn = ; // List<double> | 
final double aiConfidencePeriodGreaterThan = 1.2; // double | 
final double aiConfidencePeriodLessThan = 1.2; // double | 
final double aiConfidencePeriodGreaterThanOrEqual = 1.2; // double | 
final double aiConfidencePeriodLessThanOrEqual = 1.2; // double | 
final double aiConfidencePeriodEquals = 1.2; // double | 
final double aiConfidencePeriodNotEquals = 1.2; // double | 
final bool aiConfidencePeriodSpecified = true; // bool | 
final List<double> aiConfidencePeriodIn = ; // List<double> | 
final List<double> aiConfidencePeriodNotIn = ; // List<double> | 
final bool deletedPeriodEquals = true; // bool | 
final bool deletedPeriodNotEquals = true; // bool | 
final bool deletedPeriodSpecified = true; // bool | 
final List<bool> deletedPeriodIn = ; // List<bool> | 
final List<bool> deletedPeriodNotIn = ; // List<bool> | 
final DateTime deletedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime deletedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool deletedDatePeriodSpecified = true; // bool | 
final List<DateTime> deletedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> deletedDatePeriodNotIn = ; // List<DateTime> | 
final int reportedByIdPeriodGreaterThan = 789; // int | 
final int reportedByIdPeriodLessThan = 789; // int | 
final int reportedByIdPeriodGreaterThanOrEqual = 789; // int | 
final int reportedByIdPeriodLessThanOrEqual = 789; // int | 
final int reportedByIdPeriodEquals = 789; // int | 
final int reportedByIdPeriodNotEquals = 789; // int | 
final bool reportedByIdPeriodSpecified = true; // bool | 
final List<int> reportedByIdPeriodIn = ; // List<int> | 
final List<int> reportedByIdPeriodNotIn = ; // List<int> | 
final int locationIdPeriodGreaterThan = 789; // int | 
final int locationIdPeriodLessThan = 789; // int | 
final int locationIdPeriodGreaterThanOrEqual = 789; // int | 
final int locationIdPeriodLessThanOrEqual = 789; // int | 
final int locationIdPeriodEquals = 789; // int | 
final int locationIdPeriodNotEquals = 789; // int | 
final bool locationIdPeriodSpecified = true; // bool | 
final List<int> locationIdPeriodIn = ; // List<int> | 
final List<int> locationIdPeriodNotIn = ; // List<int> | 
final int wardIdPeriodGreaterThan = 789; // int | 
final int wardIdPeriodLessThan = 789; // int | 
final int wardIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardIdPeriodLessThanOrEqual = 789; // int | 
final int wardIdPeriodEquals = 789; // int | 
final int wardIdPeriodNotEquals = 789; // int | 
final bool wardIdPeriodSpecified = true; // bool | 
final List<int> wardIdPeriodIn = ; // List<int> | 
final List<int> wardIdPeriodNotIn = ; // List<int> | 
final int assignedDepartmentIdPeriodGreaterThan = 789; // int | 
final int assignedDepartmentIdPeriodLessThan = 789; // int | 
final int assignedDepartmentIdPeriodGreaterThanOrEqual = 789; // int | 
final int assignedDepartmentIdPeriodLessThanOrEqual = 789; // int | 
final int assignedDepartmentIdPeriodEquals = 789; // int | 
final int assignedDepartmentIdPeriodNotEquals = 789; // int | 
final bool assignedDepartmentIdPeriodSpecified = true; // bool | 
final List<int> assignedDepartmentIdPeriodIn = ; // List<int> | 
final List<int> assignedDepartmentIdPeriodNotIn = ; // List<int> | 
final int duplicateTicketIdPeriodGreaterThan = 789; // int | 
final int duplicateTicketIdPeriodLessThan = 789; // int | 
final int duplicateTicketIdPeriodGreaterThanOrEqual = 789; // int | 
final int duplicateTicketIdPeriodLessThanOrEqual = 789; // int | 
final int duplicateTicketIdPeriodEquals = 789; // int | 
final int duplicateTicketIdPeriodNotEquals = 789; // int | 
final bool duplicateTicketIdPeriodSpecified = true; // bool | 
final List<int> duplicateTicketIdPeriodIn = ; // List<int> | 
final List<int> duplicateTicketIdPeriodNotIn = ; // List<int> | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllTickets(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, priorityPeriodEquals, priorityPeriodNotEquals, priorityPeriodSpecified, priorityPeriodIn, priorityPeriodNotIn, visibilityPeriodEquals, visibilityPeriodNotEquals, visibilityPeriodSpecified, visibilityPeriodIn, visibilityPeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, expectedResolutionDatePeriodGreaterThan, expectedResolutionDatePeriodLessThan, expectedResolutionDatePeriodGreaterThanOrEqual, expectedResolutionDatePeriodLessThanOrEqual, expectedResolutionDatePeriodEquals, expectedResolutionDatePeriodNotEquals, expectedResolutionDatePeriodSpecified, expectedResolutionDatePeriodIn, expectedResolutionDatePeriodNotIn, resolvedDatePeriodGreaterThan, resolvedDatePeriodLessThan, resolvedDatePeriodGreaterThanOrEqual, resolvedDatePeriodLessThanOrEqual, resolvedDatePeriodEquals, resolvedDatePeriodNotEquals, resolvedDatePeriodSpecified, resolvedDatePeriodIn, resolvedDatePeriodNotIn, aiDuplicatePeriodEquals, aiDuplicatePeriodNotEquals, aiDuplicatePeriodSpecified, aiDuplicatePeriodIn, aiDuplicatePeriodNotIn, duplicateScorePeriodGreaterThan, duplicateScorePeriodLessThan, duplicateScorePeriodGreaterThanOrEqual, duplicateScorePeriodLessThanOrEqual, duplicateScorePeriodEquals, duplicateScorePeriodNotEquals, duplicateScorePeriodSpecified, duplicateScorePeriodIn, duplicateScorePeriodNotIn, aiConfidencePeriodGreaterThan, aiConfidencePeriodLessThan, aiConfidencePeriodGreaterThanOrEqual, aiConfidencePeriodLessThanOrEqual, aiConfidencePeriodEquals, aiConfidencePeriodNotEquals, aiConfidencePeriodSpecified, aiConfidencePeriodIn, aiConfidencePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, reportedByIdPeriodGreaterThan, reportedByIdPeriodLessThan, reportedByIdPeriodGreaterThanOrEqual, reportedByIdPeriodLessThanOrEqual, reportedByIdPeriodEquals, reportedByIdPeriodNotEquals, reportedByIdPeriodSpecified, reportedByIdPeriodIn, reportedByIdPeriodNotIn, locationIdPeriodGreaterThan, locationIdPeriodLessThan, locationIdPeriodGreaterThanOrEqual, locationIdPeriodLessThanOrEqual, locationIdPeriodEquals, locationIdPeriodNotEquals, locationIdPeriodSpecified, locationIdPeriodIn, locationIdPeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, assignedDepartmentIdPeriodGreaterThan, assignedDepartmentIdPeriodLessThan, assignedDepartmentIdPeriodGreaterThanOrEqual, assignedDepartmentIdPeriodLessThanOrEqual, assignedDepartmentIdPeriodEquals, assignedDepartmentIdPeriodNotEquals, assignedDepartmentIdPeriodSpecified, assignedDepartmentIdPeriodIn, assignedDepartmentIdPeriodNotIn, duplicateTicketIdPeriodGreaterThan, duplicateTicketIdPeriodLessThan, duplicateTicketIdPeriodGreaterThanOrEqual, duplicateTicketIdPeriodLessThanOrEqual, duplicateTicketIdPeriodEquals, duplicateTicketIdPeriodNotEquals, duplicateTicketIdPeriodSpecified, duplicateTicketIdPeriodIn, duplicateTicketIdPeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketResourceApi->getAllTickets: $e\n');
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
 **titlePeriodContains** | **String**|  | [optional] 
 **titlePeriodDoesNotContain** | **String**|  | [optional] 
 **titlePeriodEquals** | **String**|  | [optional] 
 **titlePeriodNotEquals** | **String**|  | [optional] 
 **titlePeriodSpecified** | **bool**|  | [optional] 
 **titlePeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **titlePeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **statusPeriodEquals** | **String**|  | [optional] 
 **statusPeriodNotEquals** | **String**|  | [optional] 
 **statusPeriodSpecified** | **bool**|  | [optional] 
 **statusPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **statusPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **priorityPeriodEquals** | **String**|  | [optional] 
 **priorityPeriodNotEquals** | **String**|  | [optional] 
 **priorityPeriodSpecified** | **bool**|  | [optional] 
 **priorityPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **priorityPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **visibilityPeriodEquals** | **String**|  | [optional] 
 **visibilityPeriodNotEquals** | **String**|  | [optional] 
 **visibilityPeriodSpecified** | **bool**|  | [optional] 
 **visibilityPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **visibilityPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodEquals** | **String**|  | [optional] 
 **categoryPeriodNotEquals** | **String**|  | [optional] 
 **categoryPeriodSpecified** | **bool**|  | [optional] 
 **categoryPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **createdDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThan** | **DateTime**|  | [optional] 
 **createdDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **createdDatePeriodEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **createdDatePeriodSpecified** | **bool**|  | [optional] 
 **createdDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **createdDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **updatedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **updatedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **updatedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **updatedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **updatedDatePeriodEquals** | **DateTime**|  | [optional] 
 **updatedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **updatedDatePeriodSpecified** | **bool**|  | [optional] 
 **updatedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **updatedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expectedResolutionDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodLessThan** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodEquals** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodSpecified** | **bool**|  | [optional] 
 **expectedResolutionDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expectedResolutionDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **resolvedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **resolvedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **resolvedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **resolvedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **resolvedDatePeriodEquals** | **DateTime**|  | [optional] 
 **resolvedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **resolvedDatePeriodSpecified** | **bool**|  | [optional] 
 **resolvedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **resolvedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **aiDuplicatePeriodEquals** | **bool**|  | [optional] 
 **aiDuplicatePeriodNotEquals** | **bool**|  | [optional] 
 **aiDuplicatePeriodSpecified** | **bool**|  | [optional] 
 **aiDuplicatePeriodIn** | [**List&lt;bool&gt;**](bool.md)|  | [optional] 
 **aiDuplicatePeriodNotIn** | [**List&lt;bool&gt;**](bool.md)|  | [optional] 
 **duplicateScorePeriodGreaterThan** | **double**|  | [optional] 
 **duplicateScorePeriodLessThan** | **double**|  | [optional] 
 **duplicateScorePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **duplicateScorePeriodLessThanOrEqual** | **double**|  | [optional] 
 **duplicateScorePeriodEquals** | **double**|  | [optional] 
 **duplicateScorePeriodNotEquals** | **double**|  | [optional] 
 **duplicateScorePeriodSpecified** | **bool**|  | [optional] 
 **duplicateScorePeriodIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **duplicateScorePeriodNotIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **aiConfidencePeriodGreaterThan** | **double**|  | [optional] 
 **aiConfidencePeriodLessThan** | **double**|  | [optional] 
 **aiConfidencePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **aiConfidencePeriodLessThanOrEqual** | **double**|  | [optional] 
 **aiConfidencePeriodEquals** | **double**|  | [optional] 
 **aiConfidencePeriodNotEquals** | **double**|  | [optional] 
 **aiConfidencePeriodSpecified** | **bool**|  | [optional] 
 **aiConfidencePeriodIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **aiConfidencePeriodNotIn** | [**List&lt;double&gt;**](double.md)|  | [optional] 
 **deletedPeriodEquals** | **bool**|  | [optional] 
 **deletedPeriodNotEquals** | **bool**|  | [optional] 
 **deletedPeriodSpecified** | **bool**|  | [optional] 
 **deletedPeriodIn** | [**List&lt;bool&gt;**](bool.md)|  | [optional] 
 **deletedPeriodNotIn** | [**List&lt;bool&gt;**](bool.md)|  | [optional] 
 **deletedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **deletedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **deletedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **deletedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **deletedDatePeriodEquals** | **DateTime**|  | [optional] 
 **deletedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **deletedDatePeriodSpecified** | **bool**|  | [optional] 
 **deletedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **deletedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **reportedByIdPeriodGreaterThan** | **int**|  | [optional] 
 **reportedByIdPeriodLessThan** | **int**|  | [optional] 
 **reportedByIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **reportedByIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **reportedByIdPeriodEquals** | **int**|  | [optional] 
 **reportedByIdPeriodNotEquals** | **int**|  | [optional] 
 **reportedByIdPeriodSpecified** | **bool**|  | [optional] 
 **reportedByIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **reportedByIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **locationIdPeriodGreaterThan** | **int**|  | [optional] 
 **locationIdPeriodLessThan** | **int**|  | [optional] 
 **locationIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **locationIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **locationIdPeriodEquals** | **int**|  | [optional] 
 **locationIdPeriodNotEquals** | **int**|  | [optional] 
 **locationIdPeriodSpecified** | **bool**|  | [optional] 
 **locationIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **locationIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardIdPeriodLessThan** | **int**|  | [optional] 
 **wardIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodEquals** | **int**|  | [optional] 
 **wardIdPeriodNotEquals** | **int**|  | [optional] 
 **wardIdPeriodSpecified** | **bool**|  | [optional] 
 **wardIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **assignedDepartmentIdPeriodGreaterThan** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodLessThan** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodEquals** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodNotEquals** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodSpecified** | **bool**|  | [optional] 
 **assignedDepartmentIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **assignedDepartmentIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **duplicateTicketIdPeriodGreaterThan** | **int**|  | [optional] 
 **duplicateTicketIdPeriodLessThan** | **int**|  | [optional] 
 **duplicateTicketIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **duplicateTicketIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **duplicateTicketIdPeriodEquals** | **int**|  | [optional] 
 **duplicateTicketIdPeriodNotEquals** | **int**|  | [optional] 
 **duplicateTicketIdPeriodSpecified** | **bool**|  | [optional] 
 **duplicateTicketIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **duplicateTicketIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**List&lt;TicketDTO&gt;**](TicketDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTicket**
> TicketDTO getTicket(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketResourceApi();
final int id = 789; // int | 

try {
    final response = api.getTicket(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketResourceApi->getTicket: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**TicketDTO**](TicketDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateTicket**
> TicketDTO partialUpdateTicket(id, ticketDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketResourceApi();
final int id = 789; // int | 
final TicketDTO ticketDTO = ; // TicketDTO | 

try {
    final response = api.partialUpdateTicket(id, ticketDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketResourceApi->partialUpdateTicket: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **ticketDTO** | [**TicketDTO**](TicketDTO.md)|  | 

### Return type

[**TicketDTO**](TicketDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateTicket**
> TicketDTO updateTicket(id, ticketDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getTicketResourceApi();
final int id = 789; // int | 
final TicketDTO ticketDTO = ; // TicketDTO | 

try {
    final response = api.updateTicket(id, ticketDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TicketResourceApi->updateTicket: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **ticketDTO** | [**TicketDTO**](TicketDTO.md)|  | 

### Return type

[**TicketDTO**](TicketDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

