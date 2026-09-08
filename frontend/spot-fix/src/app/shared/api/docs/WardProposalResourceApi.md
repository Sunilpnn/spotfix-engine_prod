# WardProposalResourceApi

All URIs are relative to *http://localhost:8081*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**countWardProposals**](WardProposalResourceApi.md#countwardproposals) | **GET** /api/ward-proposals/count |  |
| [**createWardProposal**](WardProposalResourceApi.md#createwardproposal) | **POST** /api/ward-proposals |  |
| [**deleteWardProposal**](WardProposalResourceApi.md#deletewardproposal) | **DELETE** /api/ward-proposals/{id} |  |
| [**getAllWardProposals**](WardProposalResourceApi.md#getallwardproposals) | **GET** /api/ward-proposals |  |
| [**getWardProposal**](WardProposalResourceApi.md#getwardproposal) | **GET** /api/ward-proposals/{id} |  |
| [**partialUpdateWardProposal**](WardProposalResourceApi.md#partialupdatewardproposal) | **PATCH** /api/ward-proposals/{id} |  |
| [**updateWardProposal**](WardProposalResourceApi.md#updatewardproposal) | **PUT** /api/ward-proposals/{id} |  |



## countWardProposals

> number countWardProposals(idGreaterThan, idLessThan, idGreaterThanOrEqual, idLessThanOrEqual, idEquals, idNotEquals, idSpecified, idIn, idNotIn, titleContains, titleDoesNotContain, titleEquals, titleNotEquals, titleSpecified, titleIn, titleNotIn, categoryEquals, categoryNotEquals, categorySpecified, categoryIn, categoryNotIn, estimatedCostGreaterThan, estimatedCostLessThan, estimatedCostGreaterThanOrEqual, estimatedCostLessThanOrEqual, estimatedCostEquals, estimatedCostNotEquals, estimatedCostSpecified, estimatedCostIn, estimatedCostNotIn, statusEquals, statusNotEquals, statusSpecified, statusIn, statusNotIn, wardSabhaEligibleEquals, wardSabhaEligibleNotEquals, wardSabhaEligibleSpecified, wardSabhaEligibleIn, wardSabhaEligibleNotIn, supportCountGreaterThan, supportCountLessThan, supportCountGreaterThanOrEqual, supportCountLessThanOrEqual, supportCountEquals, supportCountNotEquals, supportCountSpecified, supportCountIn, supportCountNotIn, createdDateGreaterThan, createdDateLessThan, createdDateGreaterThanOrEqual, createdDateLessThanOrEqual, createdDateEquals, createdDateNotEquals, createdDateSpecified, createdDateIn, createdDateNotIn, deadlineGreaterThan, deadlineLessThan, deadlineGreaterThanOrEqual, deadlineLessThanOrEqual, deadlineEquals, deadlineNotEquals, deadlineSpecified, deadlineIn, deadlineNotIn, wardIdGreaterThan, wardIdLessThan, wardIdGreaterThanOrEqual, wardIdLessThanOrEqual, wardIdEquals, wardIdNotEquals, wardIdSpecified, wardIdIn, wardIdNotIn, proposerIdGreaterThan, proposerIdLessThan, proposerIdGreaterThanOrEqual, proposerIdLessThanOrEqual, proposerIdEquals, proposerIdNotEquals, proposerIdSpecified, proposerIdIn, proposerIdNotIn, distinct)



### Example

```ts
import {
  Configuration,
  WardProposalResourceApi,
} from '';
import type { CountWardProposalsRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardProposalResourceApi();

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
    titleContains: titleContains_example,
    // string (optional)
    titleDoesNotContain: titleDoesNotContain_example,
    // string (optional)
    titleEquals: titleEquals_example,
    // string (optional)
    titleNotEquals: titleNotEquals_example,
    // boolean (optional)
    titleSpecified: true,
    // Array<string> (optional)
    titleIn: ...,
    // Array<string> (optional)
    titleNotIn: ...,
    // 'ROAD_DAMAGE' | 'WATER_SUPPLY' | 'STREET_LIGHT' | 'DRAINAGE' | 'GARBAGE' | 'ELECTRICITY' | 'TREE' | 'HEALTH_AND_SANITATION' | 'PUBLIC_INFRASTRUCTURE' | 'OTHER' (optional)
    categoryEquals: categoryEquals_example,
    // 'ROAD_DAMAGE' | 'WATER_SUPPLY' | 'STREET_LIGHT' | 'DRAINAGE' | 'GARBAGE' | 'ELECTRICITY' | 'TREE' | 'HEALTH_AND_SANITATION' | 'PUBLIC_INFRASTRUCTURE' | 'OTHER' (optional)
    categoryNotEquals: categoryNotEquals_example,
    // boolean (optional)
    categorySpecified: true,
    // Array<'ROAD_DAMAGE' | 'WATER_SUPPLY' | 'STREET_LIGHT' | 'DRAINAGE' | 'GARBAGE' | 'ELECTRICITY' | 'TREE' | 'HEALTH_AND_SANITATION' | 'PUBLIC_INFRASTRUCTURE' | 'OTHER'> (optional)
    categoryIn: ...,
    // Array<'ROAD_DAMAGE' | 'WATER_SUPPLY' | 'STREET_LIGHT' | 'DRAINAGE' | 'GARBAGE' | 'ELECTRICITY' | 'TREE' | 'HEALTH_AND_SANITATION' | 'PUBLIC_INFRASTRUCTURE' | 'OTHER'> (optional)
    categoryNotIn: ...,
    // number (optional)
    estimatedCostGreaterThan: 8.14,
    // number (optional)
    estimatedCostLessThan: 8.14,
    // number (optional)
    estimatedCostGreaterThanOrEqual: 8.14,
    // number (optional)
    estimatedCostLessThanOrEqual: 8.14,
    // number (optional)
    estimatedCostEquals: 8.14,
    // number (optional)
    estimatedCostNotEquals: 8.14,
    // boolean (optional)
    estimatedCostSpecified: true,
    // Array<number> (optional)
    estimatedCostIn: ...,
    // Array<number> (optional)
    estimatedCostNotIn: ...,
    // 'DRAFT' | 'GATHERING_SUPPORT' | 'SUBMITTED_TO_WARD_SABHA' | 'AGENDA_APPROVED' | 'SANCTIONED' | 'REJECTED' | 'COMPLETED' (optional)
    statusEquals: statusEquals_example,
    // 'DRAFT' | 'GATHERING_SUPPORT' | 'SUBMITTED_TO_WARD_SABHA' | 'AGENDA_APPROVED' | 'SANCTIONED' | 'REJECTED' | 'COMPLETED' (optional)
    statusNotEquals: statusNotEquals_example,
    // boolean (optional)
    statusSpecified: true,
    // Array<'DRAFT' | 'GATHERING_SUPPORT' | 'SUBMITTED_TO_WARD_SABHA' | 'AGENDA_APPROVED' | 'SANCTIONED' | 'REJECTED' | 'COMPLETED'> (optional)
    statusIn: ...,
    // Array<'DRAFT' | 'GATHERING_SUPPORT' | 'SUBMITTED_TO_WARD_SABHA' | 'AGENDA_APPROVED' | 'SANCTIONED' | 'REJECTED' | 'COMPLETED'> (optional)
    statusNotIn: ...,
    // boolean (optional)
    wardSabhaEligibleEquals: true,
    // boolean (optional)
    wardSabhaEligibleNotEquals: true,
    // boolean (optional)
    wardSabhaEligibleSpecified: true,
    // Array<boolean> (optional)
    wardSabhaEligibleIn: ...,
    // Array<boolean> (optional)
    wardSabhaEligibleNotIn: ...,
    // number (optional)
    supportCountGreaterThan: 56,
    // number (optional)
    supportCountLessThan: 56,
    // number (optional)
    supportCountGreaterThanOrEqual: 56,
    // number (optional)
    supportCountLessThanOrEqual: 56,
    // number (optional)
    supportCountEquals: 56,
    // number (optional)
    supportCountNotEquals: 56,
    // boolean (optional)
    supportCountSpecified: true,
    // Array<number> (optional)
    supportCountIn: ...,
    // Array<number> (optional)
    supportCountNotIn: ...,
    // Date (optional)
    createdDateGreaterThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    createdDateLessThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    createdDateGreaterThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    createdDateLessThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    createdDateEquals: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    createdDateNotEquals: 2013-10-20T19:20:30+01:00,
    // boolean (optional)
    createdDateSpecified: true,
    // Array<Date> (optional)
    createdDateIn: ...,
    // Array<Date> (optional)
    createdDateNotIn: ...,
    // Date (optional)
    deadlineGreaterThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    deadlineLessThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    deadlineGreaterThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    deadlineLessThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    deadlineEquals: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    deadlineNotEquals: 2013-10-20T19:20:30+01:00,
    // boolean (optional)
    deadlineSpecified: true,
    // Array<Date> (optional)
    deadlineIn: ...,
    // Array<Date> (optional)
    deadlineNotIn: ...,
    // number (optional)
    wardIdGreaterThan: 789,
    // number (optional)
    wardIdLessThan: 789,
    // number (optional)
    wardIdGreaterThanOrEqual: 789,
    // number (optional)
    wardIdLessThanOrEqual: 789,
    // number (optional)
    wardIdEquals: 789,
    // number (optional)
    wardIdNotEquals: 789,
    // boolean (optional)
    wardIdSpecified: true,
    // Array<number> (optional)
    wardIdIn: ...,
    // Array<number> (optional)
    wardIdNotIn: ...,
    // number (optional)
    proposerIdGreaterThan: 789,
    // number (optional)
    proposerIdLessThan: 789,
    // number (optional)
    proposerIdGreaterThanOrEqual: 789,
    // number (optional)
    proposerIdLessThanOrEqual: 789,
    // number (optional)
    proposerIdEquals: 789,
    // number (optional)
    proposerIdNotEquals: 789,
    // boolean (optional)
    proposerIdSpecified: true,
    // Array<number> (optional)
    proposerIdIn: ...,
    // Array<number> (optional)
    proposerIdNotIn: ...,
    // boolean (optional)
    distinct: true,
  } satisfies CountWardProposalsRequest;

  try {
    const data = await api.countWardProposals(body);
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
| **titleContains** | `string` |  | [Optional] [Defaults to `undefined`] |
| **titleDoesNotContain** | `string` |  | [Optional] [Defaults to `undefined`] |
| **titleEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **titleNotEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **titleSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **titleIn** | `Array<string>` |  | [Optional] |
| **titleNotIn** | `Array<string>` |  | [Optional] |
| **categoryEquals** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Defaults to `undefined`] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **categoryNotEquals** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Defaults to `undefined`] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **categorySpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **categoryIn** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **categoryNotIn** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **estimatedCostGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostIn** | `Array<number>` |  | [Optional] |
| **estimatedCostNotIn** | `Array<number>` |  | [Optional] |
| **statusEquals** | `DRAFT`, `GATHERING_SUPPORT`, `SUBMITTED_TO_WARD_SABHA`, `AGENDA_APPROVED`, `SANCTIONED`, `REJECTED`, `COMPLETED` |  | [Optional] [Defaults to `undefined`] [Enum: DRAFT, GATHERING_SUPPORT, SUBMITTED_TO_WARD_SABHA, AGENDA_APPROVED, SANCTIONED, REJECTED, COMPLETED] |
| **statusNotEquals** | `DRAFT`, `GATHERING_SUPPORT`, `SUBMITTED_TO_WARD_SABHA`, `AGENDA_APPROVED`, `SANCTIONED`, `REJECTED`, `COMPLETED` |  | [Optional] [Defaults to `undefined`] [Enum: DRAFT, GATHERING_SUPPORT, SUBMITTED_TO_WARD_SABHA, AGENDA_APPROVED, SANCTIONED, REJECTED, COMPLETED] |
| **statusSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **statusIn** | `DRAFT`, `GATHERING_SUPPORT`, `SUBMITTED_TO_WARD_SABHA`, `AGENDA_APPROVED`, `SANCTIONED`, `REJECTED`, `COMPLETED` |  | [Optional] [Enum: DRAFT, GATHERING_SUPPORT, SUBMITTED_TO_WARD_SABHA, AGENDA_APPROVED, SANCTIONED, REJECTED, COMPLETED] |
| **statusNotIn** | `DRAFT`, `GATHERING_SUPPORT`, `SUBMITTED_TO_WARD_SABHA`, `AGENDA_APPROVED`, `SANCTIONED`, `REJECTED`, `COMPLETED` |  | [Optional] [Enum: DRAFT, GATHERING_SUPPORT, SUBMITTED_TO_WARD_SABHA, AGENDA_APPROVED, SANCTIONED, REJECTED, COMPLETED] |
| **wardSabhaEligibleEquals** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **wardSabhaEligibleNotEquals** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **wardSabhaEligibleSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **wardSabhaEligibleIn** | `Array<boolean>` |  | [Optional] |
| **wardSabhaEligibleNotIn** | `Array<boolean>` |  | [Optional] |
| **supportCountGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **supportCountLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **supportCountGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **supportCountLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **supportCountEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **supportCountNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **supportCountSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **supportCountIn** | `Array<number>` |  | [Optional] |
| **supportCountNotIn** | `Array<number>` |  | [Optional] |
| **createdDateGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **createdDateIn** | `Array<Date>` |  | [Optional] |
| **createdDateNotIn** | `Array<Date>` |  | [Optional] |
| **deadlineGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **deadlineLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **deadlineGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **deadlineLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **deadlineEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **deadlineNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **deadlineSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **deadlineIn** | `Array<Date>` |  | [Optional] |
| **deadlineNotIn** | `Array<Date>` |  | [Optional] |
| **wardIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **wardIdIn** | `Array<number>` |  | [Optional] |
| **wardIdNotIn** | `Array<number>` |  | [Optional] |
| **proposerIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdIn** | `Array<number>` |  | [Optional] |
| **proposerIdNotIn** | `Array<number>` |  | [Optional] |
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


## createWardProposal

> WardProposalDTO createWardProposal(wardProposalDTO)



### Example

```ts
import {
  Configuration,
  WardProposalResourceApi,
} from '';
import type { CreateWardProposalRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardProposalResourceApi();

  const body = {
    // WardProposalDTO
    wardProposalDTO: ...,
  } satisfies CreateWardProposalRequest;

  try {
    const data = await api.createWardProposal(body);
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
| **wardProposalDTO** | [WardProposalDTO](WardProposalDTO.md) |  | |

### Return type

[**WardProposalDTO**](WardProposalDTO.md)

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


## deleteWardProposal

> deleteWardProposal(id)



### Example

```ts
import {
  Configuration,
  WardProposalResourceApi,
} from '';
import type { DeleteWardProposalRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardProposalResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies DeleteWardProposalRequest;

  try {
    const data = await api.deleteWardProposal(body);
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


## getAllWardProposals

> Array&lt;WardProposalDTO&gt; getAllWardProposals(idGreaterThan, idLessThan, idGreaterThanOrEqual, idLessThanOrEqual, idEquals, idNotEquals, idSpecified, idIn, idNotIn, titleContains, titleDoesNotContain, titleEquals, titleNotEquals, titleSpecified, titleIn, titleNotIn, categoryEquals, categoryNotEquals, categorySpecified, categoryIn, categoryNotIn, estimatedCostGreaterThan, estimatedCostLessThan, estimatedCostGreaterThanOrEqual, estimatedCostLessThanOrEqual, estimatedCostEquals, estimatedCostNotEquals, estimatedCostSpecified, estimatedCostIn, estimatedCostNotIn, statusEquals, statusNotEquals, statusSpecified, statusIn, statusNotIn, wardSabhaEligibleEquals, wardSabhaEligibleNotEquals, wardSabhaEligibleSpecified, wardSabhaEligibleIn, wardSabhaEligibleNotIn, supportCountGreaterThan, supportCountLessThan, supportCountGreaterThanOrEqual, supportCountLessThanOrEqual, supportCountEquals, supportCountNotEquals, supportCountSpecified, supportCountIn, supportCountNotIn, createdDateGreaterThan, createdDateLessThan, createdDateGreaterThanOrEqual, createdDateLessThanOrEqual, createdDateEquals, createdDateNotEquals, createdDateSpecified, createdDateIn, createdDateNotIn, deadlineGreaterThan, deadlineLessThan, deadlineGreaterThanOrEqual, deadlineLessThanOrEqual, deadlineEquals, deadlineNotEquals, deadlineSpecified, deadlineIn, deadlineNotIn, wardIdGreaterThan, wardIdLessThan, wardIdGreaterThanOrEqual, wardIdLessThanOrEqual, wardIdEquals, wardIdNotEquals, wardIdSpecified, wardIdIn, wardIdNotIn, proposerIdGreaterThan, proposerIdLessThan, proposerIdGreaterThanOrEqual, proposerIdLessThanOrEqual, proposerIdEquals, proposerIdNotEquals, proposerIdSpecified, proposerIdIn, proposerIdNotIn, distinct, page, size, sort)



### Example

```ts
import {
  Configuration,
  WardProposalResourceApi,
} from '';
import type { GetAllWardProposalsRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardProposalResourceApi();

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
    titleContains: titleContains_example,
    // string (optional)
    titleDoesNotContain: titleDoesNotContain_example,
    // string (optional)
    titleEquals: titleEquals_example,
    // string (optional)
    titleNotEquals: titleNotEquals_example,
    // boolean (optional)
    titleSpecified: true,
    // Array<string> (optional)
    titleIn: ...,
    // Array<string> (optional)
    titleNotIn: ...,
    // 'ROAD_DAMAGE' | 'WATER_SUPPLY' | 'STREET_LIGHT' | 'DRAINAGE' | 'GARBAGE' | 'ELECTRICITY' | 'TREE' | 'HEALTH_AND_SANITATION' | 'PUBLIC_INFRASTRUCTURE' | 'OTHER' (optional)
    categoryEquals: categoryEquals_example,
    // 'ROAD_DAMAGE' | 'WATER_SUPPLY' | 'STREET_LIGHT' | 'DRAINAGE' | 'GARBAGE' | 'ELECTRICITY' | 'TREE' | 'HEALTH_AND_SANITATION' | 'PUBLIC_INFRASTRUCTURE' | 'OTHER' (optional)
    categoryNotEquals: categoryNotEquals_example,
    // boolean (optional)
    categorySpecified: true,
    // Array<'ROAD_DAMAGE' | 'WATER_SUPPLY' | 'STREET_LIGHT' | 'DRAINAGE' | 'GARBAGE' | 'ELECTRICITY' | 'TREE' | 'HEALTH_AND_SANITATION' | 'PUBLIC_INFRASTRUCTURE' | 'OTHER'> (optional)
    categoryIn: ...,
    // Array<'ROAD_DAMAGE' | 'WATER_SUPPLY' | 'STREET_LIGHT' | 'DRAINAGE' | 'GARBAGE' | 'ELECTRICITY' | 'TREE' | 'HEALTH_AND_SANITATION' | 'PUBLIC_INFRASTRUCTURE' | 'OTHER'> (optional)
    categoryNotIn: ...,
    // number (optional)
    estimatedCostGreaterThan: 8.14,
    // number (optional)
    estimatedCostLessThan: 8.14,
    // number (optional)
    estimatedCostGreaterThanOrEqual: 8.14,
    // number (optional)
    estimatedCostLessThanOrEqual: 8.14,
    // number (optional)
    estimatedCostEquals: 8.14,
    // number (optional)
    estimatedCostNotEquals: 8.14,
    // boolean (optional)
    estimatedCostSpecified: true,
    // Array<number> (optional)
    estimatedCostIn: ...,
    // Array<number> (optional)
    estimatedCostNotIn: ...,
    // 'DRAFT' | 'GATHERING_SUPPORT' | 'SUBMITTED_TO_WARD_SABHA' | 'AGENDA_APPROVED' | 'SANCTIONED' | 'REJECTED' | 'COMPLETED' (optional)
    statusEquals: statusEquals_example,
    // 'DRAFT' | 'GATHERING_SUPPORT' | 'SUBMITTED_TO_WARD_SABHA' | 'AGENDA_APPROVED' | 'SANCTIONED' | 'REJECTED' | 'COMPLETED' (optional)
    statusNotEquals: statusNotEquals_example,
    // boolean (optional)
    statusSpecified: true,
    // Array<'DRAFT' | 'GATHERING_SUPPORT' | 'SUBMITTED_TO_WARD_SABHA' | 'AGENDA_APPROVED' | 'SANCTIONED' | 'REJECTED' | 'COMPLETED'> (optional)
    statusIn: ...,
    // Array<'DRAFT' | 'GATHERING_SUPPORT' | 'SUBMITTED_TO_WARD_SABHA' | 'AGENDA_APPROVED' | 'SANCTIONED' | 'REJECTED' | 'COMPLETED'> (optional)
    statusNotIn: ...,
    // boolean (optional)
    wardSabhaEligibleEquals: true,
    // boolean (optional)
    wardSabhaEligibleNotEquals: true,
    // boolean (optional)
    wardSabhaEligibleSpecified: true,
    // Array<boolean> (optional)
    wardSabhaEligibleIn: ...,
    // Array<boolean> (optional)
    wardSabhaEligibleNotIn: ...,
    // number (optional)
    supportCountGreaterThan: 56,
    // number (optional)
    supportCountLessThan: 56,
    // number (optional)
    supportCountGreaterThanOrEqual: 56,
    // number (optional)
    supportCountLessThanOrEqual: 56,
    // number (optional)
    supportCountEquals: 56,
    // number (optional)
    supportCountNotEquals: 56,
    // boolean (optional)
    supportCountSpecified: true,
    // Array<number> (optional)
    supportCountIn: ...,
    // Array<number> (optional)
    supportCountNotIn: ...,
    // Date (optional)
    createdDateGreaterThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    createdDateLessThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    createdDateGreaterThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    createdDateLessThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    createdDateEquals: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    createdDateNotEquals: 2013-10-20T19:20:30+01:00,
    // boolean (optional)
    createdDateSpecified: true,
    // Array<Date> (optional)
    createdDateIn: ...,
    // Array<Date> (optional)
    createdDateNotIn: ...,
    // Date (optional)
    deadlineGreaterThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    deadlineLessThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    deadlineGreaterThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    deadlineLessThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    deadlineEquals: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    deadlineNotEquals: 2013-10-20T19:20:30+01:00,
    // boolean (optional)
    deadlineSpecified: true,
    // Array<Date> (optional)
    deadlineIn: ...,
    // Array<Date> (optional)
    deadlineNotIn: ...,
    // number (optional)
    wardIdGreaterThan: 789,
    // number (optional)
    wardIdLessThan: 789,
    // number (optional)
    wardIdGreaterThanOrEqual: 789,
    // number (optional)
    wardIdLessThanOrEqual: 789,
    // number (optional)
    wardIdEquals: 789,
    // number (optional)
    wardIdNotEquals: 789,
    // boolean (optional)
    wardIdSpecified: true,
    // Array<number> (optional)
    wardIdIn: ...,
    // Array<number> (optional)
    wardIdNotIn: ...,
    // number (optional)
    proposerIdGreaterThan: 789,
    // number (optional)
    proposerIdLessThan: 789,
    // number (optional)
    proposerIdGreaterThanOrEqual: 789,
    // number (optional)
    proposerIdLessThanOrEqual: 789,
    // number (optional)
    proposerIdEquals: 789,
    // number (optional)
    proposerIdNotEquals: 789,
    // boolean (optional)
    proposerIdSpecified: true,
    // Array<number> (optional)
    proposerIdIn: ...,
    // Array<number> (optional)
    proposerIdNotIn: ...,
    // boolean (optional)
    distinct: true,
    // number | Zero-based page index (0..N) (optional)
    page: 56,
    // number | The size of the page to be returned (optional)
    size: 56,
    // Array<string> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. (optional)
    sort: ...,
  } satisfies GetAllWardProposalsRequest;

  try {
    const data = await api.getAllWardProposals(body);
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
| **titleContains** | `string` |  | [Optional] [Defaults to `undefined`] |
| **titleDoesNotContain** | `string` |  | [Optional] [Defaults to `undefined`] |
| **titleEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **titleNotEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **titleSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **titleIn** | `Array<string>` |  | [Optional] |
| **titleNotIn** | `Array<string>` |  | [Optional] |
| **categoryEquals** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Defaults to `undefined`] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **categoryNotEquals** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Defaults to `undefined`] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **categorySpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **categoryIn** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **categoryNotIn** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **estimatedCostGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **estimatedCostIn** | `Array<number>` |  | [Optional] |
| **estimatedCostNotIn** | `Array<number>` |  | [Optional] |
| **statusEquals** | `DRAFT`, `GATHERING_SUPPORT`, `SUBMITTED_TO_WARD_SABHA`, `AGENDA_APPROVED`, `SANCTIONED`, `REJECTED`, `COMPLETED` |  | [Optional] [Defaults to `undefined`] [Enum: DRAFT, GATHERING_SUPPORT, SUBMITTED_TO_WARD_SABHA, AGENDA_APPROVED, SANCTIONED, REJECTED, COMPLETED] |
| **statusNotEquals** | `DRAFT`, `GATHERING_SUPPORT`, `SUBMITTED_TO_WARD_SABHA`, `AGENDA_APPROVED`, `SANCTIONED`, `REJECTED`, `COMPLETED` |  | [Optional] [Defaults to `undefined`] [Enum: DRAFT, GATHERING_SUPPORT, SUBMITTED_TO_WARD_SABHA, AGENDA_APPROVED, SANCTIONED, REJECTED, COMPLETED] |
| **statusSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **statusIn** | `DRAFT`, `GATHERING_SUPPORT`, `SUBMITTED_TO_WARD_SABHA`, `AGENDA_APPROVED`, `SANCTIONED`, `REJECTED`, `COMPLETED` |  | [Optional] [Enum: DRAFT, GATHERING_SUPPORT, SUBMITTED_TO_WARD_SABHA, AGENDA_APPROVED, SANCTIONED, REJECTED, COMPLETED] |
| **statusNotIn** | `DRAFT`, `GATHERING_SUPPORT`, `SUBMITTED_TO_WARD_SABHA`, `AGENDA_APPROVED`, `SANCTIONED`, `REJECTED`, `COMPLETED` |  | [Optional] [Enum: DRAFT, GATHERING_SUPPORT, SUBMITTED_TO_WARD_SABHA, AGENDA_APPROVED, SANCTIONED, REJECTED, COMPLETED] |
| **wardSabhaEligibleEquals** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **wardSabhaEligibleNotEquals** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **wardSabhaEligibleSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **wardSabhaEligibleIn** | `Array<boolean>` |  | [Optional] |
| **wardSabhaEligibleNotIn** | `Array<boolean>` |  | [Optional] |
| **supportCountGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **supportCountLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **supportCountGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **supportCountLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **supportCountEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **supportCountNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **supportCountSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **supportCountIn** | `Array<number>` |  | [Optional] |
| **supportCountNotIn** | `Array<number>` |  | [Optional] |
| **createdDateGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **createdDateIn** | `Array<Date>` |  | [Optional] |
| **createdDateNotIn** | `Array<Date>` |  | [Optional] |
| **deadlineGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **deadlineLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **deadlineGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **deadlineLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **deadlineEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **deadlineNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **deadlineSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **deadlineIn** | `Array<Date>` |  | [Optional] |
| **deadlineNotIn** | `Array<Date>` |  | [Optional] |
| **wardIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **wardIdIn** | `Array<number>` |  | [Optional] |
| **wardIdNotIn** | `Array<number>` |  | [Optional] |
| **proposerIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **proposerIdIn** | `Array<number>` |  | [Optional] |
| **proposerIdNotIn** | `Array<number>` |  | [Optional] |
| **distinct** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **page** | `number` | Zero-based page index (0..N) | [Optional] [Defaults to `0`] |
| **size** | `number` | The size of the page to be returned | [Optional] [Defaults to `20`] |
| **sort** | `Array<string>` | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [Optional] |

### Return type

[**Array&lt;WardProposalDTO&gt;**](WardProposalDTO.md)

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


## getWardProposal

> WardProposalDTO getWardProposal(id)



### Example

```ts
import {
  Configuration,
  WardProposalResourceApi,
} from '';
import type { GetWardProposalRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardProposalResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies GetWardProposalRequest;

  try {
    const data = await api.getWardProposal(body);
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

[**WardProposalDTO**](WardProposalDTO.md)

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


## partialUpdateWardProposal

> WardProposalDTO partialUpdateWardProposal(id, wardProposalDTO)



### Example

```ts
import {
  Configuration,
  WardProposalResourceApi,
} from '';
import type { PartialUpdateWardProposalRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardProposalResourceApi();

  const body = {
    // number
    id: 789,
    // WardProposalDTO
    wardProposalDTO: ...,
  } satisfies PartialUpdateWardProposalRequest;

  try {
    const data = await api.partialUpdateWardProposal(body);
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
| **wardProposalDTO** | [WardProposalDTO](WardProposalDTO.md) |  | |

### Return type

[**WardProposalDTO**](WardProposalDTO.md)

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


## updateWardProposal

> WardProposalDTO updateWardProposal(id, wardProposalDTO)



### Example

```ts
import {
  Configuration,
  WardProposalResourceApi,
} from '';
import type { UpdateWardProposalRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardProposalResourceApi();

  const body = {
    // number
    id: 789,
    // WardProposalDTO
    wardProposalDTO: ...,
  } satisfies UpdateWardProposalRequest;

  try {
    const data = await api.updateWardProposal(body);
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
| **wardProposalDTO** | [WardProposalDTO](WardProposalDTO.md) |  | |

### Return type

[**WardProposalDTO**](WardProposalDTO.md)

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

