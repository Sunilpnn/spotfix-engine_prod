# WardBudgetAllocationResourceApi

All URIs are relative to *http://localhost:8081*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createWardBudgetAllocation**](WardBudgetAllocationResourceApi.md#createwardbudgetallocation) | **POST** /api/ward-budget-allocations |  |
| [**deleteWardBudgetAllocation**](WardBudgetAllocationResourceApi.md#deletewardbudgetallocation) | **DELETE** /api/ward-budget-allocations/{id} |  |
| [**getAllWardBudgetAllocations**](WardBudgetAllocationResourceApi.md#getallwardbudgetallocations) | **GET** /api/ward-budget-allocations |  |
| [**getWardBudgetAllocation**](WardBudgetAllocationResourceApi.md#getwardbudgetallocation) | **GET** /api/ward-budget-allocations/{id} |  |
| [**partialUpdateWardBudgetAllocation**](WardBudgetAllocationResourceApi.md#partialupdatewardbudgetallocation) | **PATCH** /api/ward-budget-allocations/{id} |  |
| [**updateWardBudgetAllocation**](WardBudgetAllocationResourceApi.md#updatewardbudgetallocation) | **PUT** /api/ward-budget-allocations/{id} |  |



## createWardBudgetAllocation

> WardBudgetAllocationDTO createWardBudgetAllocation(wardBudgetAllocationDTO)



### Example

```ts
import {
  Configuration,
  WardBudgetAllocationResourceApi,
} from '';
import type { CreateWardBudgetAllocationRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardBudgetAllocationResourceApi();

  const body = {
    // WardBudgetAllocationDTO
    wardBudgetAllocationDTO: ...,
  } satisfies CreateWardBudgetAllocationRequest;

  try {
    const data = await api.createWardBudgetAllocation(body);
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
| **wardBudgetAllocationDTO** | [WardBudgetAllocationDTO](WardBudgetAllocationDTO.md) |  | |

### Return type

[**WardBudgetAllocationDTO**](WardBudgetAllocationDTO.md)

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


## deleteWardBudgetAllocation

> deleteWardBudgetAllocation(id)



### Example

```ts
import {
  Configuration,
  WardBudgetAllocationResourceApi,
} from '';
import type { DeleteWardBudgetAllocationRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardBudgetAllocationResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies DeleteWardBudgetAllocationRequest;

  try {
    const data = await api.deleteWardBudgetAllocation(body);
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


## getAllWardBudgetAllocations

> Array&lt;WardBudgetAllocationDTO&gt; getAllWardBudgetAllocations(page, size, sort)



### Example

```ts
import {
  Configuration,
  WardBudgetAllocationResourceApi,
} from '';
import type { GetAllWardBudgetAllocationsRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardBudgetAllocationResourceApi();

  const body = {
    // number | Zero-based page index (0..N) (optional)
    page: 56,
    // number | The size of the page to be returned (optional)
    size: 56,
    // Array<string> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. (optional)
    sort: ...,
  } satisfies GetAllWardBudgetAllocationsRequest;

  try {
    const data = await api.getAllWardBudgetAllocations(body);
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
| **page** | `number` | Zero-based page index (0..N) | [Optional] [Defaults to `0`] |
| **size** | `number` | The size of the page to be returned | [Optional] [Defaults to `20`] |
| **sort** | `Array<string>` | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [Optional] |

### Return type

[**Array&lt;WardBudgetAllocationDTO&gt;**](WardBudgetAllocationDTO.md)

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


## getWardBudgetAllocation

> WardBudgetAllocationDTO getWardBudgetAllocation(id)



### Example

```ts
import {
  Configuration,
  WardBudgetAllocationResourceApi,
} from '';
import type { GetWardBudgetAllocationRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardBudgetAllocationResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies GetWardBudgetAllocationRequest;

  try {
    const data = await api.getWardBudgetAllocation(body);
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

[**WardBudgetAllocationDTO**](WardBudgetAllocationDTO.md)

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


## partialUpdateWardBudgetAllocation

> WardBudgetAllocationDTO partialUpdateWardBudgetAllocation(id, wardBudgetAllocationDTO)



### Example

```ts
import {
  Configuration,
  WardBudgetAllocationResourceApi,
} from '';
import type { PartialUpdateWardBudgetAllocationRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardBudgetAllocationResourceApi();

  const body = {
    // number
    id: 789,
    // WardBudgetAllocationDTO
    wardBudgetAllocationDTO: ...,
  } satisfies PartialUpdateWardBudgetAllocationRequest;

  try {
    const data = await api.partialUpdateWardBudgetAllocation(body);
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
| **wardBudgetAllocationDTO** | [WardBudgetAllocationDTO](WardBudgetAllocationDTO.md) |  | |

### Return type

[**WardBudgetAllocationDTO**](WardBudgetAllocationDTO.md)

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


## updateWardBudgetAllocation

> WardBudgetAllocationDTO updateWardBudgetAllocation(id, wardBudgetAllocationDTO)



### Example

```ts
import {
  Configuration,
  WardBudgetAllocationResourceApi,
} from '';
import type { UpdateWardBudgetAllocationRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardBudgetAllocationResourceApi();

  const body = {
    // number
    id: 789,
    // WardBudgetAllocationDTO
    wardBudgetAllocationDTO: ...,
  } satisfies UpdateWardBudgetAllocationRequest;

  try {
    const data = await api.updateWardBudgetAllocation(body);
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
| **wardBudgetAllocationDTO** | [WardBudgetAllocationDTO](WardBudgetAllocationDTO.md) |  | |

### Return type

[**WardBudgetAllocationDTO**](WardBudgetAllocationDTO.md)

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

