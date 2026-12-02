# spotfix_api.api.WorkPlanResourceApi

## Load the API package
```dart
import 'package:spotfix_api/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countWorkPlans**](WorkPlanResourceApi.md#countworkplans) | **GET** /api/work-plans/count | 
[**createWorkPlan**](WorkPlanResourceApi.md#createworkplan) | **POST** /api/work-plans | 
[**deleteWorkPlan**](WorkPlanResourceApi.md#deleteworkplan) | **DELETE** /api/work-plans/{id} | 
[**getAllWorkPlans**](WorkPlanResourceApi.md#getallworkplans) | **GET** /api/work-plans | 
[**getWorkPlan**](WorkPlanResourceApi.md#getworkplan) | **GET** /api/work-plans/{id} | 
[**partialUpdateWorkPlan**](WorkPlanResourceApi.md#partialupdateworkplan) | **PATCH** /api/work-plans/{id} | 
[**updateWorkPlan**](WorkPlanResourceApi.md#updateworkplan) | **PUT** /api/work-plans/{id} | 


# **countWorkPlans**
> int countWorkPlans(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, estimatedCostPeriodGreaterThan, estimatedCostPeriodLessThan, estimatedCostPeriodGreaterThanOrEqual, estimatedCostPeriodLessThanOrEqual, estimatedCostPeriodEquals, estimatedCostPeriodNotEquals, estimatedCostPeriodSpecified, estimatedCostPeriodIn, estimatedCostPeriodNotIn, startedDatePeriodGreaterThan, startedDatePeriodLessThan, startedDatePeriodGreaterThanOrEqual, startedDatePeriodLessThanOrEqual, startedDatePeriodEquals, startedDatePeriodNotEquals, startedDatePeriodSpecified, startedDatePeriodIn, startedDatePeriodNotIn, expectedCompletionDatePeriodGreaterThan, expectedCompletionDatePeriodLessThan, expectedCompletionDatePeriodGreaterThanOrEqual, expectedCompletionDatePeriodLessThanOrEqual, expectedCompletionDatePeriodEquals, expectedCompletionDatePeriodNotEquals, expectedCompletionDatePeriodSpecified, expectedCompletionDatePeriodIn, expectedCompletionDatePeriodNotIn, actualCompletionDatePeriodGreaterThan, actualCompletionDatePeriodLessThan, actualCompletionDatePeriodGreaterThanOrEqual, actualCompletionDatePeriodLessThanOrEqual, actualCompletionDatePeriodEquals, actualCompletionDatePeriodNotEquals, actualCompletionDatePeriodSpecified, actualCompletionDatePeriodIn, actualCompletionDatePeriodNotIn, completionPercentagePeriodGreaterThan, completionPercentagePeriodLessThan, completionPercentagePeriodGreaterThanOrEqual, completionPercentagePeriodLessThanOrEqual, completionPercentagePeriodEquals, completionPercentagePeriodNotEquals, completionPercentagePeriodSpecified, completionPercentagePeriodIn, completionPercentagePeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, wardProposalIdPeriodGreaterThan, wardProposalIdPeriodLessThan, wardProposalIdPeriodGreaterThanOrEqual, wardProposalIdPeriodLessThanOrEqual, wardProposalIdPeriodEquals, wardProposalIdPeriodNotEquals, wardProposalIdPeriodSpecified, wardProposalIdPeriodIn, wardProposalIdPeriodNotIn, departmentIdPeriodGreaterThan, departmentIdPeriodLessThan, departmentIdPeriodGreaterThanOrEqual, departmentIdPeriodLessThanOrEqual, departmentIdPeriodEquals, departmentIdPeriodNotEquals, departmentIdPeriodSpecified, departmentIdPeriodIn, departmentIdPeriodNotIn, wardBudgetAllocationIdPeriodGreaterThan, wardBudgetAllocationIdPeriodLessThan, wardBudgetAllocationIdPeriodGreaterThanOrEqual, wardBudgetAllocationIdPeriodLessThanOrEqual, wardBudgetAllocationIdPeriodEquals, wardBudgetAllocationIdPeriodNotEquals, wardBudgetAllocationIdPeriodSpecified, wardBudgetAllocationIdPeriodIn, wardBudgetAllocationIdPeriodNotIn, distinct)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWorkPlanResourceApi();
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
final num estimatedCostPeriodGreaterThan = 8.14; // num | 
final num estimatedCostPeriodLessThan = 8.14; // num | 
final num estimatedCostPeriodGreaterThanOrEqual = 8.14; // num | 
final num estimatedCostPeriodLessThanOrEqual = 8.14; // num | 
final num estimatedCostPeriodEquals = 8.14; // num | 
final num estimatedCostPeriodNotEquals = 8.14; // num | 
final bool estimatedCostPeriodSpecified = true; // bool | 
final List<num> estimatedCostPeriodIn = ; // List<num> | 
final List<num> estimatedCostPeriodNotIn = ; // List<num> | 
final DateTime startedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime startedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime startedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime startedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime startedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime startedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool startedDatePeriodSpecified = true; // bool | 
final List<DateTime> startedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> startedDatePeriodNotIn = ; // List<DateTime> | 
final DateTime expectedCompletionDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedCompletionDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedCompletionDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedCompletionDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedCompletionDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedCompletionDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool expectedCompletionDatePeriodSpecified = true; // bool | 
final List<DateTime> expectedCompletionDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> expectedCompletionDatePeriodNotIn = ; // List<DateTime> | 
final DateTime actualCompletionDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime actualCompletionDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime actualCompletionDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime actualCompletionDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime actualCompletionDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime actualCompletionDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool actualCompletionDatePeriodSpecified = true; // bool | 
final List<DateTime> actualCompletionDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> actualCompletionDatePeriodNotIn = ; // List<DateTime> | 
final int completionPercentagePeriodGreaterThan = 56; // int | 
final int completionPercentagePeriodLessThan = 56; // int | 
final int completionPercentagePeriodGreaterThanOrEqual = 56; // int | 
final int completionPercentagePeriodLessThanOrEqual = 56; // int | 
final int completionPercentagePeriodEquals = 56; // int | 
final int completionPercentagePeriodNotEquals = 56; // int | 
final bool completionPercentagePeriodSpecified = true; // bool | 
final List<int> completionPercentagePeriodIn = ; // List<int> | 
final List<int> completionPercentagePeriodNotIn = ; // List<int> | 
final String statusPeriodEquals = statusPeriodEquals_example; // String | 
final String statusPeriodNotEquals = statusPeriodNotEquals_example; // String | 
final bool statusPeriodSpecified = true; // bool | 
final List<String> statusPeriodIn = ; // List<String> | 
final List<String> statusPeriodNotIn = ; // List<String> | 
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
final int ticketIdPeriodGreaterThan = 789; // int | 
final int ticketIdPeriodLessThan = 789; // int | 
final int ticketIdPeriodGreaterThanOrEqual = 789; // int | 
final int ticketIdPeriodLessThanOrEqual = 789; // int | 
final int ticketIdPeriodEquals = 789; // int | 
final int ticketIdPeriodNotEquals = 789; // int | 
final bool ticketIdPeriodSpecified = true; // bool | 
final List<int> ticketIdPeriodIn = ; // List<int> | 
final List<int> ticketIdPeriodNotIn = ; // List<int> | 
final int wardProposalIdPeriodGreaterThan = 789; // int | 
final int wardProposalIdPeriodLessThan = 789; // int | 
final int wardProposalIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardProposalIdPeriodLessThanOrEqual = 789; // int | 
final int wardProposalIdPeriodEquals = 789; // int | 
final int wardProposalIdPeriodNotEquals = 789; // int | 
final bool wardProposalIdPeriodSpecified = true; // bool | 
final List<int> wardProposalIdPeriodIn = ; // List<int> | 
final List<int> wardProposalIdPeriodNotIn = ; // List<int> | 
final int departmentIdPeriodGreaterThan = 789; // int | 
final int departmentIdPeriodLessThan = 789; // int | 
final int departmentIdPeriodGreaterThanOrEqual = 789; // int | 
final int departmentIdPeriodLessThanOrEqual = 789; // int | 
final int departmentIdPeriodEquals = 789; // int | 
final int departmentIdPeriodNotEquals = 789; // int | 
final bool departmentIdPeriodSpecified = true; // bool | 
final List<int> departmentIdPeriodIn = ; // List<int> | 
final List<int> departmentIdPeriodNotIn = ; // List<int> | 
final int wardBudgetAllocationIdPeriodGreaterThan = 789; // int | 
final int wardBudgetAllocationIdPeriodLessThan = 789; // int | 
final int wardBudgetAllocationIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardBudgetAllocationIdPeriodLessThanOrEqual = 789; // int | 
final int wardBudgetAllocationIdPeriodEquals = 789; // int | 
final int wardBudgetAllocationIdPeriodNotEquals = 789; // int | 
final bool wardBudgetAllocationIdPeriodSpecified = true; // bool | 
final List<int> wardBudgetAllocationIdPeriodIn = ; // List<int> | 
final List<int> wardBudgetAllocationIdPeriodNotIn = ; // List<int> | 
final bool distinct = true; // bool | 

try {
    final response = api.countWorkPlans(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, estimatedCostPeriodGreaterThan, estimatedCostPeriodLessThan, estimatedCostPeriodGreaterThanOrEqual, estimatedCostPeriodLessThanOrEqual, estimatedCostPeriodEquals, estimatedCostPeriodNotEquals, estimatedCostPeriodSpecified, estimatedCostPeriodIn, estimatedCostPeriodNotIn, startedDatePeriodGreaterThan, startedDatePeriodLessThan, startedDatePeriodGreaterThanOrEqual, startedDatePeriodLessThanOrEqual, startedDatePeriodEquals, startedDatePeriodNotEquals, startedDatePeriodSpecified, startedDatePeriodIn, startedDatePeriodNotIn, expectedCompletionDatePeriodGreaterThan, expectedCompletionDatePeriodLessThan, expectedCompletionDatePeriodGreaterThanOrEqual, expectedCompletionDatePeriodLessThanOrEqual, expectedCompletionDatePeriodEquals, expectedCompletionDatePeriodNotEquals, expectedCompletionDatePeriodSpecified, expectedCompletionDatePeriodIn, expectedCompletionDatePeriodNotIn, actualCompletionDatePeriodGreaterThan, actualCompletionDatePeriodLessThan, actualCompletionDatePeriodGreaterThanOrEqual, actualCompletionDatePeriodLessThanOrEqual, actualCompletionDatePeriodEquals, actualCompletionDatePeriodNotEquals, actualCompletionDatePeriodSpecified, actualCompletionDatePeriodIn, actualCompletionDatePeriodNotIn, completionPercentagePeriodGreaterThan, completionPercentagePeriodLessThan, completionPercentagePeriodGreaterThanOrEqual, completionPercentagePeriodLessThanOrEqual, completionPercentagePeriodEquals, completionPercentagePeriodNotEquals, completionPercentagePeriodSpecified, completionPercentagePeriodIn, completionPercentagePeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, wardProposalIdPeriodGreaterThan, wardProposalIdPeriodLessThan, wardProposalIdPeriodGreaterThanOrEqual, wardProposalIdPeriodLessThanOrEqual, wardProposalIdPeriodEquals, wardProposalIdPeriodNotEquals, wardProposalIdPeriodSpecified, wardProposalIdPeriodIn, wardProposalIdPeriodNotIn, departmentIdPeriodGreaterThan, departmentIdPeriodLessThan, departmentIdPeriodGreaterThanOrEqual, departmentIdPeriodLessThanOrEqual, departmentIdPeriodEquals, departmentIdPeriodNotEquals, departmentIdPeriodSpecified, departmentIdPeriodIn, departmentIdPeriodNotIn, wardBudgetAllocationIdPeriodGreaterThan, wardBudgetAllocationIdPeriodLessThan, wardBudgetAllocationIdPeriodGreaterThanOrEqual, wardBudgetAllocationIdPeriodLessThanOrEqual, wardBudgetAllocationIdPeriodEquals, wardBudgetAllocationIdPeriodNotEquals, wardBudgetAllocationIdPeriodSpecified, wardBudgetAllocationIdPeriodIn, wardBudgetAllocationIdPeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WorkPlanResourceApi->countWorkPlans: $e\n');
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
 **estimatedCostPeriodGreaterThan** | **num**|  | [optional] 
 **estimatedCostPeriodLessThan** | **num**|  | [optional] 
 **estimatedCostPeriodGreaterThanOrEqual** | **num**|  | [optional] 
 **estimatedCostPeriodLessThanOrEqual** | **num**|  | [optional] 
 **estimatedCostPeriodEquals** | **num**|  | [optional] 
 **estimatedCostPeriodNotEquals** | **num**|  | [optional] 
 **estimatedCostPeriodSpecified** | **bool**|  | [optional] 
 **estimatedCostPeriodIn** | [**List&lt;num&gt;**](num.md)|  | [optional] 
 **estimatedCostPeriodNotIn** | [**List&lt;num&gt;**](num.md)|  | [optional] 
 **startedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **startedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **startedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **startedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **startedDatePeriodEquals** | **DateTime**|  | [optional] 
 **startedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **startedDatePeriodSpecified** | **bool**|  | [optional] 
 **startedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **startedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expectedCompletionDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **expectedCompletionDatePeriodLessThan** | **DateTime**|  | [optional] 
 **expectedCompletionDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **expectedCompletionDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **expectedCompletionDatePeriodEquals** | **DateTime**|  | [optional] 
 **expectedCompletionDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **expectedCompletionDatePeriodSpecified** | **bool**|  | [optional] 
 **expectedCompletionDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expectedCompletionDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **actualCompletionDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **actualCompletionDatePeriodLessThan** | **DateTime**|  | [optional] 
 **actualCompletionDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **actualCompletionDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **actualCompletionDatePeriodEquals** | **DateTime**|  | [optional] 
 **actualCompletionDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **actualCompletionDatePeriodSpecified** | **bool**|  | [optional] 
 **actualCompletionDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **actualCompletionDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **completionPercentagePeriodGreaterThan** | **int**|  | [optional] 
 **completionPercentagePeriodLessThan** | **int**|  | [optional] 
 **completionPercentagePeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **completionPercentagePeriodLessThanOrEqual** | **int**|  | [optional] 
 **completionPercentagePeriodEquals** | **int**|  | [optional] 
 **completionPercentagePeriodNotEquals** | **int**|  | [optional] 
 **completionPercentagePeriodSpecified** | **bool**|  | [optional] 
 **completionPercentagePeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **completionPercentagePeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **statusPeriodEquals** | **String**|  | [optional] 
 **statusPeriodNotEquals** | **String**|  | [optional] 
 **statusPeriodSpecified** | **bool**|  | [optional] 
 **statusPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **statusPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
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
 **ticketIdPeriodGreaterThan** | **int**|  | [optional] 
 **ticketIdPeriodLessThan** | **int**|  | [optional] 
 **ticketIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodEquals** | **int**|  | [optional] 
 **ticketIdPeriodNotEquals** | **int**|  | [optional] 
 **ticketIdPeriodSpecified** | **bool**|  | [optional] 
 **ticketIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **ticketIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardProposalIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardProposalIdPeriodLessThan** | **int**|  | [optional] 
 **wardProposalIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardProposalIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardProposalIdPeriodEquals** | **int**|  | [optional] 
 **wardProposalIdPeriodNotEquals** | **int**|  | [optional] 
 **wardProposalIdPeriodSpecified** | **bool**|  | [optional] 
 **wardProposalIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardProposalIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **departmentIdPeriodGreaterThan** | **int**|  | [optional] 
 **departmentIdPeriodLessThan** | **int**|  | [optional] 
 **departmentIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **departmentIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **departmentIdPeriodEquals** | **int**|  | [optional] 
 **departmentIdPeriodNotEquals** | **int**|  | [optional] 
 **departmentIdPeriodSpecified** | **bool**|  | [optional] 
 **departmentIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **departmentIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardBudgetAllocationIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardBudgetAllocationIdPeriodLessThan** | **int**|  | [optional] 
 **wardBudgetAllocationIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardBudgetAllocationIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardBudgetAllocationIdPeriodEquals** | **int**|  | [optional] 
 **wardBudgetAllocationIdPeriodNotEquals** | **int**|  | [optional] 
 **wardBudgetAllocationIdPeriodSpecified** | **bool**|  | [optional] 
 **wardBudgetAllocationIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardBudgetAllocationIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 

### Return type

**int**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createWorkPlan**
> WorkPlanDTO createWorkPlan(workPlanDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWorkPlanResourceApi();
final WorkPlanDTO workPlanDTO = ; // WorkPlanDTO | 

try {
    final response = api.createWorkPlan(workPlanDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WorkPlanResourceApi->createWorkPlan: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **workPlanDTO** | [**WorkPlanDTO**](WorkPlanDTO.md)|  | 

### Return type

[**WorkPlanDTO**](WorkPlanDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteWorkPlan**
> deleteWorkPlan(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWorkPlanResourceApi();
final int id = 789; // int | 

try {
    api.deleteWorkPlan(id);
} on DioException catch (e) {
    print('Exception when calling WorkPlanResourceApi->deleteWorkPlan: $e\n');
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

# **getAllWorkPlans**
> List<WorkPlanDTO> getAllWorkPlans(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, estimatedCostPeriodGreaterThan, estimatedCostPeriodLessThan, estimatedCostPeriodGreaterThanOrEqual, estimatedCostPeriodLessThanOrEqual, estimatedCostPeriodEquals, estimatedCostPeriodNotEquals, estimatedCostPeriodSpecified, estimatedCostPeriodIn, estimatedCostPeriodNotIn, startedDatePeriodGreaterThan, startedDatePeriodLessThan, startedDatePeriodGreaterThanOrEqual, startedDatePeriodLessThanOrEqual, startedDatePeriodEquals, startedDatePeriodNotEquals, startedDatePeriodSpecified, startedDatePeriodIn, startedDatePeriodNotIn, expectedCompletionDatePeriodGreaterThan, expectedCompletionDatePeriodLessThan, expectedCompletionDatePeriodGreaterThanOrEqual, expectedCompletionDatePeriodLessThanOrEqual, expectedCompletionDatePeriodEquals, expectedCompletionDatePeriodNotEquals, expectedCompletionDatePeriodSpecified, expectedCompletionDatePeriodIn, expectedCompletionDatePeriodNotIn, actualCompletionDatePeriodGreaterThan, actualCompletionDatePeriodLessThan, actualCompletionDatePeriodGreaterThanOrEqual, actualCompletionDatePeriodLessThanOrEqual, actualCompletionDatePeriodEquals, actualCompletionDatePeriodNotEquals, actualCompletionDatePeriodSpecified, actualCompletionDatePeriodIn, actualCompletionDatePeriodNotIn, completionPercentagePeriodGreaterThan, completionPercentagePeriodLessThan, completionPercentagePeriodGreaterThanOrEqual, completionPercentagePeriodLessThanOrEqual, completionPercentagePeriodEquals, completionPercentagePeriodNotEquals, completionPercentagePeriodSpecified, completionPercentagePeriodIn, completionPercentagePeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, wardProposalIdPeriodGreaterThan, wardProposalIdPeriodLessThan, wardProposalIdPeriodGreaterThanOrEqual, wardProposalIdPeriodLessThanOrEqual, wardProposalIdPeriodEquals, wardProposalIdPeriodNotEquals, wardProposalIdPeriodSpecified, wardProposalIdPeriodIn, wardProposalIdPeriodNotIn, departmentIdPeriodGreaterThan, departmentIdPeriodLessThan, departmentIdPeriodGreaterThanOrEqual, departmentIdPeriodLessThanOrEqual, departmentIdPeriodEquals, departmentIdPeriodNotEquals, departmentIdPeriodSpecified, departmentIdPeriodIn, departmentIdPeriodNotIn, wardBudgetAllocationIdPeriodGreaterThan, wardBudgetAllocationIdPeriodLessThan, wardBudgetAllocationIdPeriodGreaterThanOrEqual, wardBudgetAllocationIdPeriodLessThanOrEqual, wardBudgetAllocationIdPeriodEquals, wardBudgetAllocationIdPeriodNotEquals, wardBudgetAllocationIdPeriodSpecified, wardBudgetAllocationIdPeriodIn, wardBudgetAllocationIdPeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWorkPlanResourceApi();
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
final num estimatedCostPeriodGreaterThan = 8.14; // num | 
final num estimatedCostPeriodLessThan = 8.14; // num | 
final num estimatedCostPeriodGreaterThanOrEqual = 8.14; // num | 
final num estimatedCostPeriodLessThanOrEqual = 8.14; // num | 
final num estimatedCostPeriodEquals = 8.14; // num | 
final num estimatedCostPeriodNotEquals = 8.14; // num | 
final bool estimatedCostPeriodSpecified = true; // bool | 
final List<num> estimatedCostPeriodIn = ; // List<num> | 
final List<num> estimatedCostPeriodNotIn = ; // List<num> | 
final DateTime startedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime startedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime startedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime startedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime startedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime startedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool startedDatePeriodSpecified = true; // bool | 
final List<DateTime> startedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> startedDatePeriodNotIn = ; // List<DateTime> | 
final DateTime expectedCompletionDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedCompletionDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedCompletionDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedCompletionDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedCompletionDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime expectedCompletionDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool expectedCompletionDatePeriodSpecified = true; // bool | 
final List<DateTime> expectedCompletionDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> expectedCompletionDatePeriodNotIn = ; // List<DateTime> | 
final DateTime actualCompletionDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime actualCompletionDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime actualCompletionDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime actualCompletionDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime actualCompletionDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime actualCompletionDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool actualCompletionDatePeriodSpecified = true; // bool | 
final List<DateTime> actualCompletionDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> actualCompletionDatePeriodNotIn = ; // List<DateTime> | 
final int completionPercentagePeriodGreaterThan = 56; // int | 
final int completionPercentagePeriodLessThan = 56; // int | 
final int completionPercentagePeriodGreaterThanOrEqual = 56; // int | 
final int completionPercentagePeriodLessThanOrEqual = 56; // int | 
final int completionPercentagePeriodEquals = 56; // int | 
final int completionPercentagePeriodNotEquals = 56; // int | 
final bool completionPercentagePeriodSpecified = true; // bool | 
final List<int> completionPercentagePeriodIn = ; // List<int> | 
final List<int> completionPercentagePeriodNotIn = ; // List<int> | 
final String statusPeriodEquals = statusPeriodEquals_example; // String | 
final String statusPeriodNotEquals = statusPeriodNotEquals_example; // String | 
final bool statusPeriodSpecified = true; // bool | 
final List<String> statusPeriodIn = ; // List<String> | 
final List<String> statusPeriodNotIn = ; // List<String> | 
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
final int ticketIdPeriodGreaterThan = 789; // int | 
final int ticketIdPeriodLessThan = 789; // int | 
final int ticketIdPeriodGreaterThanOrEqual = 789; // int | 
final int ticketIdPeriodLessThanOrEqual = 789; // int | 
final int ticketIdPeriodEquals = 789; // int | 
final int ticketIdPeriodNotEquals = 789; // int | 
final bool ticketIdPeriodSpecified = true; // bool | 
final List<int> ticketIdPeriodIn = ; // List<int> | 
final List<int> ticketIdPeriodNotIn = ; // List<int> | 
final int wardProposalIdPeriodGreaterThan = 789; // int | 
final int wardProposalIdPeriodLessThan = 789; // int | 
final int wardProposalIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardProposalIdPeriodLessThanOrEqual = 789; // int | 
final int wardProposalIdPeriodEquals = 789; // int | 
final int wardProposalIdPeriodNotEquals = 789; // int | 
final bool wardProposalIdPeriodSpecified = true; // bool | 
final List<int> wardProposalIdPeriodIn = ; // List<int> | 
final List<int> wardProposalIdPeriodNotIn = ; // List<int> | 
final int departmentIdPeriodGreaterThan = 789; // int | 
final int departmentIdPeriodLessThan = 789; // int | 
final int departmentIdPeriodGreaterThanOrEqual = 789; // int | 
final int departmentIdPeriodLessThanOrEqual = 789; // int | 
final int departmentIdPeriodEquals = 789; // int | 
final int departmentIdPeriodNotEquals = 789; // int | 
final bool departmentIdPeriodSpecified = true; // bool | 
final List<int> departmentIdPeriodIn = ; // List<int> | 
final List<int> departmentIdPeriodNotIn = ; // List<int> | 
final int wardBudgetAllocationIdPeriodGreaterThan = 789; // int | 
final int wardBudgetAllocationIdPeriodLessThan = 789; // int | 
final int wardBudgetAllocationIdPeriodGreaterThanOrEqual = 789; // int | 
final int wardBudgetAllocationIdPeriodLessThanOrEqual = 789; // int | 
final int wardBudgetAllocationIdPeriodEquals = 789; // int | 
final int wardBudgetAllocationIdPeriodNotEquals = 789; // int | 
final bool wardBudgetAllocationIdPeriodSpecified = true; // bool | 
final List<int> wardBudgetAllocationIdPeriodIn = ; // List<int> | 
final List<int> wardBudgetAllocationIdPeriodNotIn = ; // List<int> | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllWorkPlans(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, titlePeriodContains, titlePeriodDoesNotContain, titlePeriodEquals, titlePeriodNotEquals, titlePeriodSpecified, titlePeriodIn, titlePeriodNotIn, estimatedCostPeriodGreaterThan, estimatedCostPeriodLessThan, estimatedCostPeriodGreaterThanOrEqual, estimatedCostPeriodLessThanOrEqual, estimatedCostPeriodEquals, estimatedCostPeriodNotEquals, estimatedCostPeriodSpecified, estimatedCostPeriodIn, estimatedCostPeriodNotIn, startedDatePeriodGreaterThan, startedDatePeriodLessThan, startedDatePeriodGreaterThanOrEqual, startedDatePeriodLessThanOrEqual, startedDatePeriodEquals, startedDatePeriodNotEquals, startedDatePeriodSpecified, startedDatePeriodIn, startedDatePeriodNotIn, expectedCompletionDatePeriodGreaterThan, expectedCompletionDatePeriodLessThan, expectedCompletionDatePeriodGreaterThanOrEqual, expectedCompletionDatePeriodLessThanOrEqual, expectedCompletionDatePeriodEquals, expectedCompletionDatePeriodNotEquals, expectedCompletionDatePeriodSpecified, expectedCompletionDatePeriodIn, expectedCompletionDatePeriodNotIn, actualCompletionDatePeriodGreaterThan, actualCompletionDatePeriodLessThan, actualCompletionDatePeriodGreaterThanOrEqual, actualCompletionDatePeriodLessThanOrEqual, actualCompletionDatePeriodEquals, actualCompletionDatePeriodNotEquals, actualCompletionDatePeriodSpecified, actualCompletionDatePeriodIn, actualCompletionDatePeriodNotIn, completionPercentagePeriodGreaterThan, completionPercentagePeriodLessThan, completionPercentagePeriodGreaterThanOrEqual, completionPercentagePeriodLessThanOrEqual, completionPercentagePeriodEquals, completionPercentagePeriodNotEquals, completionPercentagePeriodSpecified, completionPercentagePeriodIn, completionPercentagePeriodNotIn, statusPeriodEquals, statusPeriodNotEquals, statusPeriodSpecified, statusPeriodIn, statusPeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, wardProposalIdPeriodGreaterThan, wardProposalIdPeriodLessThan, wardProposalIdPeriodGreaterThanOrEqual, wardProposalIdPeriodLessThanOrEqual, wardProposalIdPeriodEquals, wardProposalIdPeriodNotEquals, wardProposalIdPeriodSpecified, wardProposalIdPeriodIn, wardProposalIdPeriodNotIn, departmentIdPeriodGreaterThan, departmentIdPeriodLessThan, departmentIdPeriodGreaterThanOrEqual, departmentIdPeriodLessThanOrEqual, departmentIdPeriodEquals, departmentIdPeriodNotEquals, departmentIdPeriodSpecified, departmentIdPeriodIn, departmentIdPeriodNotIn, wardBudgetAllocationIdPeriodGreaterThan, wardBudgetAllocationIdPeriodLessThan, wardBudgetAllocationIdPeriodGreaterThanOrEqual, wardBudgetAllocationIdPeriodLessThanOrEqual, wardBudgetAllocationIdPeriodEquals, wardBudgetAllocationIdPeriodNotEquals, wardBudgetAllocationIdPeriodSpecified, wardBudgetAllocationIdPeriodIn, wardBudgetAllocationIdPeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WorkPlanResourceApi->getAllWorkPlans: $e\n');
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
 **estimatedCostPeriodGreaterThan** | **num**|  | [optional] 
 **estimatedCostPeriodLessThan** | **num**|  | [optional] 
 **estimatedCostPeriodGreaterThanOrEqual** | **num**|  | [optional] 
 **estimatedCostPeriodLessThanOrEqual** | **num**|  | [optional] 
 **estimatedCostPeriodEquals** | **num**|  | [optional] 
 **estimatedCostPeriodNotEquals** | **num**|  | [optional] 
 **estimatedCostPeriodSpecified** | **bool**|  | [optional] 
 **estimatedCostPeriodIn** | [**List&lt;num&gt;**](num.md)|  | [optional] 
 **estimatedCostPeriodNotIn** | [**List&lt;num&gt;**](num.md)|  | [optional] 
 **startedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **startedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **startedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **startedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **startedDatePeriodEquals** | **DateTime**|  | [optional] 
 **startedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **startedDatePeriodSpecified** | **bool**|  | [optional] 
 **startedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **startedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expectedCompletionDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **expectedCompletionDatePeriodLessThan** | **DateTime**|  | [optional] 
 **expectedCompletionDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **expectedCompletionDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **expectedCompletionDatePeriodEquals** | **DateTime**|  | [optional] 
 **expectedCompletionDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **expectedCompletionDatePeriodSpecified** | **bool**|  | [optional] 
 **expectedCompletionDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **expectedCompletionDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **actualCompletionDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **actualCompletionDatePeriodLessThan** | **DateTime**|  | [optional] 
 **actualCompletionDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **actualCompletionDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **actualCompletionDatePeriodEquals** | **DateTime**|  | [optional] 
 **actualCompletionDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **actualCompletionDatePeriodSpecified** | **bool**|  | [optional] 
 **actualCompletionDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **actualCompletionDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **completionPercentagePeriodGreaterThan** | **int**|  | [optional] 
 **completionPercentagePeriodLessThan** | **int**|  | [optional] 
 **completionPercentagePeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **completionPercentagePeriodLessThanOrEqual** | **int**|  | [optional] 
 **completionPercentagePeriodEquals** | **int**|  | [optional] 
 **completionPercentagePeriodNotEquals** | **int**|  | [optional] 
 **completionPercentagePeriodSpecified** | **bool**|  | [optional] 
 **completionPercentagePeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **completionPercentagePeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **statusPeriodEquals** | **String**|  | [optional] 
 **statusPeriodNotEquals** | **String**|  | [optional] 
 **statusPeriodSpecified** | **bool**|  | [optional] 
 **statusPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **statusPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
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
 **ticketIdPeriodGreaterThan** | **int**|  | [optional] 
 **ticketIdPeriodLessThan** | **int**|  | [optional] 
 **ticketIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **ticketIdPeriodEquals** | **int**|  | [optional] 
 **ticketIdPeriodNotEquals** | **int**|  | [optional] 
 **ticketIdPeriodSpecified** | **bool**|  | [optional] 
 **ticketIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **ticketIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardProposalIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardProposalIdPeriodLessThan** | **int**|  | [optional] 
 **wardProposalIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardProposalIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardProposalIdPeriodEquals** | **int**|  | [optional] 
 **wardProposalIdPeriodNotEquals** | **int**|  | [optional] 
 **wardProposalIdPeriodSpecified** | **bool**|  | [optional] 
 **wardProposalIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardProposalIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **departmentIdPeriodGreaterThan** | **int**|  | [optional] 
 **departmentIdPeriodLessThan** | **int**|  | [optional] 
 **departmentIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **departmentIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **departmentIdPeriodEquals** | **int**|  | [optional] 
 **departmentIdPeriodNotEquals** | **int**|  | [optional] 
 **departmentIdPeriodSpecified** | **bool**|  | [optional] 
 **departmentIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **departmentIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardBudgetAllocationIdPeriodGreaterThan** | **int**|  | [optional] 
 **wardBudgetAllocationIdPeriodLessThan** | **int**|  | [optional] 
 **wardBudgetAllocationIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **wardBudgetAllocationIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **wardBudgetAllocationIdPeriodEquals** | **int**|  | [optional] 
 **wardBudgetAllocationIdPeriodNotEquals** | **int**|  | [optional] 
 **wardBudgetAllocationIdPeriodSpecified** | **bool**|  | [optional] 
 **wardBudgetAllocationIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **wardBudgetAllocationIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**List&lt;WorkPlanDTO&gt;**](WorkPlanDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWorkPlan**
> WorkPlanDTO getWorkPlan(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWorkPlanResourceApi();
final int id = 789; // int | 

try {
    final response = api.getWorkPlan(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WorkPlanResourceApi->getWorkPlan: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**WorkPlanDTO**](WorkPlanDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateWorkPlan**
> WorkPlanDTO partialUpdateWorkPlan(id, workPlanDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWorkPlanResourceApi();
final int id = 789; // int | 
final WorkPlanDTO workPlanDTO = ; // WorkPlanDTO | 

try {
    final response = api.partialUpdateWorkPlan(id, workPlanDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WorkPlanResourceApi->partialUpdateWorkPlan: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **workPlanDTO** | [**WorkPlanDTO**](WorkPlanDTO.md)|  | 

### Return type

[**WorkPlanDTO**](WorkPlanDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWorkPlan**
> WorkPlanDTO updateWorkPlan(id, workPlanDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getWorkPlanResourceApi();
final int id = 789; // int | 
final WorkPlanDTO workPlanDTO = ; // WorkPlanDTO | 

try {
    final response = api.updateWorkPlan(id, workPlanDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling WorkPlanResourceApi->updateWorkPlan: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **workPlanDTO** | [**WorkPlanDTO**](WorkPlanDTO.md)|  | 

### Return type

[**WorkPlanDTO**](WorkPlanDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

