# spotfix_api.api.AttachmentResourceApi

## Load the API package
```dart
import 'package:spotfix_api/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countAttachments**](AttachmentResourceApi.md#countattachments) | **GET** /api/attachments/count | 
[**createAttachment**](AttachmentResourceApi.md#createattachment) | **POST** /api/attachments | 
[**deleteAttachment**](AttachmentResourceApi.md#deleteattachment) | **DELETE** /api/attachments/{id} | 
[**getAllAttachments**](AttachmentResourceApi.md#getallattachments) | **GET** /api/attachments | 
[**getAttachment**](AttachmentResourceApi.md#getattachment) | **GET** /api/attachments/{id} | 
[**partialUpdateAttachment**](AttachmentResourceApi.md#partialupdateattachment) | **PATCH** /api/attachments/{id} | 
[**updateAttachment**](AttachmentResourceApi.md#updateattachment) | **PUT** /api/attachments/{id} | 


# **countAttachments**
> int countAttachments(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, attachmentTypePeriodEquals, attachmentTypePeriodNotEquals, attachmentTypePeriodSpecified, attachmentTypePeriodIn, attachmentTypePeriodNotIn, fileNamePeriodContains, fileNamePeriodDoesNotContain, fileNamePeriodEquals, fileNamePeriodNotEquals, fileNamePeriodSpecified, fileNamePeriodIn, fileNamePeriodNotIn, filePathPeriodContains, filePathPeriodDoesNotContain, filePathPeriodEquals, filePathPeriodNotEquals, filePathPeriodSpecified, filePathPeriodIn, filePathPeriodNotIn, fileTypePeriodContains, fileTypePeriodDoesNotContain, fileTypePeriodEquals, fileTypePeriodNotEquals, fileTypePeriodSpecified, fileTypePeriodIn, fileTypePeriodNotIn, fileSizePeriodGreaterThan, fileSizePeriodLessThan, fileSizePeriodGreaterThanOrEqual, fileSizePeriodLessThanOrEqual, fileSizePeriodEquals, fileSizePeriodNotEquals, fileSizePeriodSpecified, fileSizePeriodIn, fileSizePeriodNotIn, checksumPeriodContains, checksumPeriodDoesNotContain, checksumPeriodEquals, checksumPeriodNotEquals, checksumPeriodSpecified, checksumPeriodIn, checksumPeriodNotIn, uploadedDatePeriodGreaterThan, uploadedDatePeriodLessThan, uploadedDatePeriodGreaterThanOrEqual, uploadedDatePeriodLessThanOrEqual, uploadedDatePeriodEquals, uploadedDatePeriodNotEquals, uploadedDatePeriodSpecified, uploadedDatePeriodIn, uploadedDatePeriodNotIn, durationSecondsPeriodGreaterThan, durationSecondsPeriodLessThan, durationSecondsPeriodGreaterThanOrEqual, durationSecondsPeriodLessThanOrEqual, durationSecondsPeriodEquals, durationSecondsPeriodNotEquals, durationSecondsPeriodSpecified, durationSecondsPeriodIn, durationSecondsPeriodNotIn, languagePeriodContains, languagePeriodDoesNotContain, languagePeriodEquals, languagePeriodNotEquals, languagePeriodSpecified, languagePeriodIn, languagePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, wardProposalIdPeriodGreaterThan, wardProposalIdPeriodLessThan, wardProposalIdPeriodGreaterThanOrEqual, wardProposalIdPeriodLessThanOrEqual, wardProposalIdPeriodEquals, wardProposalIdPeriodNotEquals, wardProposalIdPeriodSpecified, wardProposalIdPeriodIn, wardProposalIdPeriodNotIn, milestoneAuditIdPeriodGreaterThan, milestoneAuditIdPeriodLessThan, milestoneAuditIdPeriodGreaterThanOrEqual, milestoneAuditIdPeriodLessThanOrEqual, milestoneAuditIdPeriodEquals, milestoneAuditIdPeriodNotEquals, milestoneAuditIdPeriodSpecified, milestoneAuditIdPeriodIn, milestoneAuditIdPeriodNotIn, uploadedByIdPeriodGreaterThan, uploadedByIdPeriodLessThan, uploadedByIdPeriodGreaterThanOrEqual, uploadedByIdPeriodLessThanOrEqual, uploadedByIdPeriodEquals, uploadedByIdPeriodNotEquals, uploadedByIdPeriodSpecified, uploadedByIdPeriodIn, uploadedByIdPeriodNotIn, distinct)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getAttachmentResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final List<int> idPeriodIn = ; // List<int> | 
final List<int> idPeriodNotIn = ; // List<int> | 
final String attachmentTypePeriodEquals = attachmentTypePeriodEquals_example; // String | 
final String attachmentTypePeriodNotEquals = attachmentTypePeriodNotEquals_example; // String | 
final bool attachmentTypePeriodSpecified = true; // bool | 
final List<String> attachmentTypePeriodIn = ; // List<String> | 
final List<String> attachmentTypePeriodNotIn = ; // List<String> | 
final String fileNamePeriodContains = fileNamePeriodContains_example; // String | 
final String fileNamePeriodDoesNotContain = fileNamePeriodDoesNotContain_example; // String | 
final String fileNamePeriodEquals = fileNamePeriodEquals_example; // String | 
final String fileNamePeriodNotEquals = fileNamePeriodNotEquals_example; // String | 
final bool fileNamePeriodSpecified = true; // bool | 
final List<String> fileNamePeriodIn = ; // List<String> | 
final List<String> fileNamePeriodNotIn = ; // List<String> | 
final String filePathPeriodContains = filePathPeriodContains_example; // String | 
final String filePathPeriodDoesNotContain = filePathPeriodDoesNotContain_example; // String | 
final String filePathPeriodEquals = filePathPeriodEquals_example; // String | 
final String filePathPeriodNotEquals = filePathPeriodNotEquals_example; // String | 
final bool filePathPeriodSpecified = true; // bool | 
final List<String> filePathPeriodIn = ; // List<String> | 
final List<String> filePathPeriodNotIn = ; // List<String> | 
final String fileTypePeriodContains = fileTypePeriodContains_example; // String | 
final String fileTypePeriodDoesNotContain = fileTypePeriodDoesNotContain_example; // String | 
final String fileTypePeriodEquals = fileTypePeriodEquals_example; // String | 
final String fileTypePeriodNotEquals = fileTypePeriodNotEquals_example; // String | 
final bool fileTypePeriodSpecified = true; // bool | 
final List<String> fileTypePeriodIn = ; // List<String> | 
final List<String> fileTypePeriodNotIn = ; // List<String> | 
final int fileSizePeriodGreaterThan = 789; // int | 
final int fileSizePeriodLessThan = 789; // int | 
final int fileSizePeriodGreaterThanOrEqual = 789; // int | 
final int fileSizePeriodLessThanOrEqual = 789; // int | 
final int fileSizePeriodEquals = 789; // int | 
final int fileSizePeriodNotEquals = 789; // int | 
final bool fileSizePeriodSpecified = true; // bool | 
final List<int> fileSizePeriodIn = ; // List<int> | 
final List<int> fileSizePeriodNotIn = ; // List<int> | 
final String checksumPeriodContains = checksumPeriodContains_example; // String | 
final String checksumPeriodDoesNotContain = checksumPeriodDoesNotContain_example; // String | 
final String checksumPeriodEquals = checksumPeriodEquals_example; // String | 
final String checksumPeriodNotEquals = checksumPeriodNotEquals_example; // String | 
final bool checksumPeriodSpecified = true; // bool | 
final List<String> checksumPeriodIn = ; // List<String> | 
final List<String> checksumPeriodNotIn = ; // List<String> | 
final DateTime uploadedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime uploadedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime uploadedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime uploadedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime uploadedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime uploadedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool uploadedDatePeriodSpecified = true; // bool | 
final List<DateTime> uploadedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> uploadedDatePeriodNotIn = ; // List<DateTime> | 
final int durationSecondsPeriodGreaterThan = 56; // int | 
final int durationSecondsPeriodLessThan = 56; // int | 
final int durationSecondsPeriodGreaterThanOrEqual = 56; // int | 
final int durationSecondsPeriodLessThanOrEqual = 56; // int | 
final int durationSecondsPeriodEquals = 56; // int | 
final int durationSecondsPeriodNotEquals = 56; // int | 
final bool durationSecondsPeriodSpecified = true; // bool | 
final List<int> durationSecondsPeriodIn = ; // List<int> | 
final List<int> durationSecondsPeriodNotIn = ; // List<int> | 
final String languagePeriodContains = languagePeriodContains_example; // String | 
final String languagePeriodDoesNotContain = languagePeriodDoesNotContain_example; // String | 
final String languagePeriodEquals = languagePeriodEquals_example; // String | 
final String languagePeriodNotEquals = languagePeriodNotEquals_example; // String | 
final bool languagePeriodSpecified = true; // bool | 
final List<String> languagePeriodIn = ; // List<String> | 
final List<String> languagePeriodNotIn = ; // List<String> | 
final bool deletedPeriodEquals = true; // bool | 
final bool deletedPeriodNotEquals = true; // bool | 
final bool deletedPeriodSpecified = true; // bool | 
final List<bool> deletedPeriodIn = ; // List<bool> | 
final List<bool> deletedPeriodNotIn = ; // List<bool> | 
final DateTime updatedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool updatedDatePeriodSpecified = true; // bool | 
final List<DateTime> updatedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> updatedDatePeriodNotIn = ; // List<DateTime> | 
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
final int milestoneAuditIdPeriodGreaterThan = 789; // int | 
final int milestoneAuditIdPeriodLessThan = 789; // int | 
final int milestoneAuditIdPeriodGreaterThanOrEqual = 789; // int | 
final int milestoneAuditIdPeriodLessThanOrEqual = 789; // int | 
final int milestoneAuditIdPeriodEquals = 789; // int | 
final int milestoneAuditIdPeriodNotEquals = 789; // int | 
final bool milestoneAuditIdPeriodSpecified = true; // bool | 
final List<int> milestoneAuditIdPeriodIn = ; // List<int> | 
final List<int> milestoneAuditIdPeriodNotIn = ; // List<int> | 
final int uploadedByIdPeriodGreaterThan = 789; // int | 
final int uploadedByIdPeriodLessThan = 789; // int | 
final int uploadedByIdPeriodGreaterThanOrEqual = 789; // int | 
final int uploadedByIdPeriodLessThanOrEqual = 789; // int | 
final int uploadedByIdPeriodEquals = 789; // int | 
final int uploadedByIdPeriodNotEquals = 789; // int | 
final bool uploadedByIdPeriodSpecified = true; // bool | 
final List<int> uploadedByIdPeriodIn = ; // List<int> | 
final List<int> uploadedByIdPeriodNotIn = ; // List<int> | 
final bool distinct = true; // bool | 

try {
    final response = api.countAttachments(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, attachmentTypePeriodEquals, attachmentTypePeriodNotEquals, attachmentTypePeriodSpecified, attachmentTypePeriodIn, attachmentTypePeriodNotIn, fileNamePeriodContains, fileNamePeriodDoesNotContain, fileNamePeriodEquals, fileNamePeriodNotEquals, fileNamePeriodSpecified, fileNamePeriodIn, fileNamePeriodNotIn, filePathPeriodContains, filePathPeriodDoesNotContain, filePathPeriodEquals, filePathPeriodNotEquals, filePathPeriodSpecified, filePathPeriodIn, filePathPeriodNotIn, fileTypePeriodContains, fileTypePeriodDoesNotContain, fileTypePeriodEquals, fileTypePeriodNotEquals, fileTypePeriodSpecified, fileTypePeriodIn, fileTypePeriodNotIn, fileSizePeriodGreaterThan, fileSizePeriodLessThan, fileSizePeriodGreaterThanOrEqual, fileSizePeriodLessThanOrEqual, fileSizePeriodEquals, fileSizePeriodNotEquals, fileSizePeriodSpecified, fileSizePeriodIn, fileSizePeriodNotIn, checksumPeriodContains, checksumPeriodDoesNotContain, checksumPeriodEquals, checksumPeriodNotEquals, checksumPeriodSpecified, checksumPeriodIn, checksumPeriodNotIn, uploadedDatePeriodGreaterThan, uploadedDatePeriodLessThan, uploadedDatePeriodGreaterThanOrEqual, uploadedDatePeriodLessThanOrEqual, uploadedDatePeriodEquals, uploadedDatePeriodNotEquals, uploadedDatePeriodSpecified, uploadedDatePeriodIn, uploadedDatePeriodNotIn, durationSecondsPeriodGreaterThan, durationSecondsPeriodLessThan, durationSecondsPeriodGreaterThanOrEqual, durationSecondsPeriodLessThanOrEqual, durationSecondsPeriodEquals, durationSecondsPeriodNotEquals, durationSecondsPeriodSpecified, durationSecondsPeriodIn, durationSecondsPeriodNotIn, languagePeriodContains, languagePeriodDoesNotContain, languagePeriodEquals, languagePeriodNotEquals, languagePeriodSpecified, languagePeriodIn, languagePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, wardProposalIdPeriodGreaterThan, wardProposalIdPeriodLessThan, wardProposalIdPeriodGreaterThanOrEqual, wardProposalIdPeriodLessThanOrEqual, wardProposalIdPeriodEquals, wardProposalIdPeriodNotEquals, wardProposalIdPeriodSpecified, wardProposalIdPeriodIn, wardProposalIdPeriodNotIn, milestoneAuditIdPeriodGreaterThan, milestoneAuditIdPeriodLessThan, milestoneAuditIdPeriodGreaterThanOrEqual, milestoneAuditIdPeriodLessThanOrEqual, milestoneAuditIdPeriodEquals, milestoneAuditIdPeriodNotEquals, milestoneAuditIdPeriodSpecified, milestoneAuditIdPeriodIn, milestoneAuditIdPeriodNotIn, uploadedByIdPeriodGreaterThan, uploadedByIdPeriodLessThan, uploadedByIdPeriodGreaterThanOrEqual, uploadedByIdPeriodLessThanOrEqual, uploadedByIdPeriodEquals, uploadedByIdPeriodNotEquals, uploadedByIdPeriodSpecified, uploadedByIdPeriodIn, uploadedByIdPeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AttachmentResourceApi->countAttachments: $e\n');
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
 **attachmentTypePeriodEquals** | **String**|  | [optional] 
 **attachmentTypePeriodNotEquals** | **String**|  | [optional] 
 **attachmentTypePeriodSpecified** | **bool**|  | [optional] 
 **attachmentTypePeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **attachmentTypePeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **fileNamePeriodContains** | **String**|  | [optional] 
 **fileNamePeriodDoesNotContain** | **String**|  | [optional] 
 **fileNamePeriodEquals** | **String**|  | [optional] 
 **fileNamePeriodNotEquals** | **String**|  | [optional] 
 **fileNamePeriodSpecified** | **bool**|  | [optional] 
 **fileNamePeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **fileNamePeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **filePathPeriodContains** | **String**|  | [optional] 
 **filePathPeriodDoesNotContain** | **String**|  | [optional] 
 **filePathPeriodEquals** | **String**|  | [optional] 
 **filePathPeriodNotEquals** | **String**|  | [optional] 
 **filePathPeriodSpecified** | **bool**|  | [optional] 
 **filePathPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **filePathPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **fileTypePeriodContains** | **String**|  | [optional] 
 **fileTypePeriodDoesNotContain** | **String**|  | [optional] 
 **fileTypePeriodEquals** | **String**|  | [optional] 
 **fileTypePeriodNotEquals** | **String**|  | [optional] 
 **fileTypePeriodSpecified** | **bool**|  | [optional] 
 **fileTypePeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **fileTypePeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **fileSizePeriodGreaterThan** | **int**|  | [optional] 
 **fileSizePeriodLessThan** | **int**|  | [optional] 
 **fileSizePeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **fileSizePeriodLessThanOrEqual** | **int**|  | [optional] 
 **fileSizePeriodEquals** | **int**|  | [optional] 
 **fileSizePeriodNotEquals** | **int**|  | [optional] 
 **fileSizePeriodSpecified** | **bool**|  | [optional] 
 **fileSizePeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **fileSizePeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **checksumPeriodContains** | **String**|  | [optional] 
 **checksumPeriodDoesNotContain** | **String**|  | [optional] 
 **checksumPeriodEquals** | **String**|  | [optional] 
 **checksumPeriodNotEquals** | **String**|  | [optional] 
 **checksumPeriodSpecified** | **bool**|  | [optional] 
 **checksumPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **checksumPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **uploadedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **uploadedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **uploadedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **uploadedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **uploadedDatePeriodEquals** | **DateTime**|  | [optional] 
 **uploadedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **uploadedDatePeriodSpecified** | **bool**|  | [optional] 
 **uploadedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **uploadedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **durationSecondsPeriodGreaterThan** | **int**|  | [optional] 
 **durationSecondsPeriodLessThan** | **int**|  | [optional] 
 **durationSecondsPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **durationSecondsPeriodLessThanOrEqual** | **int**|  | [optional] 
 **durationSecondsPeriodEquals** | **int**|  | [optional] 
 **durationSecondsPeriodNotEquals** | **int**|  | [optional] 
 **durationSecondsPeriodSpecified** | **bool**|  | [optional] 
 **durationSecondsPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **durationSecondsPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **languagePeriodContains** | **String**|  | [optional] 
 **languagePeriodDoesNotContain** | **String**|  | [optional] 
 **languagePeriodEquals** | **String**|  | [optional] 
 **languagePeriodNotEquals** | **String**|  | [optional] 
 **languagePeriodSpecified** | **bool**|  | [optional] 
 **languagePeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **languagePeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **deletedPeriodEquals** | **bool**|  | [optional] 
 **deletedPeriodNotEquals** | **bool**|  | [optional] 
 **deletedPeriodSpecified** | **bool**|  | [optional] 
 **deletedPeriodIn** | [**List&lt;bool&gt;**](bool.md)|  | [optional] 
 **deletedPeriodNotIn** | [**List&lt;bool&gt;**](bool.md)|  | [optional] 
 **updatedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **updatedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **updatedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **updatedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **updatedDatePeriodEquals** | **DateTime**|  | [optional] 
 **updatedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **updatedDatePeriodSpecified** | **bool**|  | [optional] 
 **updatedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **updatedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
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
 **milestoneAuditIdPeriodGreaterThan** | **int**|  | [optional] 
 **milestoneAuditIdPeriodLessThan** | **int**|  | [optional] 
 **milestoneAuditIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **milestoneAuditIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **milestoneAuditIdPeriodEquals** | **int**|  | [optional] 
 **milestoneAuditIdPeriodNotEquals** | **int**|  | [optional] 
 **milestoneAuditIdPeriodSpecified** | **bool**|  | [optional] 
 **milestoneAuditIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **milestoneAuditIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **uploadedByIdPeriodGreaterThan** | **int**|  | [optional] 
 **uploadedByIdPeriodLessThan** | **int**|  | [optional] 
 **uploadedByIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **uploadedByIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **uploadedByIdPeriodEquals** | **int**|  | [optional] 
 **uploadedByIdPeriodNotEquals** | **int**|  | [optional] 
 **uploadedByIdPeriodSpecified** | **bool**|  | [optional] 
 **uploadedByIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **uploadedByIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 

### Return type

**int**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createAttachment**
> AttachmentDTO createAttachment(attachmentDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getAttachmentResourceApi();
final AttachmentDTO attachmentDTO = ; // AttachmentDTO | 

try {
    final response = api.createAttachment(attachmentDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AttachmentResourceApi->createAttachment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **attachmentDTO** | [**AttachmentDTO**](AttachmentDTO.md)|  | 

### Return type

[**AttachmentDTO**](AttachmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteAttachment**
> deleteAttachment(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getAttachmentResourceApi();
final int id = 789; // int | 

try {
    api.deleteAttachment(id);
} on DioException catch (e) {
    print('Exception when calling AttachmentResourceApi->deleteAttachment: $e\n');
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

# **getAllAttachments**
> List<AttachmentDTO> getAllAttachments(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, attachmentTypePeriodEquals, attachmentTypePeriodNotEquals, attachmentTypePeriodSpecified, attachmentTypePeriodIn, attachmentTypePeriodNotIn, fileNamePeriodContains, fileNamePeriodDoesNotContain, fileNamePeriodEquals, fileNamePeriodNotEquals, fileNamePeriodSpecified, fileNamePeriodIn, fileNamePeriodNotIn, filePathPeriodContains, filePathPeriodDoesNotContain, filePathPeriodEquals, filePathPeriodNotEquals, filePathPeriodSpecified, filePathPeriodIn, filePathPeriodNotIn, fileTypePeriodContains, fileTypePeriodDoesNotContain, fileTypePeriodEquals, fileTypePeriodNotEquals, fileTypePeriodSpecified, fileTypePeriodIn, fileTypePeriodNotIn, fileSizePeriodGreaterThan, fileSizePeriodLessThan, fileSizePeriodGreaterThanOrEqual, fileSizePeriodLessThanOrEqual, fileSizePeriodEquals, fileSizePeriodNotEquals, fileSizePeriodSpecified, fileSizePeriodIn, fileSizePeriodNotIn, checksumPeriodContains, checksumPeriodDoesNotContain, checksumPeriodEquals, checksumPeriodNotEquals, checksumPeriodSpecified, checksumPeriodIn, checksumPeriodNotIn, uploadedDatePeriodGreaterThan, uploadedDatePeriodLessThan, uploadedDatePeriodGreaterThanOrEqual, uploadedDatePeriodLessThanOrEqual, uploadedDatePeriodEquals, uploadedDatePeriodNotEquals, uploadedDatePeriodSpecified, uploadedDatePeriodIn, uploadedDatePeriodNotIn, durationSecondsPeriodGreaterThan, durationSecondsPeriodLessThan, durationSecondsPeriodGreaterThanOrEqual, durationSecondsPeriodLessThanOrEqual, durationSecondsPeriodEquals, durationSecondsPeriodNotEquals, durationSecondsPeriodSpecified, durationSecondsPeriodIn, durationSecondsPeriodNotIn, languagePeriodContains, languagePeriodDoesNotContain, languagePeriodEquals, languagePeriodNotEquals, languagePeriodSpecified, languagePeriodIn, languagePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, wardProposalIdPeriodGreaterThan, wardProposalIdPeriodLessThan, wardProposalIdPeriodGreaterThanOrEqual, wardProposalIdPeriodLessThanOrEqual, wardProposalIdPeriodEquals, wardProposalIdPeriodNotEquals, wardProposalIdPeriodSpecified, wardProposalIdPeriodIn, wardProposalIdPeriodNotIn, milestoneAuditIdPeriodGreaterThan, milestoneAuditIdPeriodLessThan, milestoneAuditIdPeriodGreaterThanOrEqual, milestoneAuditIdPeriodLessThanOrEqual, milestoneAuditIdPeriodEquals, milestoneAuditIdPeriodNotEquals, milestoneAuditIdPeriodSpecified, milestoneAuditIdPeriodIn, milestoneAuditIdPeriodNotIn, uploadedByIdPeriodGreaterThan, uploadedByIdPeriodLessThan, uploadedByIdPeriodGreaterThanOrEqual, uploadedByIdPeriodLessThanOrEqual, uploadedByIdPeriodEquals, uploadedByIdPeriodNotEquals, uploadedByIdPeriodSpecified, uploadedByIdPeriodIn, uploadedByIdPeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getAttachmentResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final List<int> idPeriodIn = ; // List<int> | 
final List<int> idPeriodNotIn = ; // List<int> | 
final String attachmentTypePeriodEquals = attachmentTypePeriodEquals_example; // String | 
final String attachmentTypePeriodNotEquals = attachmentTypePeriodNotEquals_example; // String | 
final bool attachmentTypePeriodSpecified = true; // bool | 
final List<String> attachmentTypePeriodIn = ; // List<String> | 
final List<String> attachmentTypePeriodNotIn = ; // List<String> | 
final String fileNamePeriodContains = fileNamePeriodContains_example; // String | 
final String fileNamePeriodDoesNotContain = fileNamePeriodDoesNotContain_example; // String | 
final String fileNamePeriodEquals = fileNamePeriodEquals_example; // String | 
final String fileNamePeriodNotEquals = fileNamePeriodNotEquals_example; // String | 
final bool fileNamePeriodSpecified = true; // bool | 
final List<String> fileNamePeriodIn = ; // List<String> | 
final List<String> fileNamePeriodNotIn = ; // List<String> | 
final String filePathPeriodContains = filePathPeriodContains_example; // String | 
final String filePathPeriodDoesNotContain = filePathPeriodDoesNotContain_example; // String | 
final String filePathPeriodEquals = filePathPeriodEquals_example; // String | 
final String filePathPeriodNotEquals = filePathPeriodNotEquals_example; // String | 
final bool filePathPeriodSpecified = true; // bool | 
final List<String> filePathPeriodIn = ; // List<String> | 
final List<String> filePathPeriodNotIn = ; // List<String> | 
final String fileTypePeriodContains = fileTypePeriodContains_example; // String | 
final String fileTypePeriodDoesNotContain = fileTypePeriodDoesNotContain_example; // String | 
final String fileTypePeriodEquals = fileTypePeriodEquals_example; // String | 
final String fileTypePeriodNotEquals = fileTypePeriodNotEquals_example; // String | 
final bool fileTypePeriodSpecified = true; // bool | 
final List<String> fileTypePeriodIn = ; // List<String> | 
final List<String> fileTypePeriodNotIn = ; // List<String> | 
final int fileSizePeriodGreaterThan = 789; // int | 
final int fileSizePeriodLessThan = 789; // int | 
final int fileSizePeriodGreaterThanOrEqual = 789; // int | 
final int fileSizePeriodLessThanOrEqual = 789; // int | 
final int fileSizePeriodEquals = 789; // int | 
final int fileSizePeriodNotEquals = 789; // int | 
final bool fileSizePeriodSpecified = true; // bool | 
final List<int> fileSizePeriodIn = ; // List<int> | 
final List<int> fileSizePeriodNotIn = ; // List<int> | 
final String checksumPeriodContains = checksumPeriodContains_example; // String | 
final String checksumPeriodDoesNotContain = checksumPeriodDoesNotContain_example; // String | 
final String checksumPeriodEquals = checksumPeriodEquals_example; // String | 
final String checksumPeriodNotEquals = checksumPeriodNotEquals_example; // String | 
final bool checksumPeriodSpecified = true; // bool | 
final List<String> checksumPeriodIn = ; // List<String> | 
final List<String> checksumPeriodNotIn = ; // List<String> | 
final DateTime uploadedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime uploadedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime uploadedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime uploadedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime uploadedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime uploadedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool uploadedDatePeriodSpecified = true; // bool | 
final List<DateTime> uploadedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> uploadedDatePeriodNotIn = ; // List<DateTime> | 
final int durationSecondsPeriodGreaterThan = 56; // int | 
final int durationSecondsPeriodLessThan = 56; // int | 
final int durationSecondsPeriodGreaterThanOrEqual = 56; // int | 
final int durationSecondsPeriodLessThanOrEqual = 56; // int | 
final int durationSecondsPeriodEquals = 56; // int | 
final int durationSecondsPeriodNotEquals = 56; // int | 
final bool durationSecondsPeriodSpecified = true; // bool | 
final List<int> durationSecondsPeriodIn = ; // List<int> | 
final List<int> durationSecondsPeriodNotIn = ; // List<int> | 
final String languagePeriodContains = languagePeriodContains_example; // String | 
final String languagePeriodDoesNotContain = languagePeriodDoesNotContain_example; // String | 
final String languagePeriodEquals = languagePeriodEquals_example; // String | 
final String languagePeriodNotEquals = languagePeriodNotEquals_example; // String | 
final bool languagePeriodSpecified = true; // bool | 
final List<String> languagePeriodIn = ; // List<String> | 
final List<String> languagePeriodNotIn = ; // List<String> | 
final bool deletedPeriodEquals = true; // bool | 
final bool deletedPeriodNotEquals = true; // bool | 
final bool deletedPeriodSpecified = true; // bool | 
final List<bool> deletedPeriodIn = ; // List<bool> | 
final List<bool> deletedPeriodNotIn = ; // List<bool> | 
final DateTime updatedDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime updatedDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool updatedDatePeriodSpecified = true; // bool | 
final List<DateTime> updatedDatePeriodIn = ; // List<DateTime> | 
final List<DateTime> updatedDatePeriodNotIn = ; // List<DateTime> | 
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
final int milestoneAuditIdPeriodGreaterThan = 789; // int | 
final int milestoneAuditIdPeriodLessThan = 789; // int | 
final int milestoneAuditIdPeriodGreaterThanOrEqual = 789; // int | 
final int milestoneAuditIdPeriodLessThanOrEqual = 789; // int | 
final int milestoneAuditIdPeriodEquals = 789; // int | 
final int milestoneAuditIdPeriodNotEquals = 789; // int | 
final bool milestoneAuditIdPeriodSpecified = true; // bool | 
final List<int> milestoneAuditIdPeriodIn = ; // List<int> | 
final List<int> milestoneAuditIdPeriodNotIn = ; // List<int> | 
final int uploadedByIdPeriodGreaterThan = 789; // int | 
final int uploadedByIdPeriodLessThan = 789; // int | 
final int uploadedByIdPeriodGreaterThanOrEqual = 789; // int | 
final int uploadedByIdPeriodLessThanOrEqual = 789; // int | 
final int uploadedByIdPeriodEquals = 789; // int | 
final int uploadedByIdPeriodNotEquals = 789; // int | 
final bool uploadedByIdPeriodSpecified = true; // bool | 
final List<int> uploadedByIdPeriodIn = ; // List<int> | 
final List<int> uploadedByIdPeriodNotIn = ; // List<int> | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final List<String> sort = ; // List<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllAttachments(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, attachmentTypePeriodEquals, attachmentTypePeriodNotEquals, attachmentTypePeriodSpecified, attachmentTypePeriodIn, attachmentTypePeriodNotIn, fileNamePeriodContains, fileNamePeriodDoesNotContain, fileNamePeriodEquals, fileNamePeriodNotEquals, fileNamePeriodSpecified, fileNamePeriodIn, fileNamePeriodNotIn, filePathPeriodContains, filePathPeriodDoesNotContain, filePathPeriodEquals, filePathPeriodNotEquals, filePathPeriodSpecified, filePathPeriodIn, filePathPeriodNotIn, fileTypePeriodContains, fileTypePeriodDoesNotContain, fileTypePeriodEquals, fileTypePeriodNotEquals, fileTypePeriodSpecified, fileTypePeriodIn, fileTypePeriodNotIn, fileSizePeriodGreaterThan, fileSizePeriodLessThan, fileSizePeriodGreaterThanOrEqual, fileSizePeriodLessThanOrEqual, fileSizePeriodEquals, fileSizePeriodNotEquals, fileSizePeriodSpecified, fileSizePeriodIn, fileSizePeriodNotIn, checksumPeriodContains, checksumPeriodDoesNotContain, checksumPeriodEquals, checksumPeriodNotEquals, checksumPeriodSpecified, checksumPeriodIn, checksumPeriodNotIn, uploadedDatePeriodGreaterThan, uploadedDatePeriodLessThan, uploadedDatePeriodGreaterThanOrEqual, uploadedDatePeriodLessThanOrEqual, uploadedDatePeriodEquals, uploadedDatePeriodNotEquals, uploadedDatePeriodSpecified, uploadedDatePeriodIn, uploadedDatePeriodNotIn, durationSecondsPeriodGreaterThan, durationSecondsPeriodLessThan, durationSecondsPeriodGreaterThanOrEqual, durationSecondsPeriodLessThanOrEqual, durationSecondsPeriodEquals, durationSecondsPeriodNotEquals, durationSecondsPeriodSpecified, durationSecondsPeriodIn, durationSecondsPeriodNotIn, languagePeriodContains, languagePeriodDoesNotContain, languagePeriodEquals, languagePeriodNotEquals, languagePeriodSpecified, languagePeriodIn, languagePeriodNotIn, deletedPeriodEquals, deletedPeriodNotEquals, deletedPeriodSpecified, deletedPeriodIn, deletedPeriodNotIn, updatedDatePeriodGreaterThan, updatedDatePeriodLessThan, updatedDatePeriodGreaterThanOrEqual, updatedDatePeriodLessThanOrEqual, updatedDatePeriodEquals, updatedDatePeriodNotEquals, updatedDatePeriodSpecified, updatedDatePeriodIn, updatedDatePeriodNotIn, deletedDatePeriodGreaterThan, deletedDatePeriodLessThan, deletedDatePeriodGreaterThanOrEqual, deletedDatePeriodLessThanOrEqual, deletedDatePeriodEquals, deletedDatePeriodNotEquals, deletedDatePeriodSpecified, deletedDatePeriodIn, deletedDatePeriodNotIn, ticketIdPeriodGreaterThan, ticketIdPeriodLessThan, ticketIdPeriodGreaterThanOrEqual, ticketIdPeriodLessThanOrEqual, ticketIdPeriodEquals, ticketIdPeriodNotEquals, ticketIdPeriodSpecified, ticketIdPeriodIn, ticketIdPeriodNotIn, wardProposalIdPeriodGreaterThan, wardProposalIdPeriodLessThan, wardProposalIdPeriodGreaterThanOrEqual, wardProposalIdPeriodLessThanOrEqual, wardProposalIdPeriodEquals, wardProposalIdPeriodNotEquals, wardProposalIdPeriodSpecified, wardProposalIdPeriodIn, wardProposalIdPeriodNotIn, milestoneAuditIdPeriodGreaterThan, milestoneAuditIdPeriodLessThan, milestoneAuditIdPeriodGreaterThanOrEqual, milestoneAuditIdPeriodLessThanOrEqual, milestoneAuditIdPeriodEquals, milestoneAuditIdPeriodNotEquals, milestoneAuditIdPeriodSpecified, milestoneAuditIdPeriodIn, milestoneAuditIdPeriodNotIn, uploadedByIdPeriodGreaterThan, uploadedByIdPeriodLessThan, uploadedByIdPeriodGreaterThanOrEqual, uploadedByIdPeriodLessThanOrEqual, uploadedByIdPeriodEquals, uploadedByIdPeriodNotEquals, uploadedByIdPeriodSpecified, uploadedByIdPeriodIn, uploadedByIdPeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AttachmentResourceApi->getAllAttachments: $e\n');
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
 **attachmentTypePeriodEquals** | **String**|  | [optional] 
 **attachmentTypePeriodNotEquals** | **String**|  | [optional] 
 **attachmentTypePeriodSpecified** | **bool**|  | [optional] 
 **attachmentTypePeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **attachmentTypePeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **fileNamePeriodContains** | **String**|  | [optional] 
 **fileNamePeriodDoesNotContain** | **String**|  | [optional] 
 **fileNamePeriodEquals** | **String**|  | [optional] 
 **fileNamePeriodNotEquals** | **String**|  | [optional] 
 **fileNamePeriodSpecified** | **bool**|  | [optional] 
 **fileNamePeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **fileNamePeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **filePathPeriodContains** | **String**|  | [optional] 
 **filePathPeriodDoesNotContain** | **String**|  | [optional] 
 **filePathPeriodEquals** | **String**|  | [optional] 
 **filePathPeriodNotEquals** | **String**|  | [optional] 
 **filePathPeriodSpecified** | **bool**|  | [optional] 
 **filePathPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **filePathPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **fileTypePeriodContains** | **String**|  | [optional] 
 **fileTypePeriodDoesNotContain** | **String**|  | [optional] 
 **fileTypePeriodEquals** | **String**|  | [optional] 
 **fileTypePeriodNotEquals** | **String**|  | [optional] 
 **fileTypePeriodSpecified** | **bool**|  | [optional] 
 **fileTypePeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **fileTypePeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **fileSizePeriodGreaterThan** | **int**|  | [optional] 
 **fileSizePeriodLessThan** | **int**|  | [optional] 
 **fileSizePeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **fileSizePeriodLessThanOrEqual** | **int**|  | [optional] 
 **fileSizePeriodEquals** | **int**|  | [optional] 
 **fileSizePeriodNotEquals** | **int**|  | [optional] 
 **fileSizePeriodSpecified** | **bool**|  | [optional] 
 **fileSizePeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **fileSizePeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **checksumPeriodContains** | **String**|  | [optional] 
 **checksumPeriodDoesNotContain** | **String**|  | [optional] 
 **checksumPeriodEquals** | **String**|  | [optional] 
 **checksumPeriodNotEquals** | **String**|  | [optional] 
 **checksumPeriodSpecified** | **bool**|  | [optional] 
 **checksumPeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **checksumPeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **uploadedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **uploadedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **uploadedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **uploadedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **uploadedDatePeriodEquals** | **DateTime**|  | [optional] 
 **uploadedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **uploadedDatePeriodSpecified** | **bool**|  | [optional] 
 **uploadedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **uploadedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **durationSecondsPeriodGreaterThan** | **int**|  | [optional] 
 **durationSecondsPeriodLessThan** | **int**|  | [optional] 
 **durationSecondsPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **durationSecondsPeriodLessThanOrEqual** | **int**|  | [optional] 
 **durationSecondsPeriodEquals** | **int**|  | [optional] 
 **durationSecondsPeriodNotEquals** | **int**|  | [optional] 
 **durationSecondsPeriodSpecified** | **bool**|  | [optional] 
 **durationSecondsPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **durationSecondsPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **languagePeriodContains** | **String**|  | [optional] 
 **languagePeriodDoesNotContain** | **String**|  | [optional] 
 **languagePeriodEquals** | **String**|  | [optional] 
 **languagePeriodNotEquals** | **String**|  | [optional] 
 **languagePeriodSpecified** | **bool**|  | [optional] 
 **languagePeriodIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **languagePeriodNotIn** | [**List&lt;String&gt;**](String.md)|  | [optional] 
 **deletedPeriodEquals** | **bool**|  | [optional] 
 **deletedPeriodNotEquals** | **bool**|  | [optional] 
 **deletedPeriodSpecified** | **bool**|  | [optional] 
 **deletedPeriodIn** | [**List&lt;bool&gt;**](bool.md)|  | [optional] 
 **deletedPeriodNotIn** | [**List&lt;bool&gt;**](bool.md)|  | [optional] 
 **updatedDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **updatedDatePeriodLessThan** | **DateTime**|  | [optional] 
 **updatedDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **updatedDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **updatedDatePeriodEquals** | **DateTime**|  | [optional] 
 **updatedDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **updatedDatePeriodSpecified** | **bool**|  | [optional] 
 **updatedDatePeriodIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **updatedDatePeriodNotIn** | [**List&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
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
 **milestoneAuditIdPeriodGreaterThan** | **int**|  | [optional] 
 **milestoneAuditIdPeriodLessThan** | **int**|  | [optional] 
 **milestoneAuditIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **milestoneAuditIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **milestoneAuditIdPeriodEquals** | **int**|  | [optional] 
 **milestoneAuditIdPeriodNotEquals** | **int**|  | [optional] 
 **milestoneAuditIdPeriodSpecified** | **bool**|  | [optional] 
 **milestoneAuditIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **milestoneAuditIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **uploadedByIdPeriodGreaterThan** | **int**|  | [optional] 
 **uploadedByIdPeriodLessThan** | **int**|  | [optional] 
 **uploadedByIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **uploadedByIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **uploadedByIdPeriodEquals** | **int**|  | [optional] 
 **uploadedByIdPeriodNotEquals** | **int**|  | [optional] 
 **uploadedByIdPeriodSpecified** | **bool**|  | [optional] 
 **uploadedByIdPeriodIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **uploadedByIdPeriodNotIn** | [**List&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**List&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**List&lt;AttachmentDTO&gt;**](AttachmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAttachment**
> AttachmentDTO getAttachment(id)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getAttachmentResourceApi();
final int id = 789; // int | 

try {
    final response = api.getAttachment(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AttachmentResourceApi->getAttachment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**AttachmentDTO**](AttachmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateAttachment**
> AttachmentDTO partialUpdateAttachment(id, attachmentDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getAttachmentResourceApi();
final int id = 789; // int | 
final AttachmentDTO attachmentDTO = ; // AttachmentDTO | 

try {
    final response = api.partialUpdateAttachment(id, attachmentDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AttachmentResourceApi->partialUpdateAttachment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **attachmentDTO** | [**AttachmentDTO**](AttachmentDTO.md)|  | 

### Return type

[**AttachmentDTO**](AttachmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateAttachment**
> AttachmentDTO updateAttachment(id, attachmentDTO)



### Example
```dart
import 'package:spotfix_api/api.dart';

final api = SpotfixApi().getAttachmentResourceApi();
final int id = 789; // int | 
final AttachmentDTO attachmentDTO = ; // AttachmentDTO | 

try {
    final response = api.updateAttachment(id, attachmentDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AttachmentResourceApi->updateAttachment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **attachmentDTO** | [**AttachmentDTO**](AttachmentDTO.md)|  | 

### Return type

[**AttachmentDTO**](AttachmentDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

