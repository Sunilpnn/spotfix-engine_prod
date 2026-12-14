# openapi.api.TicketResourceApi

## Load the API package
```dart
import 'package:openapi/api.dart';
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
> int countTickets(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, descriptionPeriodContains, descriptionPeriodDoesNotContain, descriptionPeriodEquals, descriptionPeriodNotEquals, descriptionPeriodSpecified, descriptionPeriodIn, descriptionPeriodNotIn, wardNamePeriodContains, wardNamePeriodDoesNotContain, wardNamePeriodEquals, wardNamePeriodNotEquals, wardNamePeriodSpecified, wardNamePeriodIn, wardNamePeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, priorityPeriodEquals, priorityPeriodNotEquals, priorityPeriodSpecified, priorityPeriodIn, priorityPeriodNotIn, visibilityPeriodEquals, visibilityPeriodNotEquals, visibilityPeriodSpecified, visibilityPeriodIn, visibilityPeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, expectedResolutionDatePeriodGreaterThan, expectedResolutionDatePeriodLessThan, expectedResolutionDatePeriodGreaterThanOrEqual, expectedResolutionDatePeriodLessThanOrEqual, expectedResolutionDatePeriodEquals, expectedResolutionDatePeriodNotEquals, expectedResolutionDatePeriodSpecified, expectedResolutionDatePeriodIn, expectedResolutionDatePeriodNotIn, resolvedDatePeriodGreaterThan, resolvedDatePeriodLessThan, resolvedDatePeriodGreaterThanOrEqual, resolvedDatePeriodLessThanOrEqual, resolvedDatePeriodEquals, resolvedDatePeriodNotEquals, resolvedDatePeriodSpecified, resolvedDatePeriodIn, resolvedDatePeriodNotIn, aiDuplicatePeriodEquals, aiDuplicatePeriodNotEquals, aiDuplicatePeriodSpecified, aiDuplicatePeriodIn, aiDuplicatePeriodNotIn, duplicateScorePeriodGreaterThan, duplicateScorePeriodLessThan, duplicateScorePeriodGreaterThanOrEqual, duplicateScorePeriodLessThanOrEqual, duplicateScorePeriodEquals, duplicateScorePeriodNotEquals, duplicateScorePeriodSpecified, duplicateScorePeriodIn, duplicateScorePeriodNotIn, aiConfidencePeriodGreaterThan, aiConfidencePeriodLessThan, aiConfidencePeriodGreaterThanOrEqual, aiConfidencePeriodLessThanOrEqual, aiConfidencePeriodEquals, aiConfidencePeriodNotEquals, aiConfidencePeriodSpecified, aiConfidencePeriodIn, aiConfidencePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, reportedByIdPeriodGreaterThan, reportedByIdPeriodLessThan, reportedByIdPeriodGreaterThanOrEqual, reportedByIdPeriodLessThanOrEqual, reportedByIdPeriodEquals, reportedByIdPeriodNotEquals, reportedByIdPeriodSpecified, reportedByIdPeriodIn, reportedByIdPeriodNotIn, locationIdPeriodGreaterThan, locationIdPeriodLessThan, locationIdPeriodGreaterThanOrEqual, locationIdPeriodLessThanOrEqual, locationIdPeriodEquals, locationIdPeriodNotEquals, locationIdPeriodSpecified, locationIdPeriodIn, locationIdPeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, assignedDepartmentIdPeriodGreaterThan, assignedDepartmentIdPeriodLessThan, assignedDepartmentIdPeriodGreaterThanOrEqual, assignedDepartmentIdPeriodLessThanOrEqual, assignedDepartmentIdPeriodEquals, assignedDepartmentIdPeriodNotEquals, assignedDepartmentIdPeriodSpecified, assignedDepartmentIdPeriodIn, assignedDepartmentIdPeriodNotIn, duplicateTicketIdPeriodGreaterThan, duplicateTicketIdPeriodLessThan, duplicateTicketIdPeriodGreaterThanOrEqual, duplicateTicketIdPeriodLessThanOrEqual, duplicateTicketIdPeriodEquals, duplicateTicketIdPeriodNotEquals, duplicateTicketIdPeriodSpecified, duplicateTicketIdPeriodIn, duplicateTicketIdPeriodNotIn, latitude, longitude, radiusKm, distinct)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getTicketResourceApi();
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
final String descriptionPeriodContains = descriptionPeriodContains_example; // String | 
final String descriptionPeriodDoesNotContain = descriptionPeriodDoesNotContain_example; // String | 
final String descriptionPeriodEquals = descriptionPeriodEquals_example; // String | 
final String descriptionPeriodNotEquals = descriptionPeriodNotEquals_example; // String | 
final bool descriptionPeriodSpecified = true; // bool | 
final BuiltList<String> descriptionPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> descriptionPeriodNotIn = ; // BuiltList<String> | 
final String wardNamePeriodContains = wardNamePeriodContains_example; // String | 
final String wardNamePeriodDoesNotContain = wardNamePeriodDoesNotContain_example; // String | 
final String wardNamePeriodEquals = wardNamePeriodEquals_example; // String | 
final String wardNamePeriodNotEquals = wardNamePeriodNotEquals_example; // String | 
final bool wardNamePeriodSpecified = true; // bool | 
final BuiltList<String> wardNamePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> wardNamePeriodNotIn = ; // BuiltList<String> | 
final String statusPeriodEquals = statusPeriodEquals_example; // String | 
final String statusPeriodNotEquals = statusPeriodNotEquals_example; // String | 
final bool statusPeriodSpecified = true; // bool | 
final BuiltList<String> statusPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> statusPeriodNotIn = ; // BuiltList<String> | 
final String priorityPeriodEquals = priorityPeriodEquals_example; // String | 
final String priorityPeriodNotEquals = priorityPeriodNotEquals_example; // String | 
final bool priorityPeriodSpecified = true; // bool | 
final BuiltList<String> priorityPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> priorityPeriodNotIn = ; // BuiltList<String> | 
final String visibilityPeriodEquals = visibilityPeriodEquals_example; // String | 
final String visibilityPeriodNotEquals = visibilityPeriodNotEquals_example; // String | 
final bool visibilityPeriodSpecified = true; // bool | 
final BuiltList<String> visibilityPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> visibilityPeriodNotIn = ; // BuiltList<String> | 
final String categoryPeriodEquals = categoryPeriodEquals_example; // String | 
final String categoryPeriodNotEquals = categoryPeriodNotEquals_example; // String | 
final bool categoryPeriodSpecified = true; // bool | 
final BuiltList<String> categoryPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> categoryPeriodNotIn = ; // BuiltList<String> | 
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
final DateTime expectedResolutionDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool expectedResolutionDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> expectedResolutionDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> expectedResolutionDatePeriodNotIn = ; // BuiltList<DateTime> | 
final DateTime resolvedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool resolvedDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> resolvedDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> resolvedDatePeriodNotIn = ; // BuiltList<DateTime> | 
final bool aiDuplicatePeriodEquals = true; // bool | 
final bool aiDuplicatePeriodNotEquals = true; // bool | 
final bool aiDuplicatePeriodSpecified = true; // bool | 
final BuiltList<bool> aiDuplicatePeriodIn = ; // BuiltList<bool> | 
final BuiltList<bool> aiDuplicatePeriodNotIn = ; // BuiltList<bool> | 
final double duplicateScorePeriodGreaterThan = 1.2; // double | 
final double duplicateScorePeriodLessThan = 1.2; // double | 
final double duplicateScorePeriodGreaterThanOrEqual = 1.2; // double | 
final double duplicateScorePeriodLessThanOrEqual = 1.2; // double | 
final double duplicateScorePeriodEquals = 1.2; // double | 
final double duplicateScorePeriodNotEquals = 1.2; // double | 
final bool duplicateScorePeriodSpecified = true; // bool | 
final BuiltList<double> duplicateScorePeriodIn = ; // BuiltList<double> | 
final BuiltList<double> duplicateScorePeriodNotIn = ; // BuiltList<double> | 
final double aiConfidencePeriodGreaterThan = 1.2; // double | 
final double aiConfidencePeriodLessThan = 1.2; // double | 
final double aiConfidencePeriodGreaterThanOrEqual = 1.2; // double | 
final double aiConfidencePeriodLessThanOrEqual = 1.2; // double | 
final double aiConfidencePeriodEquals = 1.2; // double | 
final double aiConfidencePeriodNotEquals = 1.2; // double | 
final bool aiConfidencePeriodSpecified = true; // bool | 
final BuiltList<double> aiConfidencePeriodIn = ; // BuiltList<double> | 
final BuiltList<double> aiConfidencePeriodNotIn = ; // BuiltList<double> | 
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
final int reportedByIdPeriodGreaterThan = 789; // int | 
final int reportedByIdPeriodLessThan = 789; // int | 
final int reportedByIdPeriodGreaterThanOrEqual = 789; // int | 
final int reportedByIdPeriodLessThanOrEqual = 789; // int | 
final int reportedByIdPeriodEquals = 789; // int | 
final int reportedByIdPeriodNotEquals = 789; // int | 
final bool reportedByIdPeriodSpecified = true; // bool | 
final BuiltList<int> reportedByIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> reportedByIdPeriodNotIn = ; // BuiltList<int> | 
final int locationIdPeriodGreaterThan = 789; // int | 
final int locationIdPeriodLessThan = 789; // int | 
final int locationIdPeriodGreaterThanOrEqual = 789; // int | 
final int locationIdPeriodLessThanOrEqual = 789; // int | 
final int locationIdPeriodEquals = 789; // int | 
final int locationIdPeriodNotEquals = 789; // int | 
final bool locationIdPeriodSpecified = true; // bool | 
final BuiltList<int> locationIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> locationIdPeriodNotIn = ; // BuiltList<int> | 
final int wardIdPeriodGreaterThan = 789; // int | 
final int wardIdPeriodLessThan = 789; // int | 
final int wardIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardIdPeriodLessThanOrEqual = 789; // int | 
final int wardIdPeriodEquals = 789; // int | 
final int wardIdPeriodNotEquals = 789; // int | 
final bool wardIdPeriodSpecified = true; // bool | 
final BuiltList<int> wardIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> wardIdPeriodNotIn = ; // BuiltList<int> | 
final int assignedDepartmentIdPeriodGreaterThan = 789; // int | 
final int assignedDepartmentIdPeriodLessThan = 789; // int | 
final int assignedDepartmentIdPeriodGreaterThanOrEqual = 789; // int | 
final int assignedDepartmentIdPeriodLessThanOrEqual = 789; // int | 
final int assignedDepartmentIdPeriodEquals = 789; // int | 
final int assignedDepartmentIdPeriodNotEquals = 789; // int | 
final bool assignedDepartmentIdPeriodSpecified = true; // bool | 
final BuiltList<int> assignedDepartmentIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> assignedDepartmentIdPeriodNotIn = ; // BuiltList<int> | 
final int duplicateTicketIdPeriodGreaterThan = 789; // int | 
final int duplicateTicketIdPeriodLessThan = 789; // int | 
final int duplicateTicketIdPeriodGreaterThanOrEqual = 789; // int | 
final int duplicateTicketIdPeriodLessThanOrEqual = 789; // int | 
final int duplicateTicketIdPeriodEquals = 789; // int | 
final int duplicateTicketIdPeriodNotEquals = 789; // int | 
final bool duplicateTicketIdPeriodSpecified = true; // bool | 
final BuiltList<int> duplicateTicketIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> duplicateTicketIdPeriodNotIn = ; // BuiltList<int> | 
final double latitude = 1.2; // double | 
final double longitude = 1.2; // double | 
final double radiusKm = 1.2; // double | 
final bool distinct = true; // bool | 

try {
    final response = api.countTickets(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, descriptionPeriodContains, descriptionPeriodDoesNotContain, descriptionPeriodEquals, descriptionPeriodNotEquals, descriptionPeriodSpecified, descriptionPeriodIn, descriptionPeriodNotIn, wardNamePeriodContains, wardNamePeriodDoesNotContain, wardNamePeriodEquals, wardNamePeriodNotEquals, wardNamePeriodSpecified, wardNamePeriodIn, wardNamePeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, priorityPeriodEquals, priorityPeriodNotEquals, priorityPeriodSpecified, priorityPeriodIn, priorityPeriodNotIn, visibilityPeriodEquals, visibilityPeriodNotEquals, visibilityPeriodSpecified, visibilityPeriodIn, visibilityPeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, expectedResolutionDatePeriodGreaterThan, expectedResolutionDatePeriodLessThan, expectedResolutionDatePeriodGreaterThanOrEqual, expectedResolutionDatePeriodLessThanOrEqual, expectedResolutionDatePeriodEquals, expectedResolutionDatePeriodNotEquals, expectedResolutionDatePeriodSpecified, expectedResolutionDatePeriodIn, expectedResolutionDatePeriodNotIn, resolvedDatePeriodGreaterThan, resolvedDatePeriodLessThan, resolvedDatePeriodGreaterThanOrEqual, resolvedDatePeriodLessThanOrEqual, resolvedDatePeriodEquals, resolvedDatePeriodNotEquals, resolvedDatePeriodSpecified, resolvedDatePeriodIn, resolvedDatePeriodNotIn, aiDuplicatePeriodEquals, aiDuplicatePeriodNotEquals, aiDuplicatePeriodSpecified, aiDuplicatePeriodIn, aiDuplicatePeriodNotIn, duplicateScorePeriodGreaterThan, duplicateScorePeriodLessThan, duplicateScorePeriodGreaterThanOrEqual, duplicateScorePeriodLessThanOrEqual, duplicateScorePeriodEquals, duplicateScorePeriodNotEquals, duplicateScorePeriodSpecified, duplicateScorePeriodIn, duplicateScorePeriodNotIn, aiConfidencePeriodGreaterThan, aiConfidencePeriodLessThan, aiConfidencePeriodGreaterThanOrEqual, aiConfidencePeriodLessThanOrEqual, aiConfidencePeriodEquals, aiConfidencePeriodNotEquals, aiConfidencePeriodSpecified, aiConfidencePeriodIn, aiConfidencePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, reportedByIdPeriodGreaterThan, reportedByIdPeriodLessThan, reportedByIdPeriodGreaterThanOrEqual, reportedByIdPeriodLessThanOrEqual, reportedByIdPeriodEquals, reportedByIdPeriodNotEquals, reportedByIdPeriodSpecified, reportedByIdPeriodIn, reportedByIdPeriodNotIn, locationIdPeriodGreaterThan, locationIdPeriodLessThan, locationIdPeriodGreaterThanOrEqual, locationIdPeriodLessThanOrEqual, locationIdPeriodEquals, locationIdPeriodNotEquals, locationIdPeriodSpecified, locationIdPeriodIn, locationIdPeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, assignedDepartmentIdPeriodGreaterThan, assignedDepartmentIdPeriodLessThan, assignedDepartmentIdPeriodGreaterThanOrEqual, assignedDepartmentIdPeriodLessThanOrEqual, assignedDepartmentIdPeriodEquals, assignedDepartmentIdPeriodNotEquals, assignedDepartmentIdPeriodSpecified, assignedDepartmentIdPeriodIn, assignedDepartmentIdPeriodNotIn, duplicateTicketIdPeriodGreaterThan, duplicateTicketIdPeriodLessThan, duplicateTicketIdPeriodGreaterThanOrEqual, duplicateTicketIdPeriodLessThanOrEqual, duplicateTicketIdPeriodEquals, duplicateTicketIdPeriodNotEquals, duplicateTicketIdPeriodSpecified, duplicateTicketIdPeriodIn, duplicateTicketIdPeriodNotIn, latitude, longitude, radiusKm, distinct);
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
 **idPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **idPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **titlePeriodContains** | **String**|  | [optional] 
 **titlePeriodDoesNotContain** | **String**|  | [optional] 
 **titlePeriodEquals** | **String**|  | [optional] 
 **titlePeriodNotEquals** | **String**|  | [optional] 
 **titlePeriodSpecified** | **bool**|  | [optional] 
 **titlePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **titlePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **descriptionPeriodContains** | **String**|  | [optional] 
 **descriptionPeriodDoesNotContain** | **String**|  | [optional] 
 **descriptionPeriodEquals** | **String**|  | [optional] 
 **descriptionPeriodNotEquals** | **String**|  | [optional] 
 **descriptionPeriodSpecified** | **bool**|  | [optional] 
 **descriptionPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **descriptionPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **wardNamePeriodContains** | **String**|  | [optional] 
 **wardNamePeriodDoesNotContain** | **String**|  | [optional] 
 **wardNamePeriodEquals** | **String**|  | [optional] 
 **wardNamePeriodNotEquals** | **String**|  | [optional] 
 **wardNamePeriodSpecified** | **bool**|  | [optional] 
 **wardNamePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **wardNamePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **statusPeriodEquals** | **String**|  | [optional] 
 **statusPeriodNotEquals** | **String**|  | [optional] 
 **statusPeriodSpecified** | **bool**|  | [optional] 
 **statusPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **statusPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **priorityPeriodEquals** | **String**|  | [optional] 
 **priorityPeriodNotEquals** | **String**|  | [optional] 
 **priorityPeriodSpecified** | **bool**|  | [optional] 
 **priorityPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **priorityPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **visibilityPeriodEquals** | **String**|  | [optional] 
 **visibilityPeriodNotEquals** | **String**|  | [optional] 
 **visibilityPeriodSpecified** | **bool**|  | [optional] 
 **visibilityPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **visibilityPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodEquals** | **String**|  | [optional] 
 **categoryPeriodNotEquals** | **String**|  | [optional] 
 **categoryPeriodSpecified** | **bool**|  | [optional] 
 **categoryPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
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
 **expectedResolutionDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodLessThan** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodEquals** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodSpecified** | **bool**|  | [optional] 
 **expectedResolutionDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expectedResolutionDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **resolvedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **resolvedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **resolvedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **resolvedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **resolvedDatePeriodEquals** | **DateTime**|  | [optional] 
 **resolvedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **resolvedDatePeriodSpecified** | **bool**|  | [optional] 
 **resolvedDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **resolvedDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **aiDuplicatePeriodEquals** | **bool**|  | [optional] 
 **aiDuplicatePeriodNotEquals** | **bool**|  | [optional] 
 **aiDuplicatePeriodSpecified** | **bool**|  | [optional] 
 **aiDuplicatePeriodIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **aiDuplicatePeriodNotIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **duplicateScorePeriodGreaterThan** | **double**|  | [optional] 
 **duplicateScorePeriodLessThan** | **double**|  | [optional] 
 **duplicateScorePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **duplicateScorePeriodLessThanOrEqual** | **double**|  | [optional] 
 **duplicateScorePeriodEquals** | **double**|  | [optional] 
 **duplicateScorePeriodNotEquals** | **double**|  | [optional] 
 **duplicateScorePeriodSpecified** | **bool**|  | [optional] 
 **duplicateScorePeriodIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **duplicateScorePeriodNotIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **aiConfidencePeriodGreaterThan** | **double**|  | [optional] 
 **aiConfidencePeriodLessThan** | **double**|  | [optional] 
 **aiConfidencePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **aiConfidencePeriodLessThanOrEqual** | **double**|  | [optional] 
 **aiConfidencePeriodEquals** | **double**|  | [optional] 
 **aiConfidencePeriodNotEquals** | **double**|  | [optional] 
 **aiConfidencePeriodSpecified** | **bool**|  | [optional] 
 **aiConfidencePeriodIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **aiConfidencePeriodNotIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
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
 **reportedByIdPeriodGreaterThan** | **int**|  | [optional] 
 **reportedByIdPeriodLessThan** | **int**|  | [optional] 
 **reportedByIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **reportedByIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **reportedByIdPeriodEquals** | **int**|  | [optional] 
 **reportedByIdPeriodNotEquals** | **int**|  | [optional] 
 **reportedByIdPeriodSpecified** | **bool**|  | [optional] 
 **reportedByIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **reportedByIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **locationIdPeriodGreaterThan** | **int**|  | [optional] 
 **locationIdPeriodLessThan** | **int**|  | [optional] 
 **locationIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **locationIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **locationIdPeriodEquals** | **int**|  | [optional] 
 **locationIdPeriodNotEquals** | **int**|  | [optional] 
 **locationIdPeriodSpecified** | **bool**|  | [optional] 
 **locationIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **locationIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardIdPeriodLessThan** | **int**|  | [optional] 
 **wardIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodEquals** | **int**|  | [optional] 
 **wardIdPeriodNotEquals** | **int**|  | [optional] 
 **wardIdPeriodSpecified** | **bool**|  | [optional] 
 **wardIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **assignedDepartmentIdPeriodGreaterThan** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodLessThan** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodEquals** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodNotEquals** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodSpecified** | **bool**|  | [optional] 
 **assignedDepartmentIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **assignedDepartmentIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **duplicateTicketIdPeriodGreaterThan** | **int**|  | [optional] 
 **duplicateTicketIdPeriodLessThan** | **int**|  | [optional] 
 **duplicateTicketIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **duplicateTicketIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **duplicateTicketIdPeriodEquals** | **int**|  | [optional] 
 **duplicateTicketIdPeriodNotEquals** | **int**|  | [optional] 
 **duplicateTicketIdPeriodSpecified** | **bool**|  | [optional] 
 **duplicateTicketIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **duplicateTicketIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **latitude** | **double**|  | [optional] 
 **longitude** | **double**|  | [optional] 
 **radiusKm** | **double**|  | [optional] 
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
import 'package:openapi/api.dart';

final api = Openapi().getTicketResourceApi();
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
import 'package:openapi/api.dart';

final api = Openapi().getTicketResourceApi();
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
> BuiltList<TicketDTO> getAllTickets(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, descriptionPeriodContains, descriptionPeriodDoesNotContain, descriptionPeriodEquals, descriptionPeriodNotEquals, descriptionPeriodSpecified, descriptionPeriodIn, descriptionPeriodNotIn, wardNamePeriodContains, wardNamePeriodDoesNotContain, wardNamePeriodEquals, wardNamePeriodNotEquals, wardNamePeriodSpecified, wardNamePeriodIn, wardNamePeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, priorityPeriodEquals, priorityPeriodNotEquals, priorityPeriodSpecified, priorityPeriodIn, priorityPeriodNotIn, visibilityPeriodEquals, visibilityPeriodNotEquals, visibilityPeriodSpecified, visibilityPeriodIn, visibilityPeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, expectedResolutionDatePeriodGreaterThan, expectedResolutionDatePeriodLessThan, expectedResolutionDatePeriodGreaterThanOrEqual, expectedResolutionDatePeriodLessThanOrEqual, expectedResolutionDatePeriodEquals, expectedResolutionDatePeriodNotEquals, expectedResolutionDatePeriodSpecified, expectedResolutionDatePeriodIn, expectedResolutionDatePeriodNotIn, resolvedDatePeriodGreaterThan, resolvedDatePeriodLessThan, resolvedDatePeriodGreaterThanOrEqual, resolvedDatePeriodLessThanOrEqual, resolvedDatePeriodEquals, resolvedDatePeriodNotEquals, resolvedDatePeriodSpecified, resolvedDatePeriodIn, resolvedDatePeriodNotIn, aiDuplicatePeriodEquals, aiDuplicatePeriodNotEquals, aiDuplicatePeriodSpecified, aiDuplicatePeriodIn, aiDuplicatePeriodNotIn, duplicateScorePeriodGreaterThan, duplicateScorePeriodLessThan, duplicateScorePeriodGreaterThanOrEqual, duplicateScorePeriodLessThanOrEqual, duplicateScorePeriodEquals, duplicateScorePeriodNotEquals, duplicateScorePeriodSpecified, duplicateScorePeriodIn, duplicateScorePeriodNotIn, aiConfidencePeriodGreaterThan, aiConfidencePeriodLessThan, aiConfidencePeriodGreaterThanOrEqual, aiConfidencePeriodLessThanOrEqual, aiConfidencePeriodEquals, aiConfidencePeriodNotEquals, aiConfidencePeriodSpecified, aiConfidencePeriodIn, aiConfidencePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, reportedByIdPeriodGreaterThan, reportedByIdPeriodLessThan, reportedByIdPeriodGreaterThanOrEqual, reportedByIdPeriodLessThanOrEqual, reportedByIdPeriodEquals, reportedByIdPeriodNotEquals, reportedByIdPeriodSpecified, reportedByIdPeriodIn, reportedByIdPeriodNotIn, locationIdPeriodGreaterThan, locationIdPeriodLessThan, locationIdPeriodGreaterThanOrEqual, locationIdPeriodLessThanOrEqual, locationIdPeriodEquals, locationIdPeriodNotEquals, locationIdPeriodSpecified, locationIdPeriodIn, locationIdPeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, assignedDepartmentIdPeriodGreaterThan, assignedDepartmentIdPeriodLessThan, assignedDepartmentIdPeriodGreaterThanOrEqual, assignedDepartmentIdPeriodLessThanOrEqual, assignedDepartmentIdPeriodEquals, assignedDepartmentIdPeriodNotEquals, assignedDepartmentIdPeriodSpecified, assignedDepartmentIdPeriodIn, assignedDepartmentIdPeriodNotIn, duplicateTicketIdPeriodGreaterThan, duplicateTicketIdPeriodLessThan, duplicateTicketIdPeriodGreaterThanOrEqual, duplicateTicketIdPeriodLessThanOrEqual, duplicateTicketIdPeriodEquals, duplicateTicketIdPeriodNotEquals, duplicateTicketIdPeriodSpecified, duplicateTicketIdPeriodIn, duplicateTicketIdPeriodNotIn, latitude, longitude, radiusKm, distinct, page, size, sort)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getTicketResourceApi();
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
final String descriptionPeriodContains = descriptionPeriodContains_example; // String | 
final String descriptionPeriodDoesNotContain = descriptionPeriodDoesNotContain_example; // String | 
final String descriptionPeriodEquals = descriptionPeriodEquals_example; // String | 
final String descriptionPeriodNotEquals = descriptionPeriodNotEquals_example; // String | 
final bool descriptionPeriodSpecified = true; // bool | 
final BuiltList<String> descriptionPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> descriptionPeriodNotIn = ; // BuiltList<String> | 
final String wardNamePeriodContains = wardNamePeriodContains_example; // String | 
final String wardNamePeriodDoesNotContain = wardNamePeriodDoesNotContain_example; // String | 
final String wardNamePeriodEquals = wardNamePeriodEquals_example; // String | 
final String wardNamePeriodNotEquals = wardNamePeriodNotEquals_example; // String | 
final bool wardNamePeriodSpecified = true; // bool | 
final BuiltList<String> wardNamePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> wardNamePeriodNotIn = ; // BuiltList<String> | 
final String statusPeriodEquals = statusPeriodEquals_example; // String | 
final String statusPeriodNotEquals = statusPeriodNotEquals_example; // String | 
final bool statusPeriodSpecified = true; // bool | 
final BuiltList<String> statusPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> statusPeriodNotIn = ; // BuiltList<String> | 
final String priorityPeriodEquals = priorityPeriodEquals_example; // String | 
final String priorityPeriodNotEquals = priorityPeriodNotEquals_example; // String | 
final bool priorityPeriodSpecified = true; // bool | 
final BuiltList<String> priorityPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> priorityPeriodNotIn = ; // BuiltList<String> | 
final String visibilityPeriodEquals = visibilityPeriodEquals_example; // String | 
final String visibilityPeriodNotEquals = visibilityPeriodNotEquals_example; // String | 
final bool visibilityPeriodSpecified = true; // bool | 
final BuiltList<String> visibilityPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> visibilityPeriodNotIn = ; // BuiltList<String> | 
final String categoryPeriodEquals = categoryPeriodEquals_example; // String | 
final String categoryPeriodNotEquals = categoryPeriodNotEquals_example; // String | 
final bool categoryPeriodSpecified = true; // bool | 
final BuiltList<String> categoryPeriodIn = ; // BuiltList<String> | 
final BuiltList<String> categoryPeriodNotIn = ; // BuiltList<String> | 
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
final DateTime expectedResolutionDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedResolutionDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool expectedResolutionDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> expectedResolutionDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> expectedResolutionDatePeriodNotIn = ; // BuiltList<DateTime> | 
final DateTime resolvedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime resolvedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool resolvedDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> resolvedDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> resolvedDatePeriodNotIn = ; // BuiltList<DateTime> | 
final bool aiDuplicatePeriodEquals = true; // bool | 
final bool aiDuplicatePeriodNotEquals = true; // bool | 
final bool aiDuplicatePeriodSpecified = true; // bool | 
final BuiltList<bool> aiDuplicatePeriodIn = ; // BuiltList<bool> | 
final BuiltList<bool> aiDuplicatePeriodNotIn = ; // BuiltList<bool> | 
final double duplicateScorePeriodGreaterThan = 1.2; // double | 
final double duplicateScorePeriodLessThan = 1.2; // double | 
final double duplicateScorePeriodGreaterThanOrEqual = 1.2; // double | 
final double duplicateScorePeriodLessThanOrEqual = 1.2; // double | 
final double duplicateScorePeriodEquals = 1.2; // double | 
final double duplicateScorePeriodNotEquals = 1.2; // double | 
final bool duplicateScorePeriodSpecified = true; // bool | 
final BuiltList<double> duplicateScorePeriodIn = ; // BuiltList<double> | 
final BuiltList<double> duplicateScorePeriodNotIn = ; // BuiltList<double> | 
final double aiConfidencePeriodGreaterThan = 1.2; // double | 
final double aiConfidencePeriodLessThan = 1.2; // double | 
final double aiConfidencePeriodGreaterThanOrEqual = 1.2; // double | 
final double aiConfidencePeriodLessThanOrEqual = 1.2; // double | 
final double aiConfidencePeriodEquals = 1.2; // double | 
final double aiConfidencePeriodNotEquals = 1.2; // double | 
final bool aiConfidencePeriodSpecified = true; // bool | 
final BuiltList<double> aiConfidencePeriodIn = ; // BuiltList<double> | 
final BuiltList<double> aiConfidencePeriodNotIn = ; // BuiltList<double> | 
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
final int reportedByIdPeriodGreaterThan = 789; // int | 
final int reportedByIdPeriodLessThan = 789; // int | 
final int reportedByIdPeriodGreaterThanOrEqual = 789; // int | 
final int reportedByIdPeriodLessThanOrEqual = 789; // int | 
final int reportedByIdPeriodEquals = 789; // int | 
final int reportedByIdPeriodNotEquals = 789; // int | 
final bool reportedByIdPeriodSpecified = true; // bool | 
final BuiltList<int> reportedByIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> reportedByIdPeriodNotIn = ; // BuiltList<int> | 
final int locationIdPeriodGreaterThan = 789; // int | 
final int locationIdPeriodLessThan = 789; // int | 
final int locationIdPeriodGreaterThanOrEqual = 789; // int | 
final int locationIdPeriodLessThanOrEqual = 789; // int | 
final int locationIdPeriodEquals = 789; // int | 
final int locationIdPeriodNotEquals = 789; // int | 
final bool locationIdPeriodSpecified = true; // bool | 
final BuiltList<int> locationIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> locationIdPeriodNotIn = ; // BuiltList<int> | 
final int wardIdPeriodGreaterThan = 789; // int | 
final int wardIdPeriodLessThan = 789; // int | 
final int wardIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardIdPeriodLessThanOrEqual = 789; // int | 
final int wardIdPeriodEquals = 789; // int | 
final int wardIdPeriodNotEquals = 789; // int | 
final bool wardIdPeriodSpecified = true; // bool | 
final BuiltList<int> wardIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> wardIdPeriodNotIn = ; // BuiltList<int> | 
final int assignedDepartmentIdPeriodGreaterThan = 789; // int | 
final int assignedDepartmentIdPeriodLessThan = 789; // int | 
final int assignedDepartmentIdPeriodGreaterThanOrEqual = 789; // int | 
final int assignedDepartmentIdPeriodLessThanOrEqual = 789; // int | 
final int assignedDepartmentIdPeriodEquals = 789; // int | 
final int assignedDepartmentIdPeriodNotEquals = 789; // int | 
final bool assignedDepartmentIdPeriodSpecified = true; // bool | 
final BuiltList<int> assignedDepartmentIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> assignedDepartmentIdPeriodNotIn = ; // BuiltList<int> | 
final int duplicateTicketIdPeriodGreaterThan = 789; // int | 
final int duplicateTicketIdPeriodLessThan = 789; // int | 
final int duplicateTicketIdPeriodGreaterThanOrEqual = 789; // int | 
final int duplicateTicketIdPeriodLessThanOrEqual = 789; // int | 
final int duplicateTicketIdPeriodEquals = 789; // int | 
final int duplicateTicketIdPeriodNotEquals = 789; // int | 
final bool duplicateTicketIdPeriodSpecified = true; // bool | 
final BuiltList<int> duplicateTicketIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> duplicateTicketIdPeriodNotIn = ; // BuiltList<int> | 
final double latitude = 1.2; // double | 
final double longitude = 1.2; // double | 
final double radiusKm = 1.2; // double | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final BuiltList<String> sort = ; // BuiltList<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllTickets(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, descriptionPeriodContains, descriptionPeriodDoesNotContain, descriptionPeriodEquals, descriptionPeriodNotEquals, descriptionPeriodSpecified, descriptionPeriodIn, descriptionPeriodNotIn, wardNamePeriodContains, wardNamePeriodDoesNotContain, wardNamePeriodEquals, wardNamePeriodNotEquals, wardNamePeriodSpecified, wardNamePeriodIn, wardNamePeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, priorityPeriodEquals, priorityPeriodNotEquals, priorityPeriodSpecified, priorityPeriodIn, priorityPeriodNotIn, visibilityPeriodEquals, visibilityPeriodNotEquals, visibilityPeriodSpecified, visibilityPeriodIn, visibilityPeriodNotIn, categoryPeriodEquals, categoryPeriodNotEquals, categoryPeriodSpecified, categoryPeriodIn, categoryPeriodNotIn, createdDatePeriodGreaterThan, createdDatePeriodLessThan, createdDatePeriodGreaterThanOrEqual, createdDatePeriodLessThanOrEqual, createdDatePeriodEquals, createdDatePeriodNotEquals, createdDatePeriodSpecified, createdDatePeriodIn, createdDatePeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, expectedResolutionDatePeriodGreaterThan, expectedResolutionDatePeriodLessThan, expectedResolutionDatePeriodGreaterThanOrEqual, expectedResolutionDatePeriodLessThanOrEqual, expectedResolutionDatePeriodEquals, expectedResolutionDatePeriodNotEquals, expectedResolutionDatePeriodSpecified, expectedResolutionDatePeriodIn, expectedResolutionDatePeriodNotIn, resolvedDatePeriodGreaterThan, resolvedDatePeriodLessThan, resolvedDatePeriodGreaterThanOrEqual, resolvedDatePeriodLessThanOrEqual, resolvedDatePeriodEquals, resolvedDatePeriodNotEquals, resolvedDatePeriodSpecified, resolvedDatePeriodIn, resolvedDatePeriodNotIn, aiDuplicatePeriodEquals, aiDuplicatePeriodNotEquals, aiDuplicatePeriodSpecified, aiDuplicatePeriodIn, aiDuplicatePeriodNotIn, duplicateScorePeriodGreaterThan, duplicateScorePeriodLessThan, duplicateScorePeriodGreaterThanOrEqual, duplicateScorePeriodLessThanOrEqual, duplicateScorePeriodEquals, duplicateScorePeriodNotEquals, duplicateScorePeriodSpecified, duplicateScorePeriodIn, duplicateScorePeriodNotIn, aiConfidencePeriodGreaterThan, aiConfidencePeriodLessThan, aiConfidencePeriodGreaterThanOrEqual, aiConfidencePeriodLessThanOrEqual, aiConfidencePeriodEquals, aiConfidencePeriodNotEquals, aiConfidencePeriodSpecified, aiConfidencePeriodIn, aiConfidencePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, reportedByIdPeriodGreaterThan, reportedByIdPeriodLessThan, reportedByIdPeriodGreaterThanOrEqual, reportedByIdPeriodLessThanOrEqual, reportedByIdPeriodEquals, reportedByIdPeriodNotEquals, reportedByIdPeriodSpecified, reportedByIdPeriodIn, reportedByIdPeriodNotIn, locationIdPeriodGreaterThan, locationIdPeriodLessThan, locationIdPeriodGreaterThanOrEqual, locationIdPeriodLessThanOrEqual, locationIdPeriodEquals, locationIdPeriodNotEquals, locationIdPeriodSpecified, locationIdPeriodIn, locationIdPeriodNotIn, wardIdPeriodGreaterThan, wardIdPeriodLessThan, wardIdPeriodGreaterThanOrEqual, wardIdPeriodLessThanOrEqual, wardIdPeriodEquals, wardIdPeriodNotEquals, wardIdPeriodSpecified, wardIdPeriodIn, wardIdPeriodNotIn, assignedDepartmentIdPeriodGreaterThan, assignedDepartmentIdPeriodLessThan, assignedDepartmentIdPeriodGreaterThanOrEqual, assignedDepartmentIdPeriodLessThanOrEqual, assignedDepartmentIdPeriodEquals, assignedDepartmentIdPeriodNotEquals, assignedDepartmentIdPeriodSpecified, assignedDepartmentIdPeriodIn, assignedDepartmentIdPeriodNotIn, duplicateTicketIdPeriodGreaterThan, duplicateTicketIdPeriodLessThan, duplicateTicketIdPeriodGreaterThanOrEqual, duplicateTicketIdPeriodLessThanOrEqual, duplicateTicketIdPeriodEquals, duplicateTicketIdPeriodNotEquals, duplicateTicketIdPeriodSpecified, duplicateTicketIdPeriodIn, duplicateTicketIdPeriodNotIn, latitude, longitude, radiusKm, distinct, page, size, sort);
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
 **idPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **idPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **titlePeriodContains** | **String**|  | [optional] 
 **titlePeriodDoesNotContain** | **String**|  | [optional] 
 **titlePeriodEquals** | **String**|  | [optional] 
 **titlePeriodNotEquals** | **String**|  | [optional] 
 **titlePeriodSpecified** | **bool**|  | [optional] 
 **titlePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **titlePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **descriptionPeriodContains** | **String**|  | [optional] 
 **descriptionPeriodDoesNotContain** | **String**|  | [optional] 
 **descriptionPeriodEquals** | **String**|  | [optional] 
 **descriptionPeriodNotEquals** | **String**|  | [optional] 
 **descriptionPeriodSpecified** | **bool**|  | [optional] 
 **descriptionPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **descriptionPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **wardNamePeriodContains** | **String**|  | [optional] 
 **wardNamePeriodDoesNotContain** | **String**|  | [optional] 
 **wardNamePeriodEquals** | **String**|  | [optional] 
 **wardNamePeriodNotEquals** | **String**|  | [optional] 
 **wardNamePeriodSpecified** | **bool**|  | [optional] 
 **wardNamePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **wardNamePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **statusPeriodEquals** | **String**|  | [optional] 
 **statusPeriodNotEquals** | **String**|  | [optional] 
 **statusPeriodSpecified** | **bool**|  | [optional] 
 **statusPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **statusPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **priorityPeriodEquals** | **String**|  | [optional] 
 **priorityPeriodNotEquals** | **String**|  | [optional] 
 **priorityPeriodSpecified** | **bool**|  | [optional] 
 **priorityPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **priorityPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **visibilityPeriodEquals** | **String**|  | [optional] 
 **visibilityPeriodNotEquals** | **String**|  | [optional] 
 **visibilityPeriodSpecified** | **bool**|  | [optional] 
 **visibilityPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **visibilityPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodEquals** | **String**|  | [optional] 
 **categoryPeriodNotEquals** | **String**|  | [optional] 
 **categoryPeriodSpecified** | **bool**|  | [optional] 
 **categoryPeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **categoryPeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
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
 **expectedResolutionDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodLessThan** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodEquals** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **expectedResolutionDatePeriodSpecified** | **bool**|  | [optional] 
 **expectedResolutionDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expectedResolutionDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **resolvedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **resolvedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **resolvedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **resolvedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **resolvedDatePeriodEquals** | **DateTime**|  | [optional] 
 **resolvedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **resolvedDatePeriodSpecified** | **bool**|  | [optional] 
 **resolvedDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **resolvedDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **aiDuplicatePeriodEquals** | **bool**|  | [optional] 
 **aiDuplicatePeriodNotEquals** | **bool**|  | [optional] 
 **aiDuplicatePeriodSpecified** | **bool**|  | [optional] 
 **aiDuplicatePeriodIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **aiDuplicatePeriodNotIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **duplicateScorePeriodGreaterThan** | **double**|  | [optional] 
 **duplicateScorePeriodLessThan** | **double**|  | [optional] 
 **duplicateScorePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **duplicateScorePeriodLessThanOrEqual** | **double**|  | [optional] 
 **duplicateScorePeriodEquals** | **double**|  | [optional] 
 **duplicateScorePeriodNotEquals** | **double**|  | [optional] 
 **duplicateScorePeriodSpecified** | **bool**|  | [optional] 
 **duplicateScorePeriodIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **duplicateScorePeriodNotIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **aiConfidencePeriodGreaterThan** | **double**|  | [optional] 
 **aiConfidencePeriodLessThan** | **double**|  | [optional] 
 **aiConfidencePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **aiConfidencePeriodLessThanOrEqual** | **double**|  | [optional] 
 **aiConfidencePeriodEquals** | **double**|  | [optional] 
 **aiConfidencePeriodNotEquals** | **double**|  | [optional] 
 **aiConfidencePeriodSpecified** | **bool**|  | [optional] 
 **aiConfidencePeriodIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **aiConfidencePeriodNotIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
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
 **reportedByIdPeriodGreaterThan** | **int**|  | [optional] 
 **reportedByIdPeriodLessThan** | **int**|  | [optional] 
 **reportedByIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **reportedByIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **reportedByIdPeriodEquals** | **int**|  | [optional] 
 **reportedByIdPeriodNotEquals** | **int**|  | [optional] 
 **reportedByIdPeriodSpecified** | **bool**|  | [optional] 
 **reportedByIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **reportedByIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **locationIdPeriodGreaterThan** | **int**|  | [optional] 
 **locationIdPeriodLessThan** | **int**|  | [optional] 
 **locationIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **locationIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **locationIdPeriodEquals** | **int**|  | [optional] 
 **locationIdPeriodNotEquals** | **int**|  | [optional] 
 **locationIdPeriodSpecified** | **bool**|  | [optional] 
 **locationIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **locationIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardIdPeriodLessThan** | **int**|  | [optional] 
 **wardIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardIdPeriodEquals** | **int**|  | [optional] 
 **wardIdPeriodNotEquals** | **int**|  | [optional] 
 **wardIdPeriodSpecified** | **bool**|  | [optional] 
 **wardIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **wardIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **assignedDepartmentIdPeriodGreaterThan** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodLessThan** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodEquals** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodNotEquals** | **int**|  | [optional] 
 **assignedDepartmentIdPeriodSpecified** | **bool**|  | [optional] 
 **assignedDepartmentIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **assignedDepartmentIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **duplicateTicketIdPeriodGreaterThan** | **int**|  | [optional] 
 **duplicateTicketIdPeriodLessThan** | **int**|  | [optional] 
 **duplicateTicketIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **duplicateTicketIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **duplicateTicketIdPeriodEquals** | **int**|  | [optional] 
 **duplicateTicketIdPeriodNotEquals** | **int**|  | [optional] 
 **duplicateTicketIdPeriodSpecified** | **bool**|  | [optional] 
 **duplicateTicketIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **duplicateTicketIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **latitude** | **double**|  | [optional] 
 **longitude** | **double**|  | [optional] 
 **radiusKm** | **double**|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**BuiltList&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**BuiltList&lt;TicketDTO&gt;**](TicketDTO.md)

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
import 'package:openapi/api.dart';

final api = Openapi().getTicketResourceApi();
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
import 'package:openapi/api.dart';

final api = Openapi().getTicketResourceApi();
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
import 'package:openapi/api.dart';

final api = Openapi().getTicketResourceApi();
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

