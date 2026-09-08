# PointTransactionResourceApi

All URIs are relative to *http://localhost:8081*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createPointTransaction**](PointTransactionResourceApi.md#createpointtransaction) | **POST** /api/point-transactions |  |
| [**deletePointTransaction**](PointTransactionResourceApi.md#deletepointtransaction) | **DELETE** /api/point-transactions/{id} |  |
| [**getAllPointTransactions**](PointTransactionResourceApi.md#getallpointtransactions) | **GET** /api/point-transactions |  |
| [**getPointTransaction**](PointTransactionResourceApi.md#getpointtransaction) | **GET** /api/point-transactions/{id} |  |
| [**partialUpdatePointTransaction**](PointTransactionResourceApi.md#partialupdatepointtransaction) | **PATCH** /api/point-transactions/{id} |  |
| [**updatePointTransaction**](PointTransactionResourceApi.md#updatepointtransaction) | **PUT** /api/point-transactions/{id} |  |



## createPointTransaction

> PointTransactionDTO createPointTransaction(pointTransactionDTO)



### Example

```ts
import {
  Configuration,
  PointTransactionResourceApi,
} from '';
import type { CreatePointTransactionRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new PointTransactionResourceApi();

  const body = {
    // PointTransactionDTO
    pointTransactionDTO: ...,
  } satisfies CreatePointTransactionRequest;

  try {
    const data = await api.createPointTransaction(body);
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
| **pointTransactionDTO** | [PointTransactionDTO](PointTransactionDTO.md) |  | |

### Return type

[**PointTransactionDTO**](PointTransactionDTO.md)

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


## deletePointTransaction

> deletePointTransaction(id)



### Example

```ts
import {
  Configuration,
  PointTransactionResourceApi,
} from '';
import type { DeletePointTransactionRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new PointTransactionResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies DeletePointTransactionRequest;

  try {
    const data = await api.deletePointTransaction(body);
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


## getAllPointTransactions

> Array&lt;PointTransactionDTO&gt; getAllPointTransactions(page, size, sort, eagerload)



### Example

```ts
import {
  Configuration,
  PointTransactionResourceApi,
} from '';
import type { GetAllPointTransactionsRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new PointTransactionResourceApi();

  const body = {
    // number | Zero-based page index (0..N) (optional)
    page: 56,
    // number | The size of the page to be returned (optional)
    size: 56,
    // Array<string> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. (optional)
    sort: ...,
    // boolean (optional)
    eagerload: true,
  } satisfies GetAllPointTransactionsRequest;

  try {
    const data = await api.getAllPointTransactions(body);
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

[**Array&lt;PointTransactionDTO&gt;**](PointTransactionDTO.md)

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


## getPointTransaction

> PointTransactionDTO getPointTransaction(id)



### Example

```ts
import {
  Configuration,
  PointTransactionResourceApi,
} from '';
import type { GetPointTransactionRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new PointTransactionResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies GetPointTransactionRequest;

  try {
    const data = await api.getPointTransaction(body);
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

[**PointTransactionDTO**](PointTransactionDTO.md)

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


## partialUpdatePointTransaction

> PointTransactionDTO partialUpdatePointTransaction(id, pointTransactionDTO)



### Example

```ts
import {
  Configuration,
  PointTransactionResourceApi,
} from '';
import type { PartialUpdatePointTransactionRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new PointTransactionResourceApi();

  const body = {
    // number
    id: 789,
    // PointTransactionDTO
    pointTransactionDTO: ...,
  } satisfies PartialUpdatePointTransactionRequest;

  try {
    const data = await api.partialUpdatePointTransaction(body);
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
| **pointTransactionDTO** | [PointTransactionDTO](PointTransactionDTO.md) |  | |

### Return type

[**PointTransactionDTO**](PointTransactionDTO.md)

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


## updatePointTransaction

> PointTransactionDTO updatePointTransaction(id, pointTransactionDTO)



### Example

```ts
import {
  Configuration,
  PointTransactionResourceApi,
} from '';
import type { UpdatePointTransactionRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new PointTransactionResourceApi();

  const body = {
    // number
    id: 789,
    // PointTransactionDTO
    pointTransactionDTO: ...,
  } satisfies UpdatePointTransactionRequest;

  try {
    const data = await api.updatePointTransaction(body);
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
| **pointTransactionDTO** | [PointTransactionDTO](PointTransactionDTO.md) |  | |

### Return type

[**PointTransactionDTO**](PointTransactionDTO.md)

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

