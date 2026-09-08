# WardMemberRatingResourceApi

All URIs are relative to *http://localhost:8081*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**countWardMemberRatings**](WardMemberRatingResourceApi.md#countwardmemberratings) | **GET** /api/ward-member-ratings/count |  |
| [**createWardMemberRating**](WardMemberRatingResourceApi.md#createwardmemberrating) | **POST** /api/ward-member-ratings |  |
| [**deleteWardMemberRating**](WardMemberRatingResourceApi.md#deletewardmemberrating) | **DELETE** /api/ward-member-ratings/{id} |  |
| [**getAllWardMemberRatings**](WardMemberRatingResourceApi.md#getallwardmemberratings) | **GET** /api/ward-member-ratings |  |
| [**getWardMemberRating**](WardMemberRatingResourceApi.md#getwardmemberrating) | **GET** /api/ward-member-ratings/{id} |  |
| [**partialUpdateWardMemberRating**](WardMemberRatingResourceApi.md#partialupdatewardmemberrating) | **PATCH** /api/ward-member-ratings/{id} |  |
| [**updateWardMemberRating**](WardMemberRatingResourceApi.md#updatewardmemberrating) | **PUT** /api/ward-member-ratings/{id} |  |



## countWardMemberRatings

> number countWardMemberRatings(idGreaterThan, idLessThan, idGreaterThanOrEqual, idLessThanOrEqual, idEquals, idNotEquals, idSpecified, idIn, idNotIn, ratingScoreGreaterThan, ratingScoreLessThan, ratingScoreGreaterThanOrEqual, ratingScoreLessThanOrEqual, ratingScoreEquals, ratingScoreNotEquals, ratingScoreSpecified, ratingScoreIn, ratingScoreNotIn, responsivenessScoreGreaterThan, responsivenessScoreLessThan, responsivenessScoreGreaterThanOrEqual, responsivenessScoreLessThanOrEqual, responsivenessScoreEquals, responsivenessScoreNotEquals, responsivenessScoreSpecified, responsivenessScoreIn, responsivenessScoreNotIn, executionScoreGreaterThan, executionScoreLessThan, executionScoreGreaterThanOrEqual, executionScoreLessThanOrEqual, executionScoreEquals, executionScoreNotEquals, executionScoreSpecified, executionScoreIn, executionScoreNotIn, createdDateGreaterThan, createdDateLessThan, createdDateGreaterThanOrEqual, createdDateLessThanOrEqual, createdDateEquals, createdDateNotEquals, createdDateSpecified, createdDateIn, createdDateNotIn, wardTenureIdGreaterThan, wardTenureIdLessThan, wardTenureIdGreaterThanOrEqual, wardTenureIdLessThanOrEqual, wardTenureIdEquals, wardTenureIdNotEquals, wardTenureIdSpecified, wardTenureIdIn, wardTenureIdNotIn, citizenIdGreaterThan, citizenIdLessThan, citizenIdGreaterThanOrEqual, citizenIdLessThanOrEqual, citizenIdEquals, citizenIdNotEquals, citizenIdSpecified, citizenIdIn, citizenIdNotIn, distinct)



### Example

```ts
import {
  Configuration,
  WardMemberRatingResourceApi,
} from '';
import type { CountWardMemberRatingsRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardMemberRatingResourceApi();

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
    // number (optional)
    ratingScoreGreaterThan: 56,
    // number (optional)
    ratingScoreLessThan: 56,
    // number (optional)
    ratingScoreGreaterThanOrEqual: 56,
    // number (optional)
    ratingScoreLessThanOrEqual: 56,
    // number (optional)
    ratingScoreEquals: 56,
    // number (optional)
    ratingScoreNotEquals: 56,
    // boolean (optional)
    ratingScoreSpecified: true,
    // Array<number> (optional)
    ratingScoreIn: ...,
    // Array<number> (optional)
    ratingScoreNotIn: ...,
    // number (optional)
    responsivenessScoreGreaterThan: 56,
    // number (optional)
    responsivenessScoreLessThan: 56,
    // number (optional)
    responsivenessScoreGreaterThanOrEqual: 56,
    // number (optional)
    responsivenessScoreLessThanOrEqual: 56,
    // number (optional)
    responsivenessScoreEquals: 56,
    // number (optional)
    responsivenessScoreNotEquals: 56,
    // boolean (optional)
    responsivenessScoreSpecified: true,
    // Array<number> (optional)
    responsivenessScoreIn: ...,
    // Array<number> (optional)
    responsivenessScoreNotIn: ...,
    // number (optional)
    executionScoreGreaterThan: 56,
    // number (optional)
    executionScoreLessThan: 56,
    // number (optional)
    executionScoreGreaterThanOrEqual: 56,
    // number (optional)
    executionScoreLessThanOrEqual: 56,
    // number (optional)
    executionScoreEquals: 56,
    // number (optional)
    executionScoreNotEquals: 56,
    // boolean (optional)
    executionScoreSpecified: true,
    // Array<number> (optional)
    executionScoreIn: ...,
    // Array<number> (optional)
    executionScoreNotIn: ...,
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
    // number (optional)
    wardTenureIdGreaterThan: 789,
    // number (optional)
    wardTenureIdLessThan: 789,
    // number (optional)
    wardTenureIdGreaterThanOrEqual: 789,
    // number (optional)
    wardTenureIdLessThanOrEqual: 789,
    // number (optional)
    wardTenureIdEquals: 789,
    // number (optional)
    wardTenureIdNotEquals: 789,
    // boolean (optional)
    wardTenureIdSpecified: true,
    // Array<number> (optional)
    wardTenureIdIn: ...,
    // Array<number> (optional)
    wardTenureIdNotIn: ...,
    // number (optional)
    citizenIdGreaterThan: 789,
    // number (optional)
    citizenIdLessThan: 789,
    // number (optional)
    citizenIdGreaterThanOrEqual: 789,
    // number (optional)
    citizenIdLessThanOrEqual: 789,
    // number (optional)
    citizenIdEquals: 789,
    // number (optional)
    citizenIdNotEquals: 789,
    // boolean (optional)
    citizenIdSpecified: true,
    // Array<number> (optional)
    citizenIdIn: ...,
    // Array<number> (optional)
    citizenIdNotIn: ...,
    // boolean (optional)
    distinct: true,
  } satisfies CountWardMemberRatingsRequest;

  try {
    const data = await api.countWardMemberRatings(body);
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
| **ratingScoreGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreIn** | `Array<number>` |  | [Optional] |
| **ratingScoreNotIn** | `Array<number>` |  | [Optional] |
| **responsivenessScoreGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreIn** | `Array<number>` |  | [Optional] |
| **responsivenessScoreNotIn** | `Array<number>` |  | [Optional] |
| **executionScoreGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreIn** | `Array<number>` |  | [Optional] |
| **executionScoreNotIn** | `Array<number>` |  | [Optional] |
| **createdDateGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **createdDateIn** | `Array<Date>` |  | [Optional] |
| **createdDateNotIn** | `Array<Date>` |  | [Optional] |
| **wardTenureIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdIn** | `Array<number>` |  | [Optional] |
| **wardTenureIdNotIn** | `Array<number>` |  | [Optional] |
| **citizenIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdIn** | `Array<number>` |  | [Optional] |
| **citizenIdNotIn** | `Array<number>` |  | [Optional] |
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


## createWardMemberRating

> WardMemberRatingDTO createWardMemberRating(wardMemberRatingDTO)



### Example

```ts
import {
  Configuration,
  WardMemberRatingResourceApi,
} from '';
import type { CreateWardMemberRatingRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardMemberRatingResourceApi();

  const body = {
    // WardMemberRatingDTO
    wardMemberRatingDTO: ...,
  } satisfies CreateWardMemberRatingRequest;

  try {
    const data = await api.createWardMemberRating(body);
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
| **wardMemberRatingDTO** | [WardMemberRatingDTO](WardMemberRatingDTO.md) |  | |

### Return type

[**WardMemberRatingDTO**](WardMemberRatingDTO.md)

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


## deleteWardMemberRating

> deleteWardMemberRating(id)



### Example

```ts
import {
  Configuration,
  WardMemberRatingResourceApi,
} from '';
import type { DeleteWardMemberRatingRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardMemberRatingResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies DeleteWardMemberRatingRequest;

  try {
    const data = await api.deleteWardMemberRating(body);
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


## getAllWardMemberRatings

> Array&lt;WardMemberRatingDTO&gt; getAllWardMemberRatings(idGreaterThan, idLessThan, idGreaterThanOrEqual, idLessThanOrEqual, idEquals, idNotEquals, idSpecified, idIn, idNotIn, ratingScoreGreaterThan, ratingScoreLessThan, ratingScoreGreaterThanOrEqual, ratingScoreLessThanOrEqual, ratingScoreEquals, ratingScoreNotEquals, ratingScoreSpecified, ratingScoreIn, ratingScoreNotIn, responsivenessScoreGreaterThan, responsivenessScoreLessThan, responsivenessScoreGreaterThanOrEqual, responsivenessScoreLessThanOrEqual, responsivenessScoreEquals, responsivenessScoreNotEquals, responsivenessScoreSpecified, responsivenessScoreIn, responsivenessScoreNotIn, executionScoreGreaterThan, executionScoreLessThan, executionScoreGreaterThanOrEqual, executionScoreLessThanOrEqual, executionScoreEquals, executionScoreNotEquals, executionScoreSpecified, executionScoreIn, executionScoreNotIn, createdDateGreaterThan, createdDateLessThan, createdDateGreaterThanOrEqual, createdDateLessThanOrEqual, createdDateEquals, createdDateNotEquals, createdDateSpecified, createdDateIn, createdDateNotIn, wardTenureIdGreaterThan, wardTenureIdLessThan, wardTenureIdGreaterThanOrEqual, wardTenureIdLessThanOrEqual, wardTenureIdEquals, wardTenureIdNotEquals, wardTenureIdSpecified, wardTenureIdIn, wardTenureIdNotIn, citizenIdGreaterThan, citizenIdLessThan, citizenIdGreaterThanOrEqual, citizenIdLessThanOrEqual, citizenIdEquals, citizenIdNotEquals, citizenIdSpecified, citizenIdIn, citizenIdNotIn, distinct, page, size, sort)



### Example

```ts
import {
  Configuration,
  WardMemberRatingResourceApi,
} from '';
import type { GetAllWardMemberRatingsRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardMemberRatingResourceApi();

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
    // number (optional)
    ratingScoreGreaterThan: 56,
    // number (optional)
    ratingScoreLessThan: 56,
    // number (optional)
    ratingScoreGreaterThanOrEqual: 56,
    // number (optional)
    ratingScoreLessThanOrEqual: 56,
    // number (optional)
    ratingScoreEquals: 56,
    // number (optional)
    ratingScoreNotEquals: 56,
    // boolean (optional)
    ratingScoreSpecified: true,
    // Array<number> (optional)
    ratingScoreIn: ...,
    // Array<number> (optional)
    ratingScoreNotIn: ...,
    // number (optional)
    responsivenessScoreGreaterThan: 56,
    // number (optional)
    responsivenessScoreLessThan: 56,
    // number (optional)
    responsivenessScoreGreaterThanOrEqual: 56,
    // number (optional)
    responsivenessScoreLessThanOrEqual: 56,
    // number (optional)
    responsivenessScoreEquals: 56,
    // number (optional)
    responsivenessScoreNotEquals: 56,
    // boolean (optional)
    responsivenessScoreSpecified: true,
    // Array<number> (optional)
    responsivenessScoreIn: ...,
    // Array<number> (optional)
    responsivenessScoreNotIn: ...,
    // number (optional)
    executionScoreGreaterThan: 56,
    // number (optional)
    executionScoreLessThan: 56,
    // number (optional)
    executionScoreGreaterThanOrEqual: 56,
    // number (optional)
    executionScoreLessThanOrEqual: 56,
    // number (optional)
    executionScoreEquals: 56,
    // number (optional)
    executionScoreNotEquals: 56,
    // boolean (optional)
    executionScoreSpecified: true,
    // Array<number> (optional)
    executionScoreIn: ...,
    // Array<number> (optional)
    executionScoreNotIn: ...,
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
    // number (optional)
    wardTenureIdGreaterThan: 789,
    // number (optional)
    wardTenureIdLessThan: 789,
    // number (optional)
    wardTenureIdGreaterThanOrEqual: 789,
    // number (optional)
    wardTenureIdLessThanOrEqual: 789,
    // number (optional)
    wardTenureIdEquals: 789,
    // number (optional)
    wardTenureIdNotEquals: 789,
    // boolean (optional)
    wardTenureIdSpecified: true,
    // Array<number> (optional)
    wardTenureIdIn: ...,
    // Array<number> (optional)
    wardTenureIdNotIn: ...,
    // number (optional)
    citizenIdGreaterThan: 789,
    // number (optional)
    citizenIdLessThan: 789,
    // number (optional)
    citizenIdGreaterThanOrEqual: 789,
    // number (optional)
    citizenIdLessThanOrEqual: 789,
    // number (optional)
    citizenIdEquals: 789,
    // number (optional)
    citizenIdNotEquals: 789,
    // boolean (optional)
    citizenIdSpecified: true,
    // Array<number> (optional)
    citizenIdIn: ...,
    // Array<number> (optional)
    citizenIdNotIn: ...,
    // boolean (optional)
    distinct: true,
    // number | Zero-based page index (0..N) (optional)
    page: 56,
    // number | The size of the page to be returned (optional)
    size: 56,
    // Array<string> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. (optional)
    sort: ...,
  } satisfies GetAllWardMemberRatingsRequest;

  try {
    const data = await api.getAllWardMemberRatings(body);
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
| **ratingScoreGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **ratingScoreIn** | `Array<number>` |  | [Optional] |
| **ratingScoreNotIn** | `Array<number>` |  | [Optional] |
| **responsivenessScoreGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **responsivenessScoreIn** | `Array<number>` |  | [Optional] |
| **responsivenessScoreNotIn** | `Array<number>` |  | [Optional] |
| **executionScoreGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **executionScoreIn** | `Array<number>` |  | [Optional] |
| **executionScoreNotIn** | `Array<number>` |  | [Optional] |
| **createdDateGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **createdDateSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **createdDateIn** | `Array<Date>` |  | [Optional] |
| **createdDateNotIn** | `Array<Date>` |  | [Optional] |
| **wardTenureIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **wardTenureIdIn** | `Array<number>` |  | [Optional] |
| **wardTenureIdNotIn** | `Array<number>` |  | [Optional] |
| **citizenIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **citizenIdIn** | `Array<number>` |  | [Optional] |
| **citizenIdNotIn** | `Array<number>` |  | [Optional] |
| **distinct** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **page** | `number` | Zero-based page index (0..N) | [Optional] [Defaults to `0`] |
| **size** | `number` | The size of the page to be returned | [Optional] [Defaults to `20`] |
| **sort** | `Array<string>` | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [Optional] |

### Return type

[**Array&lt;WardMemberRatingDTO&gt;**](WardMemberRatingDTO.md)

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


## getWardMemberRating

> WardMemberRatingDTO getWardMemberRating(id)



### Example

```ts
import {
  Configuration,
  WardMemberRatingResourceApi,
} from '';
import type { GetWardMemberRatingRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardMemberRatingResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies GetWardMemberRatingRequest;

  try {
    const data = await api.getWardMemberRating(body);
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

[**WardMemberRatingDTO**](WardMemberRatingDTO.md)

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


## partialUpdateWardMemberRating

> WardMemberRatingDTO partialUpdateWardMemberRating(id, wardMemberRatingDTO)



### Example

```ts
import {
  Configuration,
  WardMemberRatingResourceApi,
} from '';
import type { PartialUpdateWardMemberRatingRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardMemberRatingResourceApi();

  const body = {
    // number
    id: 789,
    // WardMemberRatingDTO
    wardMemberRatingDTO: ...,
  } satisfies PartialUpdateWardMemberRatingRequest;

  try {
    const data = await api.partialUpdateWardMemberRating(body);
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
| **wardMemberRatingDTO** | [WardMemberRatingDTO](WardMemberRatingDTO.md) |  | |

### Return type

[**WardMemberRatingDTO**](WardMemberRatingDTO.md)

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


## updateWardMemberRating

> WardMemberRatingDTO updateWardMemberRating(id, wardMemberRatingDTO)



### Example

```ts
import {
  Configuration,
  WardMemberRatingResourceApi,
} from '';
import type { UpdateWardMemberRatingRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardMemberRatingResourceApi();

  const body = {
    // number
    id: 789,
    // WardMemberRatingDTO
    wardMemberRatingDTO: ...,
  } satisfies UpdateWardMemberRatingRequest;

  try {
    const data = await api.updateWardMemberRating(body);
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
| **wardMemberRatingDTO** | [WardMemberRatingDTO](WardMemberRatingDTO.md) |  | |

### Return type

[**WardMemberRatingDTO**](WardMemberRatingDTO.md)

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

