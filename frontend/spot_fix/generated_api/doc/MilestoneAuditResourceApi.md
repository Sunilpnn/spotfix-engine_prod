# openapi.api.MilestoneAuditResourceApi

## Load the API package
```dart
import 'package:openapi/api.dart';
```

All URIs are relative to *http://localhost:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**countMilestoneAudits**](MilestoneAuditResourceApi.md#countmilestoneaudits) | **GET** /api/milestone-audits/count | 
[**createMilestoneAudit**](MilestoneAuditResourceApi.md#createmilestoneaudit) | **POST** /api/milestone-audits | 
[**deleteMilestoneAudit**](MilestoneAuditResourceApi.md#deletemilestoneaudit) | **DELETE** /api/milestone-audits/{id} | 
[**getAllMilestoneAudits**](MilestoneAuditResourceApi.md#getallmilestoneaudits) | **GET** /api/milestone-audits | 
[**getMilestoneAudit**](MilestoneAuditResourceApi.md#getmilestoneaudit) | **GET** /api/milestone-audits/{id} | 
[**partialUpdateMilestoneAudit**](MilestoneAuditResourceApi.md#partialupdatemilestoneaudit) | **PATCH** /api/milestone-audits/{id} | 
[**updateMilestoneAudit**](MilestoneAuditResourceApi.md#updatemilestoneaudit) | **PUT** /api/milestone-audits/{id} | 


# **countMilestoneAudits**
> int countMilestoneAudits(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, verifiedMilestonePeriodContains, verifiedMilestonePeriodDoesNotContain, verifiedMilestonePeriodEquals, verifiedMilestonePeriodNotEquals, verifiedMilestonePeriodSpecified, verifiedMilestonePeriodIn, verifiedMilestonePeriodNotIn, isSatisfactoryPeriodEquals, isSatisfactoryPeriodNotEquals, isSatisfactoryPeriodSpecified, isSatisfactoryPeriodIn, isSatisfactoryPeriodNotIn, auditDatePeriodGreaterThan, auditDatePeriodLessThan, auditDatePeriodGreaterThanOrEqual, auditDatePeriodLessThanOrEqual, auditDatePeriodEquals, auditDatePeriodNotEquals, auditDatePeriodSpecified, auditDatePeriodIn, auditDatePeriodNotIn, latitudePeriodGreaterThan, latitudePeriodLessThan, latitudePeriodGreaterThanOrEqual, latitudePeriodLessThanOrEqual, latitudePeriodEquals, latitudePeriodNotEquals, latitudePeriodSpecified, latitudePeriodIn, latitudePeriodNotIn, longitudePeriodGreaterThan, longitudePeriodLessThan, longitudePeriodGreaterThanOrEqual, longitudePeriodLessThanOrEqual, longitudePeriodEquals, longitudePeriodNotEquals, longitudePeriodSpecified, longitudePeriodIn, longitudePeriodNotIn, workPlanIdPeriodGreaterThan, workPlanIdPeriodLessThan, workPlanIdPeriodGreaterThanOrEqual, workPlanIdPeriodLessThanOrEqual, workPlanIdPeriodEquals, workPlanIdPeriodNotEquals, workPlanIdPeriodSpecified, workPlanIdPeriodIn, workPlanIdPeriodNotIn, auditorIdPeriodGreaterThan, auditorIdPeriodLessThan, auditorIdPeriodGreaterThanOrEqual, auditorIdPeriodLessThanOrEqual, auditorIdPeriodEquals, auditorIdPeriodNotEquals, auditorIdPeriodSpecified, auditorIdPeriodIn, auditorIdPeriodNotIn, distinct)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getMilestoneAuditResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String verifiedMilestonePeriodContains = verifiedMilestonePeriodContains_example; // String | 
final String verifiedMilestonePeriodDoesNotContain = verifiedMilestonePeriodDoesNotContain_example; // String | 
final String verifiedMilestonePeriodEquals = verifiedMilestonePeriodEquals_example; // String | 
final String verifiedMilestonePeriodNotEquals = verifiedMilestonePeriodNotEquals_example; // String | 
final bool verifiedMilestonePeriodSpecified = true; // bool | 
final BuiltList<String> verifiedMilestonePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> verifiedMilestonePeriodNotIn = ; // BuiltList<String> | 
final bool isSatisfactoryPeriodEquals = true; // bool | 
final bool isSatisfactoryPeriodNotEquals = true; // bool | 
final bool isSatisfactoryPeriodSpecified = true; // bool | 
final BuiltList<bool> isSatisfactoryPeriodIn = ; // BuiltList<bool> | 
final BuiltList<bool> isSatisfactoryPeriodNotIn = ; // BuiltList<bool> | 
final DateTime auditDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime auditDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime auditDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime auditDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime auditDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime auditDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool auditDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> auditDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> auditDatePeriodNotIn = ; // BuiltList<DateTime> | 
final double latitudePeriodGreaterThan = 1.2; // double | 
final double latitudePeriodLessThan = 1.2; // double | 
final double latitudePeriodGreaterThanOrEqual = 1.2; // double | 
final double latitudePeriodLessThanOrEqual = 1.2; // double | 
final double latitudePeriodEquals = 1.2; // double | 
final double latitudePeriodNotEquals = 1.2; // double | 
final bool latitudePeriodSpecified = true; // bool | 
final BuiltList<double> latitudePeriodIn = ; // BuiltList<double> | 
final BuiltList<double> latitudePeriodNotIn = ; // BuiltList<double> | 
final double longitudePeriodGreaterThan = 1.2; // double | 
final double longitudePeriodLessThan = 1.2; // double | 
final double longitudePeriodGreaterThanOrEqual = 1.2; // double | 
final double longitudePeriodLessThanOrEqual = 1.2; // double | 
final double longitudePeriodEquals = 1.2; // double | 
final double longitudePeriodNotEquals = 1.2; // double | 
final bool longitudePeriodSpecified = true; // bool | 
final BuiltList<double> longitudePeriodIn = ; // BuiltList<double> | 
final BuiltList<double> longitudePeriodNotIn = ; // BuiltList<double> | 
final int workPlanIdPeriodGreaterThan = 789; // int | 
final int workPlanIdPeriodLessThan = 789; // int | 
final int workPlanIdPeriodGreaterThanOrEqual = 789; // int | 
final int workPlanIdPeriodLessThanOrEqual = 789; // int | 
final int workPlanIdPeriodEquals = 789; // int | 
final int workPlanIdPeriodNotEquals = 789; // int | 
final bool workPlanIdPeriodSpecified = true; // bool | 
final BuiltList<int> workPlanIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> workPlanIdPeriodNotIn = ; // BuiltList<int> | 
final int auditorIdPeriodGreaterThan = 789; // int | 
final int auditorIdPeriodLessThan = 789; // int | 
final int auditorIdPeriodGreaterThanOrEqual = 789; // int | 
final int auditorIdPeriodLessThanOrEqual = 789; // int | 
final int auditorIdPeriodEquals = 789; // int | 
final int auditorIdPeriodNotEquals = 789; // int | 
final bool auditorIdPeriodSpecified = true; // bool | 
final BuiltList<int> auditorIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> auditorIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 

try {
    final response = api.countMilestoneAudits(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, verifiedMilestonePeriodContains, verifiedMilestonePeriodDoesNotContain, verifiedMilestonePeriodEquals, verifiedMilestonePeriodNotEquals, verifiedMilestonePeriodSpecified, verifiedMilestonePeriodIn, verifiedMilestonePeriodNotIn, isSatisfactoryPeriodEquals, isSatisfactoryPeriodNotEquals, isSatisfactoryPeriodSpecified, isSatisfactoryPeriodIn, isSatisfactoryPeriodNotIn, auditDatePeriodGreaterThan, auditDatePeriodLessThan, auditDatePeriodGreaterThanOrEqual, auditDatePeriodLessThanOrEqual, auditDatePeriodEquals, auditDatePeriodNotEquals, auditDatePeriodSpecified, auditDatePeriodIn, auditDatePeriodNotIn, latitudePeriodGreaterThan, latitudePeriodLessThan, latitudePeriodGreaterThanOrEqual, latitudePeriodLessThanOrEqual, latitudePeriodEquals, latitudePeriodNotEquals, latitudePeriodSpecified, latitudePeriodIn, latitudePeriodNotIn, longitudePeriodGreaterThan, longitudePeriodLessThan, longitudePeriodGreaterThanOrEqual, longitudePeriodLessThanOrEqual, longitudePeriodEquals, longitudePeriodNotEquals, longitudePeriodSpecified, longitudePeriodIn, longitudePeriodNotIn, workPlanIdPeriodGreaterThan, workPlanIdPeriodLessThan, workPlanIdPeriodGreaterThanOrEqual, workPlanIdPeriodLessThanOrEqual, workPlanIdPeriodEquals, workPlanIdPeriodNotEquals, workPlanIdPeriodSpecified, workPlanIdPeriodIn, workPlanIdPeriodNotIn, auditorIdPeriodGreaterThan, auditorIdPeriodLessThan, auditorIdPeriodGreaterThanOrEqual, auditorIdPeriodLessThanOrEqual, auditorIdPeriodEquals, auditorIdPeriodNotEquals, auditorIdPeriodSpecified, auditorIdPeriodIn, auditorIdPeriodNotIn, distinct);
    print(response);
} on DioException catch (e) {
    print('Exception when calling MilestoneAuditResourceApi->countMilestoneAudits: $e\n');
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
 **verifiedMilestonePeriodContains** | **String**|  | [optional] 
 **verifiedMilestonePeriodDoesNotContain** | **String**|  | [optional] 
 **verifiedMilestonePeriodEquals** | **String**|  | [optional] 
 **verifiedMilestonePeriodNotEquals** | **String**|  | [optional] 
 **verifiedMilestonePeriodSpecified** | **bool**|  | [optional] 
 **verifiedMilestonePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **verifiedMilestonePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **isSatisfactoryPeriodEquals** | **bool**|  | [optional] 
 **isSatisfactoryPeriodNotEquals** | **bool**|  | [optional] 
 **isSatisfactoryPeriodSpecified** | **bool**|  | [optional] 
 **isSatisfactoryPeriodIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **isSatisfactoryPeriodNotIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **auditDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **auditDatePeriodLessThan** | **DateTime**|  | [optional] 
 **auditDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **auditDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **auditDatePeriodEquals** | **DateTime**|  | [optional] 
 **auditDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **auditDatePeriodSpecified** | **bool**|  | [optional] 
 **auditDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **auditDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **latitudePeriodGreaterThan** | **double**|  | [optional] 
 **latitudePeriodLessThan** | **double**|  | [optional] 
 **latitudePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **latitudePeriodLessThanOrEqual** | **double**|  | [optional] 
 **latitudePeriodEquals** | **double**|  | [optional] 
 **latitudePeriodNotEquals** | **double**|  | [optional] 
 **latitudePeriodSpecified** | **bool**|  | [optional] 
 **latitudePeriodIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **latitudePeriodNotIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **longitudePeriodGreaterThan** | **double**|  | [optional] 
 **longitudePeriodLessThan** | **double**|  | [optional] 
 **longitudePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **longitudePeriodLessThanOrEqual** | **double**|  | [optional] 
 **longitudePeriodEquals** | **double**|  | [optional] 
 **longitudePeriodNotEquals** | **double**|  | [optional] 
 **longitudePeriodSpecified** | **bool**|  | [optional] 
 **longitudePeriodIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **longitudePeriodNotIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **workPlanIdPeriodGreaterThan** | **int**|  | [optional] 
 **workPlanIdPeriodLessThan** | **int**|  | [optional] 
 **workPlanIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **workPlanIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **workPlanIdPeriodEquals** | **int**|  | [optional] 
 **workPlanIdPeriodNotEquals** | **int**|  | [optional] 
 **workPlanIdPeriodSpecified** | **bool**|  | [optional] 
 **workPlanIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **workPlanIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **auditorIdPeriodGreaterThan** | **int**|  | [optional] 
 **auditorIdPeriodLessThan** | **int**|  | [optional] 
 **auditorIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **auditorIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **auditorIdPeriodEquals** | **int**|  | [optional] 
 **auditorIdPeriodNotEquals** | **int**|  | [optional] 
 **auditorIdPeriodSpecified** | **bool**|  | [optional] 
 **auditorIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **auditorIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 

### Return type

**int**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createMilestoneAudit**
> MilestoneAuditDTO createMilestoneAudit(milestoneAuditDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getMilestoneAuditResourceApi();
final MilestoneAuditDTO milestoneAuditDTO = ; // MilestoneAuditDTO | 

try {
    final response = api.createMilestoneAudit(milestoneAuditDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling MilestoneAuditResourceApi->createMilestoneAudit: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **milestoneAuditDTO** | [**MilestoneAuditDTO**](MilestoneAuditDTO.md)|  | 

### Return type

[**MilestoneAuditDTO**](MilestoneAuditDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteMilestoneAudit**
> deleteMilestoneAudit(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getMilestoneAuditResourceApi();
final int id = 789; // int | 

try {
    api.deleteMilestoneAudit(id);
} on DioException catch (e) {
    print('Exception when calling MilestoneAuditResourceApi->deleteMilestoneAudit: $e\n');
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

# **getAllMilestoneAudits**
> BuiltList<MilestoneAuditDTO> getAllMilestoneAudits(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, verifiedMilestonePeriodContains, verifiedMilestonePeriodDoesNotContain, verifiedMilestonePeriodEquals, verifiedMilestonePeriodNotEquals, verifiedMilestonePeriodSpecified, verifiedMilestonePeriodIn, verifiedMilestonePeriodNotIn, isSatisfactoryPeriodEquals, isSatisfactoryPeriodNotEquals, isSatisfactoryPeriodSpecified, isSatisfactoryPeriodIn, isSatisfactoryPeriodNotIn, auditDatePeriodGreaterThan, auditDatePeriodLessThan, auditDatePeriodGreaterThanOrEqual, auditDatePeriodLessThanOrEqual, auditDatePeriodEquals, auditDatePeriodNotEquals, auditDatePeriodSpecified, auditDatePeriodIn, auditDatePeriodNotIn, latitudePeriodGreaterThan, latitudePeriodLessThan, latitudePeriodGreaterThanOrEqual, latitudePeriodLessThanOrEqual, latitudePeriodEquals, latitudePeriodNotEquals, latitudePeriodSpecified, latitudePeriodIn, latitudePeriodNotIn, longitudePeriodGreaterThan, longitudePeriodLessThan, longitudePeriodGreaterThanOrEqual, longitudePeriodLessThanOrEqual, longitudePeriodEquals, longitudePeriodNotEquals, longitudePeriodSpecified, longitudePeriodIn, longitudePeriodNotIn, workPlanIdPeriodGreaterThan, workPlanIdPeriodLessThan, workPlanIdPeriodGreaterThanOrEqual, workPlanIdPeriodLessThanOrEqual, workPlanIdPeriodEquals, workPlanIdPeriodNotEquals, workPlanIdPeriodSpecified, workPlanIdPeriodIn, workPlanIdPeriodNotIn, auditorIdPeriodGreaterThan, auditorIdPeriodLessThan, auditorIdPeriodGreaterThanOrEqual, auditorIdPeriodLessThanOrEqual, auditorIdPeriodEquals, auditorIdPeriodNotEquals, auditorIdPeriodSpecified, auditorIdPeriodIn, auditorIdPeriodNotIn, distinct, page, size, sort)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getMilestoneAuditResourceApi();
final int idPeriodGreaterThan = 789; // int | 
final int idPeriodLessThan = 789; // int | 
final int idPeriodGreaterThanOrEqual = 789; // int | 
final int idPeriodLessThanOrEqual = 789; // int | 
final int idPeriodEquals = 789; // int | 
final int idPeriodNotEquals = 789; // int | 
final bool idPeriodSpecified = true; // bool | 
final BuiltList<int> idPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> idPeriodNotIn = ; // BuiltList<int> | 
final String verifiedMilestonePeriodContains = verifiedMilestonePeriodContains_example; // String | 
final String verifiedMilestonePeriodDoesNotContain = verifiedMilestonePeriodDoesNotContain_example; // String | 
final String verifiedMilestonePeriodEquals = verifiedMilestonePeriodEquals_example; // String | 
final String verifiedMilestonePeriodNotEquals = verifiedMilestonePeriodNotEquals_example; // String | 
final bool verifiedMilestonePeriodSpecified = true; // bool | 
final BuiltList<String> verifiedMilestonePeriodIn = ; // BuiltList<String> | 
final BuiltList<String> verifiedMilestonePeriodNotIn = ; // BuiltList<String> | 
final bool isSatisfactoryPeriodEquals = true; // bool | 
final bool isSatisfactoryPeriodNotEquals = true; // bool | 
final bool isSatisfactoryPeriodSpecified = true; // bool | 
final BuiltList<bool> isSatisfactoryPeriodIn = ; // BuiltList<bool> | 
final BuiltList<bool> isSatisfactoryPeriodNotIn = ; // BuiltList<bool> | 
final DateTime auditDatePeriodGreaterThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime auditDatePeriodLessThan = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime auditDatePeriodGreaterThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime auditDatePeriodLessThanOrEqual = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime auditDatePeriodEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime auditDatePeriodNotEquals = 2013-10-20T19:20:30+01:00; // DateTime | 
final bool auditDatePeriodSpecified = true; // bool | 
final BuiltList<DateTime> auditDatePeriodIn = ; // BuiltList<DateTime> | 
final BuiltList<DateTime> auditDatePeriodNotIn = ; // BuiltList<DateTime> | 
final double latitudePeriodGreaterThan = 1.2; // double | 
final double latitudePeriodLessThan = 1.2; // double | 
final double latitudePeriodGreaterThanOrEqual = 1.2; // double | 
final double latitudePeriodLessThanOrEqual = 1.2; // double | 
final double latitudePeriodEquals = 1.2; // double | 
final double latitudePeriodNotEquals = 1.2; // double | 
final bool latitudePeriodSpecified = true; // bool | 
final BuiltList<double> latitudePeriodIn = ; // BuiltList<double> | 
final BuiltList<double> latitudePeriodNotIn = ; // BuiltList<double> | 
final double longitudePeriodGreaterThan = 1.2; // double | 
final double longitudePeriodLessThan = 1.2; // double | 
final double longitudePeriodGreaterThanOrEqual = 1.2; // double | 
final double longitudePeriodLessThanOrEqual = 1.2; // double | 
final double longitudePeriodEquals = 1.2; // double | 
final double longitudePeriodNotEquals = 1.2; // double | 
final bool longitudePeriodSpecified = true; // bool | 
final BuiltList<double> longitudePeriodIn = ; // BuiltList<double> | 
final BuiltList<double> longitudePeriodNotIn = ; // BuiltList<double> | 
final int workPlanIdPeriodGreaterThan = 789; // int | 
final int workPlanIdPeriodLessThan = 789; // int | 
final int workPlanIdPeriodGreaterThanOrEqual = 789; // int | 
final int workPlanIdPeriodLessThanOrEqual = 789; // int | 
final int workPlanIdPeriodEquals = 789; // int | 
final int workPlanIdPeriodNotEquals = 789; // int | 
final bool workPlanIdPeriodSpecified = true; // bool | 
final BuiltList<int> workPlanIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> workPlanIdPeriodNotIn = ; // BuiltList<int> | 
final int auditorIdPeriodGreaterThan = 789; // int | 
final int auditorIdPeriodLessThan = 789; // int | 
final int auditorIdPeriodGreaterThanOrEqual = 789; // int | 
final int auditorIdPeriodLessThanOrEqual = 789; // int | 
final int auditorIdPeriodEquals = 789; // int | 
final int auditorIdPeriodNotEquals = 789; // int | 
final bool auditorIdPeriodSpecified = true; // bool | 
final BuiltList<int> auditorIdPeriodIn = ; // BuiltList<int> | 
final BuiltList<int> auditorIdPeriodNotIn = ; // BuiltList<int> | 
final bool distinct = true; // bool | 
final int page = 56; // int | Zero-based page index (0..N)
final int size = 56; // int | The size of the page to be returned
final BuiltList<String> sort = ; // BuiltList<String> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.

try {
    final response = api.getAllMilestoneAudits(idPeriodGreaterThan, idPeriodLessThan, idPeriodGreaterThanOrEqual, idPeriodLessThanOrEqual, idPeriodEquals, idPeriodNotEquals, idPeriodSpecified, idPeriodIn, idPeriodNotIn, verifiedMilestonePeriodContains, verifiedMilestonePeriodDoesNotContain, verifiedMilestonePeriodEquals, verifiedMilestonePeriodNotEquals, verifiedMilestonePeriodSpecified, verifiedMilestonePeriodIn, verifiedMilestonePeriodNotIn, isSatisfactoryPeriodEquals, isSatisfactoryPeriodNotEquals, isSatisfactoryPeriodSpecified, isSatisfactoryPeriodIn, isSatisfactoryPeriodNotIn, auditDatePeriodGreaterThan, auditDatePeriodLessThan, auditDatePeriodGreaterThanOrEqual, auditDatePeriodLessThanOrEqual, auditDatePeriodEquals, auditDatePeriodNotEquals, auditDatePeriodSpecified, auditDatePeriodIn, auditDatePeriodNotIn, latitudePeriodGreaterThan, latitudePeriodLessThan, latitudePeriodGreaterThanOrEqual, latitudePeriodLessThanOrEqual, latitudePeriodEquals, latitudePeriodNotEquals, latitudePeriodSpecified, latitudePeriodIn, latitudePeriodNotIn, longitudePeriodGreaterThan, longitudePeriodLessThan, longitudePeriodGreaterThanOrEqual, longitudePeriodLessThanOrEqual, longitudePeriodEquals, longitudePeriodNotEquals, longitudePeriodSpecified, longitudePeriodIn, longitudePeriodNotIn, workPlanIdPeriodGreaterThan, workPlanIdPeriodLessThan, workPlanIdPeriodGreaterThanOrEqual, workPlanIdPeriodLessThanOrEqual, workPlanIdPeriodEquals, workPlanIdPeriodNotEquals, workPlanIdPeriodSpecified, workPlanIdPeriodIn, workPlanIdPeriodNotIn, auditorIdPeriodGreaterThan, auditorIdPeriodLessThan, auditorIdPeriodGreaterThanOrEqual, auditorIdPeriodLessThanOrEqual, auditorIdPeriodEquals, auditorIdPeriodNotEquals, auditorIdPeriodSpecified, auditorIdPeriodIn, auditorIdPeriodNotIn, distinct, page, size, sort);
    print(response);
} on DioException catch (e) {
    print('Exception when calling MilestoneAuditResourceApi->getAllMilestoneAudits: $e\n');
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
 **verifiedMilestonePeriodContains** | **String**|  | [optional] 
 **verifiedMilestonePeriodDoesNotContain** | **String**|  | [optional] 
 **verifiedMilestonePeriodEquals** | **String**|  | [optional] 
 **verifiedMilestonePeriodNotEquals** | **String**|  | [optional] 
 **verifiedMilestonePeriodSpecified** | **bool**|  | [optional] 
 **verifiedMilestonePeriodIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **verifiedMilestonePeriodNotIn** | [**BuiltList&lt;String&gt;**](String.md)|  | [optional] 
 **isSatisfactoryPeriodEquals** | **bool**|  | [optional] 
 **isSatisfactoryPeriodNotEquals** | **bool**|  | [optional] 
 **isSatisfactoryPeriodSpecified** | **bool**|  | [optional] 
 **isSatisfactoryPeriodIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **isSatisfactoryPeriodNotIn** | [**BuiltList&lt;bool&gt;**](bool.md)|  | [optional] 
 **auditDatePeriodGreaterThan** | **DateTime**|  | [optional] 
 **auditDatePeriodLessThan** | **DateTime**|  | [optional] 
 **auditDatePeriodGreaterThanOrEqual** | **DateTime**|  | [optional] 
 **auditDatePeriodLessThanOrEqual** | **DateTime**|  | [optional] 
 **auditDatePeriodEquals** | **DateTime**|  | [optional] 
 **auditDatePeriodNotEquals** | **DateTime**|  | [optional] 
 **auditDatePeriodSpecified** | **bool**|  | [optional] 
 **auditDatePeriodIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **auditDatePeriodNotIn** | [**BuiltList&lt;DateTime&gt;**](DateTime.md)|  | [optional] 
 **latitudePeriodGreaterThan** | **double**|  | [optional] 
 **latitudePeriodLessThan** | **double**|  | [optional] 
 **latitudePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **latitudePeriodLessThanOrEqual** | **double**|  | [optional] 
 **latitudePeriodEquals** | **double**|  | [optional] 
 **latitudePeriodNotEquals** | **double**|  | [optional] 
 **latitudePeriodSpecified** | **bool**|  | [optional] 
 **latitudePeriodIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **latitudePeriodNotIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **longitudePeriodGreaterThan** | **double**|  | [optional] 
 **longitudePeriodLessThan** | **double**|  | [optional] 
 **longitudePeriodGreaterThanOrEqual** | **double**|  | [optional] 
 **longitudePeriodLessThanOrEqual** | **double**|  | [optional] 
 **longitudePeriodEquals** | **double**|  | [optional] 
 **longitudePeriodNotEquals** | **double**|  | [optional] 
 **longitudePeriodSpecified** | **bool**|  | [optional] 
 **longitudePeriodIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **longitudePeriodNotIn** | [**BuiltList&lt;double&gt;**](double.md)|  | [optional] 
 **workPlanIdPeriodGreaterThan** | **int**|  | [optional] 
 **workPlanIdPeriodLessThan** | **int**|  | [optional] 
 **workPlanIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **workPlanIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **workPlanIdPeriodEquals** | **int**|  | [optional] 
 **workPlanIdPeriodNotEquals** | **int**|  | [optional] 
 **workPlanIdPeriodSpecified** | **bool**|  | [optional] 
 **workPlanIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **workPlanIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **auditorIdPeriodGreaterThan** | **int**|  | [optional] 
 **auditorIdPeriodLessThan** | **int**|  | [optional] 
 **auditorIdPeriodGreaterThanOrEqual** | **int**|  | [optional] 
 **auditorIdPeriodLessThanOrEqual** | **int**|  | [optional] 
 **auditorIdPeriodEquals** | **int**|  | [optional] 
 **auditorIdPeriodNotEquals** | **int**|  | [optional] 
 **auditorIdPeriodSpecified** | **bool**|  | [optional] 
 **auditorIdPeriodIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **auditorIdPeriodNotIn** | [**BuiltList&lt;int&gt;**](int.md)|  | [optional] 
 **distinct** | **bool**|  | [optional] 
 **page** | **int**| Zero-based page index (0..N) | [optional] [default to 0]
 **size** | **int**| The size of the page to be returned | [optional] [default to 20]
 **sort** | [**BuiltList&lt;String&gt;**](String.md)| Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [optional] 

### Return type

[**BuiltList&lt;MilestoneAuditDTO&gt;**](MilestoneAuditDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getMilestoneAudit**
> MilestoneAuditDTO getMilestoneAudit(id)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getMilestoneAuditResourceApi();
final int id = 789; // int | 

try {
    final response = api.getMilestoneAudit(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling MilestoneAuditResourceApi->getMilestoneAudit: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**MilestoneAuditDTO**](MilestoneAuditDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **partialUpdateMilestoneAudit**
> MilestoneAuditDTO partialUpdateMilestoneAudit(id, milestoneAuditDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getMilestoneAuditResourceApi();
final int id = 789; // int | 
final MilestoneAuditDTO milestoneAuditDTO = ; // MilestoneAuditDTO | 

try {
    final response = api.partialUpdateMilestoneAudit(id, milestoneAuditDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling MilestoneAuditResourceApi->partialUpdateMilestoneAudit: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **milestoneAuditDTO** | [**MilestoneAuditDTO**](MilestoneAuditDTO.md)|  | 

### Return type

[**MilestoneAuditDTO**](MilestoneAuditDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json, application/merge-patch+json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateMilestoneAudit**
> MilestoneAuditDTO updateMilestoneAudit(id, milestoneAuditDTO)



### Example
```dart
import 'package:openapi/api.dart';

final api = Openapi().getMilestoneAuditResourceApi();
final int id = 789; // int | 
final MilestoneAuditDTO milestoneAuditDTO = ; // MilestoneAuditDTO | 

try {
    final response = api.updateMilestoneAudit(id, milestoneAuditDTO);
    print(response);
} on DioException catch (e) {
    print('Exception when calling MilestoneAuditResourceApi->updateMilestoneAudit: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **milestoneAuditDTO** | [**MilestoneAuditDTO**](MilestoneAuditDTO.md)|  | 

### Return type

[**MilestoneAuditDTO**](MilestoneAuditDTO.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

