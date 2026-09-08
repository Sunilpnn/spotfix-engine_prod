# WardProposalVoteResourceApi

All URIs are relative to *http://localhost:8081*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createWardProposalVote**](WardProposalVoteResourceApi.md#createwardproposalvote) | **POST** /api/ward-proposal-votes |  |
| [**deleteWardProposalVote**](WardProposalVoteResourceApi.md#deletewardproposalvote) | **DELETE** /api/ward-proposal-votes/{id} |  |
| [**getAllWardProposalVotes**](WardProposalVoteResourceApi.md#getallwardproposalvotes) | **GET** /api/ward-proposal-votes |  |
| [**getWardProposalVote**](WardProposalVoteResourceApi.md#getwardproposalvote) | **GET** /api/ward-proposal-votes/{id} |  |
| [**partialUpdateWardProposalVote**](WardProposalVoteResourceApi.md#partialupdatewardproposalvote) | **PATCH** /api/ward-proposal-votes/{id} |  |
| [**updateWardProposalVote**](WardProposalVoteResourceApi.md#updatewardproposalvote) | **PUT** /api/ward-proposal-votes/{id} |  |



## createWardProposalVote

> WardProposalVoteDTO createWardProposalVote(wardProposalVoteDTO)



### Example

```ts
import {
  Configuration,
  WardProposalVoteResourceApi,
} from '';
import type { CreateWardProposalVoteRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardProposalVoteResourceApi();

  const body = {
    // WardProposalVoteDTO
    wardProposalVoteDTO: ...,
  } satisfies CreateWardProposalVoteRequest;

  try {
    const data = await api.createWardProposalVote(body);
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
| **wardProposalVoteDTO** | [WardProposalVoteDTO](WardProposalVoteDTO.md) |  | |

### Return type

[**WardProposalVoteDTO**](WardProposalVoteDTO.md)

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


## deleteWardProposalVote

> deleteWardProposalVote(id)



### Example

```ts
import {
  Configuration,
  WardProposalVoteResourceApi,
} from '';
import type { DeleteWardProposalVoteRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardProposalVoteResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies DeleteWardProposalVoteRequest;

  try {
    const data = await api.deleteWardProposalVote(body);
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


## getAllWardProposalVotes

> Array&lt;WardProposalVoteDTO&gt; getAllWardProposalVotes(page, size, sort, eagerload)



### Example

```ts
import {
  Configuration,
  WardProposalVoteResourceApi,
} from '';
import type { GetAllWardProposalVotesRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardProposalVoteResourceApi();

  const body = {
    // number | Zero-based page index (0..N) (optional)
    page: 56,
    // number | The size of the page to be returned (optional)
    size: 56,
    // Array<string> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. (optional)
    sort: ...,
    // boolean (optional)
    eagerload: true,
  } satisfies GetAllWardProposalVotesRequest;

  try {
    const data = await api.getAllWardProposalVotes(body);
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

[**Array&lt;WardProposalVoteDTO&gt;**](WardProposalVoteDTO.md)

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


## getWardProposalVote

> WardProposalVoteDTO getWardProposalVote(id)



### Example

```ts
import {
  Configuration,
  WardProposalVoteResourceApi,
} from '';
import type { GetWardProposalVoteRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardProposalVoteResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies GetWardProposalVoteRequest;

  try {
    const data = await api.getWardProposalVote(body);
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

[**WardProposalVoteDTO**](WardProposalVoteDTO.md)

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


## partialUpdateWardProposalVote

> WardProposalVoteDTO partialUpdateWardProposalVote(id, wardProposalVoteDTO)



### Example

```ts
import {
  Configuration,
  WardProposalVoteResourceApi,
} from '';
import type { PartialUpdateWardProposalVoteRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardProposalVoteResourceApi();

  const body = {
    // number
    id: 789,
    // WardProposalVoteDTO
    wardProposalVoteDTO: ...,
  } satisfies PartialUpdateWardProposalVoteRequest;

  try {
    const data = await api.partialUpdateWardProposalVote(body);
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
| **wardProposalVoteDTO** | [WardProposalVoteDTO](WardProposalVoteDTO.md) |  | |

### Return type

[**WardProposalVoteDTO**](WardProposalVoteDTO.md)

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


## updateWardProposalVote

> WardProposalVoteDTO updateWardProposalVote(id, wardProposalVoteDTO)



### Example

```ts
import {
  Configuration,
  WardProposalVoteResourceApi,
} from '';
import type { UpdateWardProposalVoteRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardProposalVoteResourceApi();

  const body = {
    // number
    id: 789,
    // WardProposalVoteDTO
    wardProposalVoteDTO: ...,
  } satisfies UpdateWardProposalVoteRequest;

  try {
    const data = await api.updateWardProposalVote(body);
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
| **wardProposalVoteDTO** | [WardProposalVoteDTO](WardProposalVoteDTO.md) |  | |

### Return type

[**WardProposalVoteDTO**](WardProposalVoteDTO.md)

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

