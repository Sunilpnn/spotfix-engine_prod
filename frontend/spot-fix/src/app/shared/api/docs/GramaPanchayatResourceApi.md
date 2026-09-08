# GramaPanchayatResourceApi

All URIs are relative to *http://localhost:8081*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createGramaPanchayat**](GramaPanchayatResourceApi.md#creategramapanchayat) | **POST** /api/grama-panchayats |  |
| [**deleteGramaPanchayat**](GramaPanchayatResourceApi.md#deletegramapanchayat) | **DELETE** /api/grama-panchayats/{id} |  |
| [**getAllGramaPanchayats**](GramaPanchayatResourceApi.md#getallgramapanchayats) | **GET** /api/grama-panchayats |  |
| [**getGramaPanchayat**](GramaPanchayatResourceApi.md#getgramapanchayat) | **GET** /api/grama-panchayats/{id} |  |
| [**partialUpdateGramaPanchayat**](GramaPanchayatResourceApi.md#partialupdategramapanchayat) | **PATCH** /api/grama-panchayats/{id} |  |
| [**updateGramaPanchayat**](GramaPanchayatResourceApi.md#updategramapanchayat) | **PUT** /api/grama-panchayats/{id} |  |



## createGramaPanchayat

> GramaPanchayatDTO createGramaPanchayat(gramaPanchayatDTO)



### Example

```ts
import {
  Configuration,
  GramaPanchayatResourceApi,
} from '';
import type { CreateGramaPanchayatRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new GramaPanchayatResourceApi();

  const body = {
    // GramaPanchayatDTO
    gramaPanchayatDTO: ...,
  } satisfies CreateGramaPanchayatRequest;

  try {
    const data = await api.createGramaPanchayat(body);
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
| **gramaPanchayatDTO** | [GramaPanchayatDTO](GramaPanchayatDTO.md) |  | |

### Return type

[**GramaPanchayatDTO**](GramaPanchayatDTO.md)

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


## deleteGramaPanchayat

> deleteGramaPanchayat(id)



### Example

```ts
import {
  Configuration,
  GramaPanchayatResourceApi,
} from '';
import type { DeleteGramaPanchayatRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new GramaPanchayatResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies DeleteGramaPanchayatRequest;

  try {
    const data = await api.deleteGramaPanchayat(body);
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


## getAllGramaPanchayats

> Array&lt;GramaPanchayatDTO&gt; getAllGramaPanchayats(page, size, sort)



### Example

```ts
import {
  Configuration,
  GramaPanchayatResourceApi,
} from '';
import type { GetAllGramaPanchayatsRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new GramaPanchayatResourceApi();

  const body = {
    // number | Zero-based page index (0..N) (optional)
    page: 56,
    // number | The size of the page to be returned (optional)
    size: 56,
    // Array<string> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. (optional)
    sort: ...,
  } satisfies GetAllGramaPanchayatsRequest;

  try {
    const data = await api.getAllGramaPanchayats(body);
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

[**Array&lt;GramaPanchayatDTO&gt;**](GramaPanchayatDTO.md)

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


## getGramaPanchayat

> GramaPanchayatDTO getGramaPanchayat(id)



### Example

```ts
import {
  Configuration,
  GramaPanchayatResourceApi,
} from '';
import type { GetGramaPanchayatRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new GramaPanchayatResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies GetGramaPanchayatRequest;

  try {
    const data = await api.getGramaPanchayat(body);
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

[**GramaPanchayatDTO**](GramaPanchayatDTO.md)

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


## partialUpdateGramaPanchayat

> GramaPanchayatDTO partialUpdateGramaPanchayat(id, gramaPanchayatDTO)



### Example

```ts
import {
  Configuration,
  GramaPanchayatResourceApi,
} from '';
import type { PartialUpdateGramaPanchayatRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new GramaPanchayatResourceApi();

  const body = {
    // number
    id: 789,
    // GramaPanchayatDTO
    gramaPanchayatDTO: ...,
  } satisfies PartialUpdateGramaPanchayatRequest;

  try {
    const data = await api.partialUpdateGramaPanchayat(body);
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
| **gramaPanchayatDTO** | [GramaPanchayatDTO](GramaPanchayatDTO.md) |  | |

### Return type

[**GramaPanchayatDTO**](GramaPanchayatDTO.md)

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


## updateGramaPanchayat

> GramaPanchayatDTO updateGramaPanchayat(id, gramaPanchayatDTO)



### Example

```ts
import {
  Configuration,
  GramaPanchayatResourceApi,
} from '';
import type { UpdateGramaPanchayatRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new GramaPanchayatResourceApi();

  const body = {
    // number
    id: 789,
    // GramaPanchayatDTO
    gramaPanchayatDTO: ...,
  } satisfies UpdateGramaPanchayatRequest;

  try {
    const data = await api.updateGramaPanchayat(body);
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
| **gramaPanchayatDTO** | [GramaPanchayatDTO](GramaPanchayatDTO.md) |  | |

### Return type

[**GramaPanchayatDTO**](GramaPanchayatDTO.md)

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

