# ProxyDelegationResourceApi

All URIs are relative to *http://localhost:8081*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**countProxyDelegations**](ProxyDelegationResourceApi.md#countproxydelegations) | **GET** /api/proxy-delegations/count |  |
| [**createProxyDelegation**](ProxyDelegationResourceApi.md#createproxydelegation) | **POST** /api/proxy-delegations |  |
| [**deleteProxyDelegation**](ProxyDelegationResourceApi.md#deleteproxydelegation) | **DELETE** /api/proxy-delegations/{id} |  |
| [**getAllProxyDelegations**](ProxyDelegationResourceApi.md#getallproxydelegations) | **GET** /api/proxy-delegations |  |
| [**getProxyDelegation**](ProxyDelegationResourceApi.md#getproxydelegation) | **GET** /api/proxy-delegations/{id} |  |
| [**partialUpdateProxyDelegation**](ProxyDelegationResourceApi.md#partialupdateproxydelegation) | **PATCH** /api/proxy-delegations/{id} |  |
| [**updateProxyDelegation**](ProxyDelegationResourceApi.md#updateproxydelegation) | **PUT** /api/proxy-delegations/{id} |  |



## countProxyDelegations

> number countProxyDelegations(idGreaterThan, idLessThan, idGreaterThanOrEqual, idLessThanOrEqual, idEquals, idNotEquals, idSpecified, idIn, idNotIn, scopeEquals, scopeNotEquals, scopeSpecified, scopeIn, scopeNotIn, categoryEquals, categoryNotEquals, categorySpecified, categoryIn, categoryNotIn, delegatedDateGreaterThan, delegatedDateLessThan, delegatedDateGreaterThanOrEqual, delegatedDateLessThanOrEqual, delegatedDateEquals, delegatedDateNotEquals, delegatedDateSpecified, delegatedDateIn, delegatedDateNotIn, expiryDateGreaterThan, expiryDateLessThan, expiryDateGreaterThanOrEqual, expiryDateLessThanOrEqual, expiryDateEquals, expiryDateNotEquals, expiryDateSpecified, expiryDateIn, expiryDateNotIn, activeEquals, activeNotEquals, activeSpecified, activeIn, activeNotIn, wardIdGreaterThan, wardIdLessThan, wardIdGreaterThanOrEqual, wardIdLessThanOrEqual, wardIdEquals, wardIdNotEquals, wardIdSpecified, wardIdIn, wardIdNotIn, delegatorIdGreaterThan, delegatorIdLessThan, delegatorIdGreaterThanOrEqual, delegatorIdLessThanOrEqual, delegatorIdEquals, delegatorIdNotEquals, delegatorIdSpecified, delegatorIdIn, delegatorIdNotIn, delegateeIdGreaterThan, delegateeIdLessThan, delegateeIdGreaterThanOrEqual, delegateeIdLessThanOrEqual, delegateeIdEquals, delegateeIdNotEquals, delegateeIdSpecified, delegateeIdIn, delegateeIdNotIn, distinct)



### Example

```ts
import {
  Configuration,
  ProxyDelegationResourceApi,
} from '';
import type { CountProxyDelegationsRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new ProxyDelegationResourceApi();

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
    // 'ALL' | 'CATEGORY_SPECIFIC' (optional)
    scopeEquals: scopeEquals_example,
    // 'ALL' | 'CATEGORY_SPECIFIC' (optional)
    scopeNotEquals: scopeNotEquals_example,
    // boolean (optional)
    scopeSpecified: true,
    // Array<'ALL' | 'CATEGORY_SPECIFIC'> (optional)
    scopeIn: ...,
    // Array<'ALL' | 'CATEGORY_SPECIFIC'> (optional)
    scopeNotIn: ...,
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
    // Date (optional)
    delegatedDateGreaterThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    delegatedDateLessThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    delegatedDateGreaterThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    delegatedDateLessThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    delegatedDateEquals: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    delegatedDateNotEquals: 2013-10-20T19:20:30+01:00,
    // boolean (optional)
    delegatedDateSpecified: true,
    // Array<Date> (optional)
    delegatedDateIn: ...,
    // Array<Date> (optional)
    delegatedDateNotIn: ...,
    // Date (optional)
    expiryDateGreaterThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    expiryDateLessThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    expiryDateGreaterThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    expiryDateLessThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    expiryDateEquals: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    expiryDateNotEquals: 2013-10-20T19:20:30+01:00,
    // boolean (optional)
    expiryDateSpecified: true,
    // Array<Date> (optional)
    expiryDateIn: ...,
    // Array<Date> (optional)
    expiryDateNotIn: ...,
    // boolean (optional)
    activeEquals: true,
    // boolean (optional)
    activeNotEquals: true,
    // boolean (optional)
    activeSpecified: true,
    // Array<boolean> (optional)
    activeIn: ...,
    // Array<boolean> (optional)
    activeNotIn: ...,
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
    delegatorIdGreaterThan: 789,
    // number (optional)
    delegatorIdLessThan: 789,
    // number (optional)
    delegatorIdGreaterThanOrEqual: 789,
    // number (optional)
    delegatorIdLessThanOrEqual: 789,
    // number (optional)
    delegatorIdEquals: 789,
    // number (optional)
    delegatorIdNotEquals: 789,
    // boolean (optional)
    delegatorIdSpecified: true,
    // Array<number> (optional)
    delegatorIdIn: ...,
    // Array<number> (optional)
    delegatorIdNotIn: ...,
    // number (optional)
    delegateeIdGreaterThan: 789,
    // number (optional)
    delegateeIdLessThan: 789,
    // number (optional)
    delegateeIdGreaterThanOrEqual: 789,
    // number (optional)
    delegateeIdLessThanOrEqual: 789,
    // number (optional)
    delegateeIdEquals: 789,
    // number (optional)
    delegateeIdNotEquals: 789,
    // boolean (optional)
    delegateeIdSpecified: true,
    // Array<number> (optional)
    delegateeIdIn: ...,
    // Array<number> (optional)
    delegateeIdNotIn: ...,
    // boolean (optional)
    distinct: true,
  } satisfies CountProxyDelegationsRequest;

  try {
    const data = await api.countProxyDelegations(body);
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
| **scopeEquals** | `ALL`, `CATEGORY_SPECIFIC` |  | [Optional] [Defaults to `undefined`] [Enum: ALL, CATEGORY_SPECIFIC] |
| **scopeNotEquals** | `ALL`, `CATEGORY_SPECIFIC` |  | [Optional] [Defaults to `undefined`] [Enum: ALL, CATEGORY_SPECIFIC] |
| **scopeSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **scopeIn** | `ALL`, `CATEGORY_SPECIFIC` |  | [Optional] [Enum: ALL, CATEGORY_SPECIFIC] |
| **scopeNotIn** | `ALL`, `CATEGORY_SPECIFIC` |  | [Optional] [Enum: ALL, CATEGORY_SPECIFIC] |
| **categoryEquals** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Defaults to `undefined`] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **categoryNotEquals** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Defaults to `undefined`] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **categorySpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **categoryIn** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **categoryNotIn** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **delegatedDateGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateIn** | `Array<Date>` |  | [Optional] |
| **delegatedDateNotIn** | `Array<Date>` |  | [Optional] |
| **expiryDateGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateIn** | `Array<Date>` |  | [Optional] |
| **expiryDateNotIn** | `Array<Date>` |  | [Optional] |
| **activeEquals** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **activeNotEquals** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **activeSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **activeIn** | `Array<boolean>` |  | [Optional] |
| **activeNotIn** | `Array<boolean>` |  | [Optional] |
| **wardIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **wardIdIn** | `Array<number>` |  | [Optional] |
| **wardIdNotIn** | `Array<number>` |  | [Optional] |
| **delegatorIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdIn** | `Array<number>` |  | [Optional] |
| **delegatorIdNotIn** | `Array<number>` |  | [Optional] |
| **delegateeIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdIn** | `Array<number>` |  | [Optional] |
| **delegateeIdNotIn** | `Array<number>` |  | [Optional] |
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


## createProxyDelegation

> ProxyDelegationDTO createProxyDelegation(proxyDelegationDTO)



### Example

```ts
import {
  Configuration,
  ProxyDelegationResourceApi,
} from '';
import type { CreateProxyDelegationRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new ProxyDelegationResourceApi();

  const body = {
    // ProxyDelegationDTO
    proxyDelegationDTO: ...,
  } satisfies CreateProxyDelegationRequest;

  try {
    const data = await api.createProxyDelegation(body);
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
| **proxyDelegationDTO** | [ProxyDelegationDTO](ProxyDelegationDTO.md) |  | |

### Return type

[**ProxyDelegationDTO**](ProxyDelegationDTO.md)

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


## deleteProxyDelegation

> deleteProxyDelegation(id)



### Example

```ts
import {
  Configuration,
  ProxyDelegationResourceApi,
} from '';
import type { DeleteProxyDelegationRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new ProxyDelegationResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies DeleteProxyDelegationRequest;

  try {
    const data = await api.deleteProxyDelegation(body);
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


## getAllProxyDelegations

> Array&lt;ProxyDelegationDTO&gt; getAllProxyDelegations(idGreaterThan, idLessThan, idGreaterThanOrEqual, idLessThanOrEqual, idEquals, idNotEquals, idSpecified, idIn, idNotIn, scopeEquals, scopeNotEquals, scopeSpecified, scopeIn, scopeNotIn, categoryEquals, categoryNotEquals, categorySpecified, categoryIn, categoryNotIn, delegatedDateGreaterThan, delegatedDateLessThan, delegatedDateGreaterThanOrEqual, delegatedDateLessThanOrEqual, delegatedDateEquals, delegatedDateNotEquals, delegatedDateSpecified, delegatedDateIn, delegatedDateNotIn, expiryDateGreaterThan, expiryDateLessThan, expiryDateGreaterThanOrEqual, expiryDateLessThanOrEqual, expiryDateEquals, expiryDateNotEquals, expiryDateSpecified, expiryDateIn, expiryDateNotIn, activeEquals, activeNotEquals, activeSpecified, activeIn, activeNotIn, wardIdGreaterThan, wardIdLessThan, wardIdGreaterThanOrEqual, wardIdLessThanOrEqual, wardIdEquals, wardIdNotEquals, wardIdSpecified, wardIdIn, wardIdNotIn, delegatorIdGreaterThan, delegatorIdLessThan, delegatorIdGreaterThanOrEqual, delegatorIdLessThanOrEqual, delegatorIdEquals, delegatorIdNotEquals, delegatorIdSpecified, delegatorIdIn, delegatorIdNotIn, delegateeIdGreaterThan, delegateeIdLessThan, delegateeIdGreaterThanOrEqual, delegateeIdLessThanOrEqual, delegateeIdEquals, delegateeIdNotEquals, delegateeIdSpecified, delegateeIdIn, delegateeIdNotIn, distinct, page, size, sort)



### Example

```ts
import {
  Configuration,
  ProxyDelegationResourceApi,
} from '';
import type { GetAllProxyDelegationsRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new ProxyDelegationResourceApi();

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
    // 'ALL' | 'CATEGORY_SPECIFIC' (optional)
    scopeEquals: scopeEquals_example,
    // 'ALL' | 'CATEGORY_SPECIFIC' (optional)
    scopeNotEquals: scopeNotEquals_example,
    // boolean (optional)
    scopeSpecified: true,
    // Array<'ALL' | 'CATEGORY_SPECIFIC'> (optional)
    scopeIn: ...,
    // Array<'ALL' | 'CATEGORY_SPECIFIC'> (optional)
    scopeNotIn: ...,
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
    // Date (optional)
    delegatedDateGreaterThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    delegatedDateLessThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    delegatedDateGreaterThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    delegatedDateLessThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    delegatedDateEquals: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    delegatedDateNotEquals: 2013-10-20T19:20:30+01:00,
    // boolean (optional)
    delegatedDateSpecified: true,
    // Array<Date> (optional)
    delegatedDateIn: ...,
    // Array<Date> (optional)
    delegatedDateNotIn: ...,
    // Date (optional)
    expiryDateGreaterThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    expiryDateLessThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    expiryDateGreaterThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    expiryDateLessThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    expiryDateEquals: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    expiryDateNotEquals: 2013-10-20T19:20:30+01:00,
    // boolean (optional)
    expiryDateSpecified: true,
    // Array<Date> (optional)
    expiryDateIn: ...,
    // Array<Date> (optional)
    expiryDateNotIn: ...,
    // boolean (optional)
    activeEquals: true,
    // boolean (optional)
    activeNotEquals: true,
    // boolean (optional)
    activeSpecified: true,
    // Array<boolean> (optional)
    activeIn: ...,
    // Array<boolean> (optional)
    activeNotIn: ...,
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
    delegatorIdGreaterThan: 789,
    // number (optional)
    delegatorIdLessThan: 789,
    // number (optional)
    delegatorIdGreaterThanOrEqual: 789,
    // number (optional)
    delegatorIdLessThanOrEqual: 789,
    // number (optional)
    delegatorIdEquals: 789,
    // number (optional)
    delegatorIdNotEquals: 789,
    // boolean (optional)
    delegatorIdSpecified: true,
    // Array<number> (optional)
    delegatorIdIn: ...,
    // Array<number> (optional)
    delegatorIdNotIn: ...,
    // number (optional)
    delegateeIdGreaterThan: 789,
    // number (optional)
    delegateeIdLessThan: 789,
    // number (optional)
    delegateeIdGreaterThanOrEqual: 789,
    // number (optional)
    delegateeIdLessThanOrEqual: 789,
    // number (optional)
    delegateeIdEquals: 789,
    // number (optional)
    delegateeIdNotEquals: 789,
    // boolean (optional)
    delegateeIdSpecified: true,
    // Array<number> (optional)
    delegateeIdIn: ...,
    // Array<number> (optional)
    delegateeIdNotIn: ...,
    // boolean (optional)
    distinct: true,
    // number | Zero-based page index (0..N) (optional)
    page: 56,
    // number | The size of the page to be returned (optional)
    size: 56,
    // Array<string> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. (optional)
    sort: ...,
  } satisfies GetAllProxyDelegationsRequest;

  try {
    const data = await api.getAllProxyDelegations(body);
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
| **scopeEquals** | `ALL`, `CATEGORY_SPECIFIC` |  | [Optional] [Defaults to `undefined`] [Enum: ALL, CATEGORY_SPECIFIC] |
| **scopeNotEquals** | `ALL`, `CATEGORY_SPECIFIC` |  | [Optional] [Defaults to `undefined`] [Enum: ALL, CATEGORY_SPECIFIC] |
| **scopeSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **scopeIn** | `ALL`, `CATEGORY_SPECIFIC` |  | [Optional] [Enum: ALL, CATEGORY_SPECIFIC] |
| **scopeNotIn** | `ALL`, `CATEGORY_SPECIFIC` |  | [Optional] [Enum: ALL, CATEGORY_SPECIFIC] |
| **categoryEquals** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Defaults to `undefined`] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **categoryNotEquals** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Defaults to `undefined`] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **categorySpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **categoryIn** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **categoryNotIn** | `ROAD_DAMAGE`, `WATER_SUPPLY`, `STREET_LIGHT`, `DRAINAGE`, `GARBAGE`, `ELECTRICITY`, `TREE`, `HEALTH_AND_SANITATION`, `PUBLIC_INFRASTRUCTURE`, `OTHER` |  | [Optional] [Enum: ROAD_DAMAGE, WATER_SUPPLY, STREET_LIGHT, DRAINAGE, GARBAGE, ELECTRICITY, TREE, HEALTH_AND_SANITATION, PUBLIC_INFRASTRUCTURE, OTHER] |
| **delegatedDateGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **delegatedDateIn** | `Array<Date>` |  | [Optional] |
| **delegatedDateNotIn** | `Array<Date>` |  | [Optional] |
| **expiryDateGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **expiryDateIn** | `Array<Date>` |  | [Optional] |
| **expiryDateNotIn** | `Array<Date>` |  | [Optional] |
| **activeEquals** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **activeNotEquals** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **activeSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **activeIn** | `Array<boolean>` |  | [Optional] |
| **activeNotIn** | `Array<boolean>` |  | [Optional] |
| **wardIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **wardIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **wardIdIn** | `Array<number>` |  | [Optional] |
| **wardIdNotIn** | `Array<number>` |  | [Optional] |
| **delegatorIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **delegatorIdIn** | `Array<number>` |  | [Optional] |
| **delegatorIdNotIn** | `Array<number>` |  | [Optional] |
| **delegateeIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **delegateeIdIn** | `Array<number>` |  | [Optional] |
| **delegateeIdNotIn** | `Array<number>` |  | [Optional] |
| **distinct** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **page** | `number` | Zero-based page index (0..N) | [Optional] [Defaults to `0`] |
| **size** | `number` | The size of the page to be returned | [Optional] [Defaults to `20`] |
| **sort** | `Array<string>` | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [Optional] |

### Return type

[**Array&lt;ProxyDelegationDTO&gt;**](ProxyDelegationDTO.md)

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


## getProxyDelegation

> ProxyDelegationDTO getProxyDelegation(id)



### Example

```ts
import {
  Configuration,
  ProxyDelegationResourceApi,
} from '';
import type { GetProxyDelegationRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new ProxyDelegationResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies GetProxyDelegationRequest;

  try {
    const data = await api.getProxyDelegation(body);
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

[**ProxyDelegationDTO**](ProxyDelegationDTO.md)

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


## partialUpdateProxyDelegation

> ProxyDelegationDTO partialUpdateProxyDelegation(id, proxyDelegationDTO)



### Example

```ts
import {
  Configuration,
  ProxyDelegationResourceApi,
} from '';
import type { PartialUpdateProxyDelegationRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new ProxyDelegationResourceApi();

  const body = {
    // number
    id: 789,
    // ProxyDelegationDTO
    proxyDelegationDTO: ...,
  } satisfies PartialUpdateProxyDelegationRequest;

  try {
    const data = await api.partialUpdateProxyDelegation(body);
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
| **proxyDelegationDTO** | [ProxyDelegationDTO](ProxyDelegationDTO.md) |  | |

### Return type

[**ProxyDelegationDTO**](ProxyDelegationDTO.md)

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


## updateProxyDelegation

> ProxyDelegationDTO updateProxyDelegation(id, proxyDelegationDTO)



### Example

```ts
import {
  Configuration,
  ProxyDelegationResourceApi,
} from '';
import type { UpdateProxyDelegationRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new ProxyDelegationResourceApi();

  const body = {
    // number
    id: 789,
    // ProxyDelegationDTO
    proxyDelegationDTO: ...,
  } satisfies UpdateProxyDelegationRequest;

  try {
    const data = await api.updateProxyDelegation(body);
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
| **proxyDelegationDTO** | [ProxyDelegationDTO](ProxyDelegationDTO.md) |  | |

### Return type

[**ProxyDelegationDTO**](ProxyDelegationDTO.md)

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

