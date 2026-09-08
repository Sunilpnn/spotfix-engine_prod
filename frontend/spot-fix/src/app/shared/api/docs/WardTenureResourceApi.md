# WardTenureResourceApi

All URIs are relative to *http://localhost:8081*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createWardTenure**](WardTenureResourceApi.md#createwardtenure) | **POST** /api/ward-tenures |  |
| [**deleteWardTenure**](WardTenureResourceApi.md#deletewardtenure) | **DELETE** /api/ward-tenures/{id} |  |
| [**getAllWardTenures**](WardTenureResourceApi.md#getallwardtenures) | **GET** /api/ward-tenures |  |
| [**getWardTenure**](WardTenureResourceApi.md#getwardtenure) | **GET** /api/ward-tenures/{id} |  |
| [**partialUpdateWardTenure**](WardTenureResourceApi.md#partialupdatewardtenure) | **PATCH** /api/ward-tenures/{id} |  |
| [**updateWardTenure**](WardTenureResourceApi.md#updatewardtenure) | **PUT** /api/ward-tenures/{id} |  |



## createWardTenure

> WardTenureDTO createWardTenure(wardTenureDTO)



### Example

```ts
import {
  Configuration,
  WardTenureResourceApi,
} from '';
import type { CreateWardTenureRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardTenureResourceApi();

  const body = {
    // WardTenureDTO
    wardTenureDTO: ...,
  } satisfies CreateWardTenureRequest;

  try {
    const data = await api.createWardTenure(body);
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
| **wardTenureDTO** | [WardTenureDTO](WardTenureDTO.md) |  | |

### Return type

[**WardTenureDTO**](WardTenureDTO.md)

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


## deleteWardTenure

> deleteWardTenure(id)



### Example

```ts
import {
  Configuration,
  WardTenureResourceApi,
} from '';
import type { DeleteWardTenureRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardTenureResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies DeleteWardTenureRequest;

  try {
    const data = await api.deleteWardTenure(body);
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


## getAllWardTenures

> Array&lt;WardTenureDTO&gt; getAllWardTenures(page, size, sort, eagerload)



### Example

```ts
import {
  Configuration,
  WardTenureResourceApi,
} from '';
import type { GetAllWardTenuresRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardTenureResourceApi();

  const body = {
    // number | Zero-based page index (0..N) (optional)
    page: 56,
    // number | The size of the page to be returned (optional)
    size: 56,
    // Array<string> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. (optional)
    sort: ...,
    // boolean (optional)
    eagerload: true,
  } satisfies GetAllWardTenuresRequest;

  try {
    const data = await api.getAllWardTenures(body);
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
| **eagerload** | `boolean` |  | [Optional] [Defaults to `true`] |

### Return type

[**Array&lt;WardTenureDTO&gt;**](WardTenureDTO.md)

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


## getWardTenure

> WardTenureDTO getWardTenure(id)



### Example

```ts
import {
  Configuration,
  WardTenureResourceApi,
} from '';
import type { GetWardTenureRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardTenureResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies GetWardTenureRequest;

  try {
    const data = await api.getWardTenure(body);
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

[**WardTenureDTO**](WardTenureDTO.md)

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


## partialUpdateWardTenure

> WardTenureDTO partialUpdateWardTenure(id, wardTenureDTO)



### Example

```ts
import {
  Configuration,
  WardTenureResourceApi,
} from '';
import type { PartialUpdateWardTenureRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardTenureResourceApi();

  const body = {
    // number
    id: 789,
    // WardTenureDTO
    wardTenureDTO: ...,
  } satisfies PartialUpdateWardTenureRequest;

  try {
    const data = await api.partialUpdateWardTenure(body);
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
| **wardTenureDTO** | [WardTenureDTO](WardTenureDTO.md) |  | |

### Return type

[**WardTenureDTO**](WardTenureDTO.md)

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


## updateWardTenure

> WardTenureDTO updateWardTenure(id, wardTenureDTO)



### Example

```ts
import {
  Configuration,
  WardTenureResourceApi,
} from '';
import type { UpdateWardTenureRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardTenureResourceApi();

  const body = {
    // number
    id: 789,
    // WardTenureDTO
    wardTenureDTO: ...,
  } satisfies UpdateWardTenureRequest;

  try {
    const data = await api.updateWardTenure(body);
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
| **wardTenureDTO** | [WardTenureDTO](WardTenureDTO.md) |  | |

### Return type

[**WardTenureDTO**](WardTenureDTO.md)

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

