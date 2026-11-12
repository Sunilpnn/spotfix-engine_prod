# WardDashboardResourceApi

All URIs are relative to *http://localhost:8081*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getAllWardDashboard**](WardDashboardResourceApi.md#getallwarddashboard) | **GET** /api/ward-dashboard |  |
| [**getWardDashboardByWardId**](WardDashboardResourceApi.md#getwarddashboardbywardid) | **GET** /api/ward-dashboard/ward/{wardId} |  |



## getAllWardDashboard

> Array&lt;WardDashboardDTO&gt; getAllWardDashboard()



### Example

```ts
import {
  Configuration,
  WardDashboardResourceApi,
} from '';
import type { GetAllWardDashboardRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardDashboardResourceApi();

  try {
    const data = await api.getAllWardDashboard();
    console.log(data);
  } catch (error) {
    console.error(error);
  }
}

// Run the test
example().catch(console.error);
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**Array&lt;WardDashboardDTO&gt;**](WardDashboardDTO.md)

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


## getWardDashboardByWardId

> WardDashboardDTO getWardDashboardByWardId(wardId)



### Example

```ts
import {
  Configuration,
  WardDashboardResourceApi,
} from '';
import type { GetWardDashboardByWardIdRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new WardDashboardResourceApi();

  const body = {
    // number
    wardId: 789,
  } satisfies GetWardDashboardByWardIdRequest;

  try {
    const data = await api.getWardDashboardByWardId(body);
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
| **wardId** | `number` |  | [Defaults to `undefined`] |

### Return type

[**WardDashboardDTO**](WardDashboardDTO.md)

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

