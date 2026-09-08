# MilestoneAuditResourceApi

All URIs are relative to *http://localhost:8081*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**countMilestoneAudits**](MilestoneAuditResourceApi.md#countmilestoneaudits) | **GET** /api/milestone-audits/count |  |
| [**createMilestoneAudit**](MilestoneAuditResourceApi.md#createmilestoneaudit) | **POST** /api/milestone-audits |  |
| [**deleteMilestoneAudit**](MilestoneAuditResourceApi.md#deletemilestoneaudit) | **DELETE** /api/milestone-audits/{id} |  |
| [**getAllMilestoneAudits**](MilestoneAuditResourceApi.md#getallmilestoneaudits) | **GET** /api/milestone-audits |  |
| [**getMilestoneAudit**](MilestoneAuditResourceApi.md#getmilestoneaudit) | **GET** /api/milestone-audits/{id} |  |
| [**partialUpdateMilestoneAudit**](MilestoneAuditResourceApi.md#partialupdatemilestoneaudit) | **PATCH** /api/milestone-audits/{id} |  |
| [**updateMilestoneAudit**](MilestoneAuditResourceApi.md#updatemilestoneaudit) | **PUT** /api/milestone-audits/{id} |  |



## countMilestoneAudits

> number countMilestoneAudits(idGreaterThan, idLessThan, idGreaterThanOrEqual, idLessThanOrEqual, idEquals, idNotEquals, idSpecified, idIn, idNotIn, verifiedMilestoneContains, verifiedMilestoneDoesNotContain, verifiedMilestoneEquals, verifiedMilestoneNotEquals, verifiedMilestoneSpecified, verifiedMilestoneIn, verifiedMilestoneNotIn, isSatisfactoryEquals, isSatisfactoryNotEquals, isSatisfactorySpecified, isSatisfactoryIn, isSatisfactoryNotIn, auditDateGreaterThan, auditDateLessThan, auditDateGreaterThanOrEqual, auditDateLessThanOrEqual, auditDateEquals, auditDateNotEquals, auditDateSpecified, auditDateIn, auditDateNotIn, latitudeGreaterThan, latitudeLessThan, latitudeGreaterThanOrEqual, latitudeLessThanOrEqual, latitudeEquals, latitudeNotEquals, latitudeSpecified, latitudeIn, latitudeNotIn, longitudeGreaterThan, longitudeLessThan, longitudeGreaterThanOrEqual, longitudeLessThanOrEqual, longitudeEquals, longitudeNotEquals, longitudeSpecified, longitudeIn, longitudeNotIn, workPlanIdGreaterThan, workPlanIdLessThan, workPlanIdGreaterThanOrEqual, workPlanIdLessThanOrEqual, workPlanIdEquals, workPlanIdNotEquals, workPlanIdSpecified, workPlanIdIn, workPlanIdNotIn, auditorIdGreaterThan, auditorIdLessThan, auditorIdGreaterThanOrEqual, auditorIdLessThanOrEqual, auditorIdEquals, auditorIdNotEquals, auditorIdSpecified, auditorIdIn, auditorIdNotIn, distinct)



### Example

```ts
import {
  Configuration,
  MilestoneAuditResourceApi,
} from '';
import type { CountMilestoneAuditsRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new MilestoneAuditResourceApi();

  const body = {
    // number (optional)
    idGreaterThan: 789,
    // number (optional)
    idLessThan: 789,
    // number (optional)
    idGreaterThanOrEqual: 789,
    // number (optional)
    idLessThanOrEqual: 789,
    // number (optional)
    idEquals: 789,
    // number (optional)
    idNotEquals: 789,
    // boolean (optional)
    idSpecified: true,
    // Array<number> (optional)
    idIn: ...,
    // Array<number> (optional)
    idNotIn: ...,
    // string (optional)
    verifiedMilestoneContains: verifiedMilestoneContains_example,
    // string (optional)
    verifiedMilestoneDoesNotContain: verifiedMilestoneDoesNotContain_example,
    // string (optional)
    verifiedMilestoneEquals: verifiedMilestoneEquals_example,
    // string (optional)
    verifiedMilestoneNotEquals: verifiedMilestoneNotEquals_example,
    // boolean (optional)
    verifiedMilestoneSpecified: true,
    // Array<string> (optional)
    verifiedMilestoneIn: ...,
    // Array<string> (optional)
    verifiedMilestoneNotIn: ...,
    // boolean (optional)
    isSatisfactoryEquals: true,
    // boolean (optional)
    isSatisfactoryNotEquals: true,
    // boolean (optional)
    isSatisfactorySpecified: true,
    // Array<boolean> (optional)
    isSatisfactoryIn: ...,
    // Array<boolean> (optional)
    isSatisfactoryNotIn: ...,
    // Date (optional)
    auditDateGreaterThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    auditDateLessThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    auditDateGreaterThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    auditDateLessThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    auditDateEquals: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    auditDateNotEquals: 2013-10-20T19:20:30+01:00,
    // boolean (optional)
    auditDateSpecified: true,
    // Array<Date> (optional)
    auditDateIn: ...,
    // Array<Date> (optional)
    auditDateNotIn: ...,
    // number (optional)
    latitudeGreaterThan: 1.2,
    // number (optional)
    latitudeLessThan: 1.2,
    // number (optional)
    latitudeGreaterThanOrEqual: 1.2,
    // number (optional)
    latitudeLessThanOrEqual: 1.2,
    // number (optional)
    latitudeEquals: 1.2,
    // number (optional)
    latitudeNotEquals: 1.2,
    // boolean (optional)
    latitudeSpecified: true,
    // Array<number> (optional)
    latitudeIn: ...,
    // Array<number> (optional)
    latitudeNotIn: ...,
    // number (optional)
    longitudeGreaterThan: 1.2,
    // number (optional)
    longitudeLessThan: 1.2,
    // number (optional)
    longitudeGreaterThanOrEqual: 1.2,
    // number (optional)
    longitudeLessThanOrEqual: 1.2,
    // number (optional)
    longitudeEquals: 1.2,
    // number (optional)
    longitudeNotEquals: 1.2,
    // boolean (optional)
    longitudeSpecified: true,
    // Array<number> (optional)
    longitudeIn: ...,
    // Array<number> (optional)
    longitudeNotIn: ...,
    // number (optional)
    workPlanIdGreaterThan: 789,
    // number (optional)
    workPlanIdLessThan: 789,
    // number (optional)
    workPlanIdGreaterThanOrEqual: 789,
    // number (optional)
    workPlanIdLessThanOrEqual: 789,
    // number (optional)
    workPlanIdEquals: 789,
    // number (optional)
    workPlanIdNotEquals: 789,
    // boolean (optional)
    workPlanIdSpecified: true,
    // Array<number> (optional)
    workPlanIdIn: ...,
    // Array<number> (optional)
    workPlanIdNotIn: ...,
    // number (optional)
    auditorIdGreaterThan: 789,
    // number (optional)
    auditorIdLessThan: 789,
    // number (optional)
    auditorIdGreaterThanOrEqual: 789,
    // number (optional)
    auditorIdLessThanOrEqual: 789,
    // number (optional)
    auditorIdEquals: 789,
    // number (optional)
    auditorIdNotEquals: 789,
    // boolean (optional)
    auditorIdSpecified: true,
    // Array<number> (optional)
    auditorIdIn: ...,
    // Array<number> (optional)
    auditorIdNotIn: ...,
    // boolean (optional)
    distinct: true,
  } satisfies CountMilestoneAuditsRequest;

  try {
    const data = await api.countMilestoneAudits(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **idGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **idLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **idGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **idLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **idEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **idNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **idSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **idIn** | `Array<number>` |  | [Optional] |
| **idNotIn** | `Array<number>` |  | [Optional] |
| **verifiedMilestoneContains** | `string` |  | [Optional] [Defaults to `undefined`] |
| **verifiedMilestoneDoesNotContain** | `string` |  | [Optional] [Defaults to `undefined`] |
| **verifiedMilestoneEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **verifiedMilestoneNotEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **verifiedMilestoneSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **verifiedMilestoneIn** | `Array<string>` |  | [Optional] |
| **verifiedMilestoneNotIn** | `Array<string>` |  | [Optional] |
| **isSatisfactoryEquals** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **isSatisfactoryNotEquals** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **isSatisfactorySpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **isSatisfactoryIn** | `Array<boolean>` |  | [Optional] |
| **isSatisfactoryNotIn** | `Array<boolean>` |  | [Optional] |
| **auditDateGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **auditDateLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **auditDateGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **auditDateLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **auditDateEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **auditDateNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **auditDateSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **auditDateIn** | `Array<Date>` |  | [Optional] |
| **auditDateNotIn** | `Array<Date>` |  | [Optional] |
| **latitudeGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **latitudeLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **latitudeGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **latitudeLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **latitudeEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **latitudeNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **latitudeSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **latitudeIn** | `Array<number>` |  | [Optional] |
| **latitudeNotIn** | `Array<number>` |  | [Optional] |
| **longitudeGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **longitudeLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **longitudeGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **longitudeLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **longitudeEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **longitudeNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **longitudeSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **longitudeIn** | `Array<number>` |  | [Optional] |
| **longitudeNotIn** | `Array<number>` |  | [Optional] |
| **workPlanIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdIn** | `Array<number>` |  | [Optional] |
| **workPlanIdNotIn** | `Array<number>` |  | [Optional] |
| **auditorIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdIn** | `Array<number>` |  | [Optional] |
| **auditorIdNotIn** | `Array<number>` |  | [Optional] |
| **distinct** | `boolean` |  | [Optional] [Defaults to `undefined`] |

### Return type

**number**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `*/*`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## createMilestoneAudit

> MilestoneAuditDTO createMilestoneAudit(milestoneAuditDTO)



### Example

```ts
import {
  Configuration,
  MilestoneAuditResourceApi,
} from '';
import type { CreateMilestoneAuditRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new MilestoneAuditResourceApi();

  const body = {
    // MilestoneAuditDTO
    milestoneAuditDTO: ...,
  } satisfies CreateMilestoneAuditRequest;

  try {
    const data = await api.createMilestoneAudit(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **milestoneAuditDTO** | [MilestoneAuditDTO](MilestoneAuditDTO.md) |  | |

### Return type

[**MilestoneAuditDTO**](MilestoneAuditDTO.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `*/*`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## deleteMilestoneAudit

> deleteMilestoneAudit(id)



### Example

```ts
import {
  Configuration,
  MilestoneAuditResourceApi,
} from '';
import type { DeleteMilestoneAuditRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new MilestoneAuditResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies DeleteMilestoneAuditRequest;

  try {
    const data = await api.deleteMilestoneAudit(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | `number` |  | [Defaults to `undefined`] |

### Return type

`void` (Empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: Not defined


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getAllMilestoneAudits

> Array&lt;MilestoneAuditDTO&gt; getAllMilestoneAudits(idGreaterThan, idLessThan, idGreaterThanOrEqual, idLessThanOrEqual, idEquals, idNotEquals, idSpecified, idIn, idNotIn, verifiedMilestoneContains, verifiedMilestoneDoesNotContain, verifiedMilestoneEquals, verifiedMilestoneNotEquals, verifiedMilestoneSpecified, verifiedMilestoneIn, verifiedMilestoneNotIn, isSatisfactoryEquals, isSatisfactoryNotEquals, isSatisfactorySpecified, isSatisfactoryIn, isSatisfactoryNotIn, auditDateGreaterThan, auditDateLessThan, auditDateGreaterThanOrEqual, auditDateLessThanOrEqual, auditDateEquals, auditDateNotEquals, auditDateSpecified, auditDateIn, auditDateNotIn, latitudeGreaterThan, latitudeLessThan, latitudeGreaterThanOrEqual, latitudeLessThanOrEqual, latitudeEquals, latitudeNotEquals, latitudeSpecified, latitudeIn, latitudeNotIn, longitudeGreaterThan, longitudeLessThan, longitudeGreaterThanOrEqual, longitudeLessThanOrEqual, longitudeEquals, longitudeNotEquals, longitudeSpecified, longitudeIn, longitudeNotIn, workPlanIdGreaterThan, workPlanIdLessThan, workPlanIdGreaterThanOrEqual, workPlanIdLessThanOrEqual, workPlanIdEquals, workPlanIdNotEquals, workPlanIdSpecified, workPlanIdIn, workPlanIdNotIn, auditorIdGreaterThan, auditorIdLessThan, auditorIdGreaterThanOrEqual, auditorIdLessThanOrEqual, auditorIdEquals, auditorIdNotEquals, auditorIdSpecified, auditorIdIn, auditorIdNotIn, distinct, page, size, sort)



### Example

```ts
import {
  Configuration,
  MilestoneAuditResourceApi,
} from '';
import type { GetAllMilestoneAuditsRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new MilestoneAuditResourceApi();

  const body = {
    // number (optional)
    idGreaterThan: 789,
    // number (optional)
    idLessThan: 789,
    // number (optional)
    idGreaterThanOrEqual: 789,
    // number (optional)
    idLessThanOrEqual: 789,
    // number (optional)
    idEquals: 789,
    // number (optional)
    idNotEquals: 789,
    // boolean (optional)
    idSpecified: true,
    // Array<number> (optional)
    idIn: ...,
    // Array<number> (optional)
    idNotIn: ...,
    // string (optional)
    verifiedMilestoneContains: verifiedMilestoneContains_example,
    // string (optional)
    verifiedMilestoneDoesNotContain: verifiedMilestoneDoesNotContain_example,
    // string (optional)
    verifiedMilestoneEquals: verifiedMilestoneEquals_example,
    // string (optional)
    verifiedMilestoneNotEquals: verifiedMilestoneNotEquals_example,
    // boolean (optional)
    verifiedMilestoneSpecified: true,
    // Array<string> (optional)
    verifiedMilestoneIn: ...,
    // Array<string> (optional)
    verifiedMilestoneNotIn: ...,
    // boolean (optional)
    isSatisfactoryEquals: true,
    // boolean (optional)
    isSatisfactoryNotEquals: true,
    // boolean (optional)
    isSatisfactorySpecified: true,
    // Array<boolean> (optional)
    isSatisfactoryIn: ...,
    // Array<boolean> (optional)
    isSatisfactoryNotIn: ...,
    // Date (optional)
    auditDateGreaterThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    auditDateLessThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    auditDateGreaterThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    auditDateLessThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    auditDateEquals: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    auditDateNotEquals: 2013-10-20T19:20:30+01:00,
    // boolean (optional)
    auditDateSpecified: true,
    // Array<Date> (optional)
    auditDateIn: ...,
    // Array<Date> (optional)
    auditDateNotIn: ...,
    // number (optional)
    latitudeGreaterThan: 1.2,
    // number (optional)
    latitudeLessThan: 1.2,
    // number (optional)
    latitudeGreaterThanOrEqual: 1.2,
    // number (optional)
    latitudeLessThanOrEqual: 1.2,
    // number (optional)
    latitudeEquals: 1.2,
    // number (optional)
    latitudeNotEquals: 1.2,
    // boolean (optional)
    latitudeSpecified: true,
    // Array<number> (optional)
    latitudeIn: ...,
    // Array<number> (optional)
    latitudeNotIn: ...,
    // number (optional)
    longitudeGreaterThan: 1.2,
    // number (optional)
    longitudeLessThan: 1.2,
    // number (optional)
    longitudeGreaterThanOrEqual: 1.2,
    // number (optional)
    longitudeLessThanOrEqual: 1.2,
    // number (optional)
    longitudeEquals: 1.2,
    // number (optional)
    longitudeNotEquals: 1.2,
    // boolean (optional)
    longitudeSpecified: true,
    // Array<number> (optional)
    longitudeIn: ...,
    // Array<number> (optional)
    longitudeNotIn: ...,
    // number (optional)
    workPlanIdGreaterThan: 789,
    // number (optional)
    workPlanIdLessThan: 789,
    // number (optional)
    workPlanIdGreaterThanOrEqual: 789,
    // number (optional)
    workPlanIdLessThanOrEqual: 789,
    // number (optional)
    workPlanIdEquals: 789,
    // number (optional)
    workPlanIdNotEquals: 789,
    // boolean (optional)
    workPlanIdSpecified: true,
    // Array<number> (optional)
    workPlanIdIn: ...,
    // Array<number> (optional)
    workPlanIdNotIn: ...,
    // number (optional)
    auditorIdGreaterThan: 789,
    // number (optional)
    auditorIdLessThan: 789,
    // number (optional)
    auditorIdGreaterThanOrEqual: 789,
    // number (optional)
    auditorIdLessThanOrEqual: 789,
    // number (optional)
    auditorIdEquals: 789,
    // number (optional)
    auditorIdNotEquals: 789,
    // boolean (optional)
    auditorIdSpecified: true,
    // Array<number> (optional)
    auditorIdIn: ...,
    // Array<number> (optional)
    auditorIdNotIn: ...,
    // boolean (optional)
    distinct: true,
    // number | Zero-based page index (0..N) (optional)
    page: 56,
    // number | The size of the page to be returned (optional)
    size: 56,
    // Array<string> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. (optional)
    sort: ...,
  } satisfies GetAllMilestoneAuditsRequest;

  try {
    const data = await api.getAllMilestoneAudits(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **idGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **idLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **idGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **idLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **idEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **idNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **idSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **idIn** | `Array<number>` |  | [Optional] |
| **idNotIn** | `Array<number>` |  | [Optional] |
| **verifiedMilestoneContains** | `string` |  | [Optional] [Defaults to `undefined`] |
| **verifiedMilestoneDoesNotContain** | `string` |  | [Optional] [Defaults to `undefined`] |
| **verifiedMilestoneEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **verifiedMilestoneNotEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **verifiedMilestoneSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **verifiedMilestoneIn** | `Array<string>` |  | [Optional] |
| **verifiedMilestoneNotIn** | `Array<string>` |  | [Optional] |
| **isSatisfactoryEquals** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **isSatisfactoryNotEquals** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **isSatisfactorySpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **isSatisfactoryIn** | `Array<boolean>` |  | [Optional] |
| **isSatisfactoryNotIn** | `Array<boolean>` |  | [Optional] |
| **auditDateGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **auditDateLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **auditDateGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **auditDateLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **auditDateEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **auditDateNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **auditDateSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **auditDateIn** | `Array<Date>` |  | [Optional] |
| **auditDateNotIn** | `Array<Date>` |  | [Optional] |
| **latitudeGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **latitudeLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **latitudeGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **latitudeLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **latitudeEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **latitudeNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **latitudeSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **latitudeIn** | `Array<number>` |  | [Optional] |
| **latitudeNotIn** | `Array<number>` |  | [Optional] |
| **longitudeGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **longitudeLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **longitudeGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **longitudeLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **longitudeEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **longitudeNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **longitudeSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **longitudeIn** | `Array<number>` |  | [Optional] |
| **longitudeNotIn** | `Array<number>` |  | [Optional] |
| **workPlanIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdIn** | `Array<number>` |  | [Optional] |
| **workPlanIdNotIn** | `Array<number>` |  | [Optional] |
| **auditorIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **auditorIdIn** | `Array<number>` |  | [Optional] |
| **auditorIdNotIn** | `Array<number>` |  | [Optional] |
| **distinct** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **page** | `number` | Zero-based page index (0..N) | [Optional] [Defaults to `0`] |
| **size** | `number` | The size of the page to be returned | [Optional] [Defaults to `20`] |
| **sort** | `Array<string>` | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [Optional] |

### Return type

[**Array&lt;MilestoneAuditDTO&gt;**](MilestoneAuditDTO.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `*/*`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## getMilestoneAudit

> MilestoneAuditDTO getMilestoneAudit(id)



### Example

```ts
import {
  Configuration,
  MilestoneAuditResourceApi,
} from '';
import type { GetMilestoneAuditRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new MilestoneAuditResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies GetMilestoneAuditRequest;

  try {
    const data = await api.getMilestoneAudit(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | `number` |  | [Defaults to `undefined`] |

### Return type

[**MilestoneAuditDTO**](MilestoneAuditDTO.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `*/*`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## partialUpdateMilestoneAudit

> MilestoneAuditDTO partialUpdateMilestoneAudit(id, milestoneAuditDTO)



### Example

```ts
import {
  Configuration,
  MilestoneAuditResourceApi,
} from '';
import type { PartialUpdateMilestoneAuditRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new MilestoneAuditResourceApi();

  const body = {
    // number
    id: 789,
    // MilestoneAuditDTO
    milestoneAuditDTO: ...,
  } satisfies PartialUpdateMilestoneAuditRequest;

  try {
    const data = await api.partialUpdateMilestoneAudit(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | `number` |  | [Defaults to `undefined`] |
| **milestoneAuditDTO** | [MilestoneAuditDTO](MilestoneAuditDTO.md) |  | |

### Return type

[**MilestoneAuditDTO**](MilestoneAuditDTO.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: `application/json`, `application/merge-patch+json`
- **Accept**: `*/*`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## updateMilestoneAudit

> MilestoneAuditDTO updateMilestoneAudit(id, milestoneAuditDTO)



### Example

```ts
import {
  Configuration,
  MilestoneAuditResourceApi,
} from '';
import type { UpdateMilestoneAuditRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new MilestoneAuditResourceApi();

  const body = {
    // number
    id: 789,
    // MilestoneAuditDTO
    milestoneAuditDTO: ...,
  } satisfies UpdateMilestoneAuditRequest;

  try {
    const data = await api.updateMilestoneAudit(body);
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | `number` |  | [Defaults to `undefined`] |
| **milestoneAuditDTO** | [MilestoneAuditDTO](MilestoneAuditDTO.md) |  | |

### Return type

[**MilestoneAuditDTO**](MilestoneAuditDTO.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `*/*`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

