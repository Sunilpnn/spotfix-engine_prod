# WorkAssignmentResourceApi

All URIs are relative to *http://localhost:8081*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createWorkAssignment**](WorkAssignmentResourceApi.md#createworkassignment) | **POST** /api/work-assignments |  |
| [**deleteWorkAssignment**](WorkAssignmentResourceApi.md#deleteworkassignment) | **DELETE** /api/work-assignments/{id} |  |
| [**getAllWorkAssignments**](WorkAssignmentResourceApi.md#getallworkassignments) | **GET** /api/work-assignments |  |
| [**getWorkAssignment**](WorkAssignmentResourceApi.md#getworkassignment) | **GET** /api/work-assignments/{id} |  |
| [**partialUpdateWorkAssignment**](WorkAssignmentResourceApi.md#partialupdateworkassignment) | **PATCH** /api/work-assignments/{id} |  |
| [**updateWorkAssignment**](WorkAssignmentResourceApi.md#updateworkassignment) | **PUT** /api/work-assignments/{id} |  |



## createWorkAssignment

> WorkAssignmentDTO createWorkAssignment(workAssignmentDTO)



### Example

```ts
import {
  Configuration,
  WorkAssignmentResourceApi,
} from '';
import type { CreateWorkAssignmentRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WorkAssignmentResourceApi();

  const body = {
    // WorkAssignmentDTO
    workAssignmentDTO: ...,
  } satisfies CreateWorkAssignmentRequest;

  try {
    const data = await api.createWorkAssignment(body);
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
| **workAssignmentDTO** | [WorkAssignmentDTO](WorkAssignmentDTO.md) |  | |

### Return type

[**WorkAssignmentDTO**](WorkAssignmentDTO.md)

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


## deleteWorkAssignment

> deleteWorkAssignment(id)



### Example

```ts
import {
  Configuration,
  WorkAssignmentResourceApi,
} from '';
import type { DeleteWorkAssignmentRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WorkAssignmentResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies DeleteWorkAssignmentRequest;

  try {
    const data = await api.deleteWorkAssignment(body);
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


## getAllWorkAssignments

> Array&lt;WorkAssignmentDTO&gt; getAllWorkAssignments(page, size, sort, eagerload)



### Example

```ts
import {
  Configuration,
  WorkAssignmentResourceApi,
} from '';
import type { GetAllWorkAssignmentsRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WorkAssignmentResourceApi();

  const body = {
    // number | Zero-based page index (0..N) (optional)
    page: 56,
    // number | The size of the page to be returned (optional)
    size: 56,
    // Array<string> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. (optional)
    sort: ...,
    // boolean (optional)
    eagerload: true,
  } satisfies GetAllWorkAssignmentsRequest;

  try {
    const data = await api.getAllWorkAssignments(body);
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

[**Array&lt;WorkAssignmentDTO&gt;**](WorkAssignmentDTO.md)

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


## getWorkAssignment

> WorkAssignmentDTO getWorkAssignment(id)



### Example

```ts
import {
  Configuration,
  WorkAssignmentResourceApi,
} from '';
import type { GetWorkAssignmentRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WorkAssignmentResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies GetWorkAssignmentRequest;

  try {
    const data = await api.getWorkAssignment(body);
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

[**WorkAssignmentDTO**](WorkAssignmentDTO.md)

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


## partialUpdateWorkAssignment

> WorkAssignmentDTO partialUpdateWorkAssignment(id, workAssignmentDTO)



### Example

```ts
import {
  Configuration,
  WorkAssignmentResourceApi,
} from '';
import type { PartialUpdateWorkAssignmentRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WorkAssignmentResourceApi();

  const body = {
    // number
    id: 789,
    // WorkAssignmentDTO
    workAssignmentDTO: ...,
  } satisfies PartialUpdateWorkAssignmentRequest;

  try {
    const data = await api.partialUpdateWorkAssignment(body);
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
| **workAssignmentDTO** | [WorkAssignmentDTO](WorkAssignmentDTO.md) |  | |

### Return type

[**WorkAssignmentDTO**](WorkAssignmentDTO.md)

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


## updateWorkAssignment

> WorkAssignmentDTO updateWorkAssignment(id, workAssignmentDTO)



### Example

```ts
import {
  Configuration,
  WorkAssignmentResourceApi,
} from '';
import type { UpdateWorkAssignmentRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WorkAssignmentResourceApi();

  const body = {
    // number
    id: 789,
    // WorkAssignmentDTO
    workAssignmentDTO: ...,
  } satisfies UpdateWorkAssignmentRequest;

  try {
    const data = await api.updateWorkAssignment(body);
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
| **workAssignmentDTO** | [WorkAssignmentDTO](WorkAssignmentDTO.md) |  | |

### Return type

[**WorkAssignmentDTO**](WorkAssignmentDTO.md)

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

