# BudgetLedgerResourceApi

All URIs are relative to *http://localhost:8081*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**countBudgetLedgers**](BudgetLedgerResourceApi.md#countbudgetledgers) | **GET** /api/budget-ledgers/count |  |
| [**createBudgetLedger**](BudgetLedgerResourceApi.md#createbudgetledger) | **POST** /api/budget-ledgers |  |
| [**deleteBudgetLedger**](BudgetLedgerResourceApi.md#deletebudgetledger) | **DELETE** /api/budget-ledgers/{id} |  |
| [**getAllBudgetLedgers**](BudgetLedgerResourceApi.md#getallbudgetledgers) | **GET** /api/budget-ledgers |  |
| [**getBudgetLedger**](BudgetLedgerResourceApi.md#getbudgetledger) | **GET** /api/budget-ledgers/{id} |  |
| [**partialUpdateBudgetLedger**](BudgetLedgerResourceApi.md#partialupdatebudgetledger) | **PATCH** /api/budget-ledgers/{id} |  |
| [**updateBudgetLedger**](BudgetLedgerResourceApi.md#updatebudgetledger) | **PUT** /api/budget-ledgers/{id} |  |



## countBudgetLedgers

> number countBudgetLedgers(idGreaterThan, idLessThan, idGreaterThanOrEqual, idLessThanOrEqual, idEquals, idNotEquals, idSpecified, idIn, idNotIn, fundSourceEquals, fundSourceNotEquals, fundSourceSpecified, fundSourceIn, fundSourceNotIn, sanctionOrderNumberContains, sanctionOrderNumberDoesNotContain, sanctionOrderNumberEquals, sanctionOrderNumberNotEquals, sanctionOrderNumberSpecified, sanctionOrderNumberIn, sanctionOrderNumberNotIn, allocatedAmountGreaterThan, allocatedAmountLessThan, allocatedAmountGreaterThanOrEqual, allocatedAmountLessThanOrEqual, allocatedAmountEquals, allocatedAmountNotEquals, allocatedAmountSpecified, allocatedAmountIn, allocatedAmountNotIn, disbursedAmountGreaterThan, disbursedAmountLessThan, disbursedAmountGreaterThanOrEqual, disbursedAmountLessThanOrEqual, disbursedAmountEquals, disbursedAmountNotEquals, disbursedAmountSpecified, disbursedAmountIn, disbursedAmountNotIn, transactionDateGreaterThan, transactionDateLessThan, transactionDateGreaterThanOrEqual, transactionDateLessThanOrEqual, transactionDateEquals, transactionDateNotEquals, transactionDateSpecified, transactionDateIn, transactionDateNotIn, contractorNameContains, contractorNameDoesNotContain, contractorNameEquals, contractorNameNotEquals, contractorNameSpecified, contractorNameIn, contractorNameNotIn, contractorPanOrGstinContains, contractorPanOrGstinDoesNotContain, contractorPanOrGstinEquals, contractorPanOrGstinNotEquals, contractorPanOrGstinSpecified, contractorPanOrGstinIn, contractorPanOrGstinNotIn, invoiceUrlContains, invoiceUrlDoesNotContain, invoiceUrlEquals, invoiceUrlNotEquals, invoiceUrlSpecified, invoiceUrlIn, invoiceUrlNotIn, workPlanIdGreaterThan, workPlanIdLessThan, workPlanIdGreaterThanOrEqual, workPlanIdLessThanOrEqual, workPlanIdEquals, workPlanIdNotEquals, workPlanIdSpecified, workPlanIdIn, workPlanIdNotIn, distinct)



### Example

```ts
import {
  Configuration,
  BudgetLedgerResourceApi,
} from '';
import type { CountBudgetLedgersRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new BudgetLedgerResourceApi();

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
    // 'PANCHAYAT_OWN_FUND' | 'STATE_PLAN_FUND' | 'CFC_GRANT' | 'WARD_DEVELOPMENT_FUND' | 'CSR_OR_PUBLIC_CONTRIBUTION' (optional)
    fundSourceEquals: fundSourceEquals_example,
    // 'PANCHAYAT_OWN_FUND' | 'STATE_PLAN_FUND' | 'CFC_GRANT' | 'WARD_DEVELOPMENT_FUND' | 'CSR_OR_PUBLIC_CONTRIBUTION' (optional)
    fundSourceNotEquals: fundSourceNotEquals_example,
    // boolean (optional)
    fundSourceSpecified: true,
    // Array<'PANCHAYAT_OWN_FUND' | 'STATE_PLAN_FUND' | 'CFC_GRANT' | 'WARD_DEVELOPMENT_FUND' | 'CSR_OR_PUBLIC_CONTRIBUTION'> (optional)
    fundSourceIn: ...,
    // Array<'PANCHAYAT_OWN_FUND' | 'STATE_PLAN_FUND' | 'CFC_GRANT' | 'WARD_DEVELOPMENT_FUND' | 'CSR_OR_PUBLIC_CONTRIBUTION'> (optional)
    fundSourceNotIn: ...,
    // string (optional)
    sanctionOrderNumberContains: sanctionOrderNumberContains_example,
    // string (optional)
    sanctionOrderNumberDoesNotContain: sanctionOrderNumberDoesNotContain_example,
    // string (optional)
    sanctionOrderNumberEquals: sanctionOrderNumberEquals_example,
    // string (optional)
    sanctionOrderNumberNotEquals: sanctionOrderNumberNotEquals_example,
    // boolean (optional)
    sanctionOrderNumberSpecified: true,
    // Array<string> (optional)
    sanctionOrderNumberIn: ...,
    // Array<string> (optional)
    sanctionOrderNumberNotIn: ...,
    // number (optional)
    allocatedAmountGreaterThan: 8.14,
    // number (optional)
    allocatedAmountLessThan: 8.14,
    // number (optional)
    allocatedAmountGreaterThanOrEqual: 8.14,
    // number (optional)
    allocatedAmountLessThanOrEqual: 8.14,
    // number (optional)
    allocatedAmountEquals: 8.14,
    // number (optional)
    allocatedAmountNotEquals: 8.14,
    // boolean (optional)
    allocatedAmountSpecified: true,
    // Array<number> (optional)
    allocatedAmountIn: ...,
    // Array<number> (optional)
    allocatedAmountNotIn: ...,
    // number (optional)
    disbursedAmountGreaterThan: 8.14,
    // number (optional)
    disbursedAmountLessThan: 8.14,
    // number (optional)
    disbursedAmountGreaterThanOrEqual: 8.14,
    // number (optional)
    disbursedAmountLessThanOrEqual: 8.14,
    // number (optional)
    disbursedAmountEquals: 8.14,
    // number (optional)
    disbursedAmountNotEquals: 8.14,
    // boolean (optional)
    disbursedAmountSpecified: true,
    // Array<number> (optional)
    disbursedAmountIn: ...,
    // Array<number> (optional)
    disbursedAmountNotIn: ...,
    // Date (optional)
    transactionDateGreaterThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    transactionDateLessThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    transactionDateGreaterThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    transactionDateLessThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    transactionDateEquals: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    transactionDateNotEquals: 2013-10-20T19:20:30+01:00,
    // boolean (optional)
    transactionDateSpecified: true,
    // Array<Date> (optional)
    transactionDateIn: ...,
    // Array<Date> (optional)
    transactionDateNotIn: ...,
    // string (optional)
    contractorNameContains: contractorNameContains_example,
    // string (optional)
    contractorNameDoesNotContain: contractorNameDoesNotContain_example,
    // string (optional)
    contractorNameEquals: contractorNameEquals_example,
    // string (optional)
    contractorNameNotEquals: contractorNameNotEquals_example,
    // boolean (optional)
    contractorNameSpecified: true,
    // Array<string> (optional)
    contractorNameIn: ...,
    // Array<string> (optional)
    contractorNameNotIn: ...,
    // string (optional)
    contractorPanOrGstinContains: contractorPanOrGstinContains_example,
    // string (optional)
    contractorPanOrGstinDoesNotContain: contractorPanOrGstinDoesNotContain_example,
    // string (optional)
    contractorPanOrGstinEquals: contractorPanOrGstinEquals_example,
    // string (optional)
    contractorPanOrGstinNotEquals: contractorPanOrGstinNotEquals_example,
    // boolean (optional)
    contractorPanOrGstinSpecified: true,
    // Array<string> (optional)
    contractorPanOrGstinIn: ...,
    // Array<string> (optional)
    contractorPanOrGstinNotIn: ...,
    // string (optional)
    invoiceUrlContains: invoiceUrlContains_example,
    // string (optional)
    invoiceUrlDoesNotContain: invoiceUrlDoesNotContain_example,
    // string (optional)
    invoiceUrlEquals: invoiceUrlEquals_example,
    // string (optional)
    invoiceUrlNotEquals: invoiceUrlNotEquals_example,
    // boolean (optional)
    invoiceUrlSpecified: true,
    // Array<string> (optional)
    invoiceUrlIn: ...,
    // Array<string> (optional)
    invoiceUrlNotIn: ...,
    // number (optional)
    workPlanIdGreaterThan: 789,
    // number (optional)
    workPlanIdLessThan: 789,
    // number (optional)
    workPlanIdGreaterThanOrEqual: 789,
    // number (optional)
    workPlanIdLessThanOrEqual: 789,
    // number (optional)
    workPlanIdEquals: 789,
    // number (optional)
    workPlanIdNotEquals: 789,
    // boolean (optional)
    workPlanIdSpecified: true,
    // Array<number> (optional)
    workPlanIdIn: ...,
    // Array<number> (optional)
    workPlanIdNotIn: ...,
    // boolean (optional)
    distinct: true,
  } satisfies CountBudgetLedgersRequest;

  try {
    const data = await api.countBudgetLedgers(body);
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
| **fundSourceEquals** | `PANCHAYAT_OWN_FUND`, `STATE_PLAN_FUND`, `CFC_GRANT`, `WARD_DEVELOPMENT_FUND`, `CSR_OR_PUBLIC_CONTRIBUTION` |  | [Optional] [Defaults to `undefined`] [Enum: PANCHAYAT_OWN_FUND, STATE_PLAN_FUND, CFC_GRANT, WARD_DEVELOPMENT_FUND, CSR_OR_PUBLIC_CONTRIBUTION] |
| **fundSourceNotEquals** | `PANCHAYAT_OWN_FUND`, `STATE_PLAN_FUND`, `CFC_GRANT`, `WARD_DEVELOPMENT_FUND`, `CSR_OR_PUBLIC_CONTRIBUTION` |  | [Optional] [Defaults to `undefined`] [Enum: PANCHAYAT_OWN_FUND, STATE_PLAN_FUND, CFC_GRANT, WARD_DEVELOPMENT_FUND, CSR_OR_PUBLIC_CONTRIBUTION] |
| **fundSourceSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **fundSourceIn** | `PANCHAYAT_OWN_FUND`, `STATE_PLAN_FUND`, `CFC_GRANT`, `WARD_DEVELOPMENT_FUND`, `CSR_OR_PUBLIC_CONTRIBUTION` |  | [Optional] [Enum: PANCHAYAT_OWN_FUND, STATE_PLAN_FUND, CFC_GRANT, WARD_DEVELOPMENT_FUND, CSR_OR_PUBLIC_CONTRIBUTION] |
| **fundSourceNotIn** | `PANCHAYAT_OWN_FUND`, `STATE_PLAN_FUND`, `CFC_GRANT`, `WARD_DEVELOPMENT_FUND`, `CSR_OR_PUBLIC_CONTRIBUTION` |  | [Optional] [Enum: PANCHAYAT_OWN_FUND, STATE_PLAN_FUND, CFC_GRANT, WARD_DEVELOPMENT_FUND, CSR_OR_PUBLIC_CONTRIBUTION] |
| **sanctionOrderNumberContains** | `string` |  | [Optional] [Defaults to `undefined`] |
| **sanctionOrderNumberDoesNotContain** | `string` |  | [Optional] [Defaults to `undefined`] |
| **sanctionOrderNumberEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **sanctionOrderNumberNotEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **sanctionOrderNumberSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **sanctionOrderNumberIn** | `Array<string>` |  | [Optional] |
| **sanctionOrderNumberNotIn** | `Array<string>` |  | [Optional] |
| **allocatedAmountGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountIn** | `Array<number>` |  | [Optional] |
| **allocatedAmountNotIn** | `Array<number>` |  | [Optional] |
| **disbursedAmountGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountIn** | `Array<number>` |  | [Optional] |
| **disbursedAmountNotIn** | `Array<number>` |  | [Optional] |
| **transactionDateGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateIn** | `Array<Date>` |  | [Optional] |
| **transactionDateNotIn** | `Array<Date>` |  | [Optional] |
| **contractorNameContains** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorNameDoesNotContain** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorNameEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorNameNotEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorNameSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **contractorNameIn** | `Array<string>` |  | [Optional] |
| **contractorNameNotIn** | `Array<string>` |  | [Optional] |
| **contractorPanOrGstinContains** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorPanOrGstinDoesNotContain** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorPanOrGstinEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorPanOrGstinNotEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorPanOrGstinSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **contractorPanOrGstinIn** | `Array<string>` |  | [Optional] |
| **contractorPanOrGstinNotIn** | `Array<string>` |  | [Optional] |
| **invoiceUrlContains** | `string` |  | [Optional] [Defaults to `undefined`] |
| **invoiceUrlDoesNotContain** | `string` |  | [Optional] [Defaults to `undefined`] |
| **invoiceUrlEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **invoiceUrlNotEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **invoiceUrlSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **invoiceUrlIn** | `Array<string>` |  | [Optional] |
| **invoiceUrlNotIn** | `Array<string>` |  | [Optional] |
| **workPlanIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdIn** | `Array<number>` |  | [Optional] |
| **workPlanIdNotIn** | `Array<number>` |  | [Optional] |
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


## createBudgetLedger

> BudgetLedgerDTO createBudgetLedger(budgetLedgerDTO)



### Example

```ts
import {
  Configuration,
  BudgetLedgerResourceApi,
} from '';
import type { CreateBudgetLedgerRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new BudgetLedgerResourceApi();

  const body = {
    // BudgetLedgerDTO
    budgetLedgerDTO: ...,
  } satisfies CreateBudgetLedgerRequest;

  try {
    const data = await api.createBudgetLedger(body);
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
| **budgetLedgerDTO** | [BudgetLedgerDTO](BudgetLedgerDTO.md) |  | |

### Return type

[**BudgetLedgerDTO**](BudgetLedgerDTO.md)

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


## deleteBudgetLedger

> deleteBudgetLedger(id)



### Example

```ts
import {
  Configuration,
  BudgetLedgerResourceApi,
} from '';
import type { DeleteBudgetLedgerRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new BudgetLedgerResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies DeleteBudgetLedgerRequest;

  try {
    const data = await api.deleteBudgetLedger(body);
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


## getAllBudgetLedgers

> Array&lt;BudgetLedgerDTO&gt; getAllBudgetLedgers(idGreaterThan, idLessThan, idGreaterThanOrEqual, idLessThanOrEqual, idEquals, idNotEquals, idSpecified, idIn, idNotIn, fundSourceEquals, fundSourceNotEquals, fundSourceSpecified, fundSourceIn, fundSourceNotIn, sanctionOrderNumberContains, sanctionOrderNumberDoesNotContain, sanctionOrderNumberEquals, sanctionOrderNumberNotEquals, sanctionOrderNumberSpecified, sanctionOrderNumberIn, sanctionOrderNumberNotIn, allocatedAmountGreaterThan, allocatedAmountLessThan, allocatedAmountGreaterThanOrEqual, allocatedAmountLessThanOrEqual, allocatedAmountEquals, allocatedAmountNotEquals, allocatedAmountSpecified, allocatedAmountIn, allocatedAmountNotIn, disbursedAmountGreaterThan, disbursedAmountLessThan, disbursedAmountGreaterThanOrEqual, disbursedAmountLessThanOrEqual, disbursedAmountEquals, disbursedAmountNotEquals, disbursedAmountSpecified, disbursedAmountIn, disbursedAmountNotIn, transactionDateGreaterThan, transactionDateLessThan, transactionDateGreaterThanOrEqual, transactionDateLessThanOrEqual, transactionDateEquals, transactionDateNotEquals, transactionDateSpecified, transactionDateIn, transactionDateNotIn, contractorNameContains, contractorNameDoesNotContain, contractorNameEquals, contractorNameNotEquals, contractorNameSpecified, contractorNameIn, contractorNameNotIn, contractorPanOrGstinContains, contractorPanOrGstinDoesNotContain, contractorPanOrGstinEquals, contractorPanOrGstinNotEquals, contractorPanOrGstinSpecified, contractorPanOrGstinIn, contractorPanOrGstinNotIn, invoiceUrlContains, invoiceUrlDoesNotContain, invoiceUrlEquals, invoiceUrlNotEquals, invoiceUrlSpecified, invoiceUrlIn, invoiceUrlNotIn, workPlanIdGreaterThan, workPlanIdLessThan, workPlanIdGreaterThanOrEqual, workPlanIdLessThanOrEqual, workPlanIdEquals, workPlanIdNotEquals, workPlanIdSpecified, workPlanIdIn, workPlanIdNotIn, distinct, page, size, sort)



### Example

```ts
import {
  Configuration,
  BudgetLedgerResourceApi,
} from '';
import type { GetAllBudgetLedgersRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new BudgetLedgerResourceApi();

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
    // 'PANCHAYAT_OWN_FUND' | 'STATE_PLAN_FUND' | 'CFC_GRANT' | 'WARD_DEVELOPMENT_FUND' | 'CSR_OR_PUBLIC_CONTRIBUTION' (optional)
    fundSourceEquals: fundSourceEquals_example,
    // 'PANCHAYAT_OWN_FUND' | 'STATE_PLAN_FUND' | 'CFC_GRANT' | 'WARD_DEVELOPMENT_FUND' | 'CSR_OR_PUBLIC_CONTRIBUTION' (optional)
    fundSourceNotEquals: fundSourceNotEquals_example,
    // boolean (optional)
    fundSourceSpecified: true,
    // Array<'PANCHAYAT_OWN_FUND' | 'STATE_PLAN_FUND' | 'CFC_GRANT' | 'WARD_DEVELOPMENT_FUND' | 'CSR_OR_PUBLIC_CONTRIBUTION'> (optional)
    fundSourceIn: ...,
    // Array<'PANCHAYAT_OWN_FUND' | 'STATE_PLAN_FUND' | 'CFC_GRANT' | 'WARD_DEVELOPMENT_FUND' | 'CSR_OR_PUBLIC_CONTRIBUTION'> (optional)
    fundSourceNotIn: ...,
    // string (optional)
    sanctionOrderNumberContains: sanctionOrderNumberContains_example,
    // string (optional)
    sanctionOrderNumberDoesNotContain: sanctionOrderNumberDoesNotContain_example,
    // string (optional)
    sanctionOrderNumberEquals: sanctionOrderNumberEquals_example,
    // string (optional)
    sanctionOrderNumberNotEquals: sanctionOrderNumberNotEquals_example,
    // boolean (optional)
    sanctionOrderNumberSpecified: true,
    // Array<string> (optional)
    sanctionOrderNumberIn: ...,
    // Array<string> (optional)
    sanctionOrderNumberNotIn: ...,
    // number (optional)
    allocatedAmountGreaterThan: 8.14,
    // number (optional)
    allocatedAmountLessThan: 8.14,
    // number (optional)
    allocatedAmountGreaterThanOrEqual: 8.14,
    // number (optional)
    allocatedAmountLessThanOrEqual: 8.14,
    // number (optional)
    allocatedAmountEquals: 8.14,
    // number (optional)
    allocatedAmountNotEquals: 8.14,
    // boolean (optional)
    allocatedAmountSpecified: true,
    // Array<number> (optional)
    allocatedAmountIn: ...,
    // Array<number> (optional)
    allocatedAmountNotIn: ...,
    // number (optional)
    disbursedAmountGreaterThan: 8.14,
    // number (optional)
    disbursedAmountLessThan: 8.14,
    // number (optional)
    disbursedAmountGreaterThanOrEqual: 8.14,
    // number (optional)
    disbursedAmountLessThanOrEqual: 8.14,
    // number (optional)
    disbursedAmountEquals: 8.14,
    // number (optional)
    disbursedAmountNotEquals: 8.14,
    // boolean (optional)
    disbursedAmountSpecified: true,
    // Array<number> (optional)
    disbursedAmountIn: ...,
    // Array<number> (optional)
    disbursedAmountNotIn: ...,
    // Date (optional)
    transactionDateGreaterThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    transactionDateLessThan: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    transactionDateGreaterThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    transactionDateLessThanOrEqual: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    transactionDateEquals: 2013-10-20T19:20:30+01:00,
    // Date (optional)
    transactionDateNotEquals: 2013-10-20T19:20:30+01:00,
    // boolean (optional)
    transactionDateSpecified: true,
    // Array<Date> (optional)
    transactionDateIn: ...,
    // Array<Date> (optional)
    transactionDateNotIn: ...,
    // string (optional)
    contractorNameContains: contractorNameContains_example,
    // string (optional)
    contractorNameDoesNotContain: contractorNameDoesNotContain_example,
    // string (optional)
    contractorNameEquals: contractorNameEquals_example,
    // string (optional)
    contractorNameNotEquals: contractorNameNotEquals_example,
    // boolean (optional)
    contractorNameSpecified: true,
    // Array<string> (optional)
    contractorNameIn: ...,
    // Array<string> (optional)
    contractorNameNotIn: ...,
    // string (optional)
    contractorPanOrGstinContains: contractorPanOrGstinContains_example,
    // string (optional)
    contractorPanOrGstinDoesNotContain: contractorPanOrGstinDoesNotContain_example,
    // string (optional)
    contractorPanOrGstinEquals: contractorPanOrGstinEquals_example,
    // string (optional)
    contractorPanOrGstinNotEquals: contractorPanOrGstinNotEquals_example,
    // boolean (optional)
    contractorPanOrGstinSpecified: true,
    // Array<string> (optional)
    contractorPanOrGstinIn: ...,
    // Array<string> (optional)
    contractorPanOrGstinNotIn: ...,
    // string (optional)
    invoiceUrlContains: invoiceUrlContains_example,
    // string (optional)
    invoiceUrlDoesNotContain: invoiceUrlDoesNotContain_example,
    // string (optional)
    invoiceUrlEquals: invoiceUrlEquals_example,
    // string (optional)
    invoiceUrlNotEquals: invoiceUrlNotEquals_example,
    // boolean (optional)
    invoiceUrlSpecified: true,
    // Array<string> (optional)
    invoiceUrlIn: ...,
    // Array<string> (optional)
    invoiceUrlNotIn: ...,
    // number (optional)
    workPlanIdGreaterThan: 789,
    // number (optional)
    workPlanIdLessThan: 789,
    // number (optional)
    workPlanIdGreaterThanOrEqual: 789,
    // number (optional)
    workPlanIdLessThanOrEqual: 789,
    // number (optional)
    workPlanIdEquals: 789,
    // number (optional)
    workPlanIdNotEquals: 789,
    // boolean (optional)
    workPlanIdSpecified: true,
    // Array<number> (optional)
    workPlanIdIn: ...,
    // Array<number> (optional)
    workPlanIdNotIn: ...,
    // boolean (optional)
    distinct: true,
    // number | Zero-based page index (0..N) (optional)
    page: 56,
    // number | The size of the page to be returned (optional)
    size: 56,
    // Array<string> | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. (optional)
    sort: ...,
  } satisfies GetAllBudgetLedgersRequest;

  try {
    const data = await api.getAllBudgetLedgers(body);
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
| **fundSourceEquals** | `PANCHAYAT_OWN_FUND`, `STATE_PLAN_FUND`, `CFC_GRANT`, `WARD_DEVELOPMENT_FUND`, `CSR_OR_PUBLIC_CONTRIBUTION` |  | [Optional] [Defaults to `undefined`] [Enum: PANCHAYAT_OWN_FUND, STATE_PLAN_FUND, CFC_GRANT, WARD_DEVELOPMENT_FUND, CSR_OR_PUBLIC_CONTRIBUTION] |
| **fundSourceNotEquals** | `PANCHAYAT_OWN_FUND`, `STATE_PLAN_FUND`, `CFC_GRANT`, `WARD_DEVELOPMENT_FUND`, `CSR_OR_PUBLIC_CONTRIBUTION` |  | [Optional] [Defaults to `undefined`] [Enum: PANCHAYAT_OWN_FUND, STATE_PLAN_FUND, CFC_GRANT, WARD_DEVELOPMENT_FUND, CSR_OR_PUBLIC_CONTRIBUTION] |
| **fundSourceSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **fundSourceIn** | `PANCHAYAT_OWN_FUND`, `STATE_PLAN_FUND`, `CFC_GRANT`, `WARD_DEVELOPMENT_FUND`, `CSR_OR_PUBLIC_CONTRIBUTION` |  | [Optional] [Enum: PANCHAYAT_OWN_FUND, STATE_PLAN_FUND, CFC_GRANT, WARD_DEVELOPMENT_FUND, CSR_OR_PUBLIC_CONTRIBUTION] |
| **fundSourceNotIn** | `PANCHAYAT_OWN_FUND`, `STATE_PLAN_FUND`, `CFC_GRANT`, `WARD_DEVELOPMENT_FUND`, `CSR_OR_PUBLIC_CONTRIBUTION` |  | [Optional] [Enum: PANCHAYAT_OWN_FUND, STATE_PLAN_FUND, CFC_GRANT, WARD_DEVELOPMENT_FUND, CSR_OR_PUBLIC_CONTRIBUTION] |
| **sanctionOrderNumberContains** | `string` |  | [Optional] [Defaults to `undefined`] |
| **sanctionOrderNumberDoesNotContain** | `string` |  | [Optional] [Defaults to `undefined`] |
| **sanctionOrderNumberEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **sanctionOrderNumberNotEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **sanctionOrderNumberSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **sanctionOrderNumberIn** | `Array<string>` |  | [Optional] |
| **sanctionOrderNumberNotIn** | `Array<string>` |  | [Optional] |
| **allocatedAmountGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **allocatedAmountIn** | `Array<number>` |  | [Optional] |
| **allocatedAmountNotIn** | `Array<number>` |  | [Optional] |
| **disbursedAmountGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **disbursedAmountIn** | `Array<number>` |  | [Optional] |
| **disbursedAmountNotIn** | `Array<number>` |  | [Optional] |
| **transactionDateGreaterThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateLessThan** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateGreaterThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateLessThanOrEqual** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateNotEquals** | `Date` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **transactionDateIn** | `Array<Date>` |  | [Optional] |
| **transactionDateNotIn** | `Array<Date>` |  | [Optional] |
| **contractorNameContains** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorNameDoesNotContain** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorNameEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorNameNotEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorNameSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **contractorNameIn** | `Array<string>` |  | [Optional] |
| **contractorNameNotIn** | `Array<string>` |  | [Optional] |
| **contractorPanOrGstinContains** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorPanOrGstinDoesNotContain** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorPanOrGstinEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorPanOrGstinNotEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **contractorPanOrGstinSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **contractorPanOrGstinIn** | `Array<string>` |  | [Optional] |
| **contractorPanOrGstinNotIn** | `Array<string>` |  | [Optional] |
| **invoiceUrlContains** | `string` |  | [Optional] [Defaults to `undefined`] |
| **invoiceUrlDoesNotContain** | `string` |  | [Optional] [Defaults to `undefined`] |
| **invoiceUrlEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **invoiceUrlNotEquals** | `string` |  | [Optional] [Defaults to `undefined`] |
| **invoiceUrlSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **invoiceUrlIn** | `Array<string>` |  | [Optional] |
| **invoiceUrlNotIn** | `Array<string>` |  | [Optional] |
| **workPlanIdGreaterThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdLessThan** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdGreaterThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdLessThanOrEqual** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdNotEquals** | `number` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdSpecified** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **workPlanIdIn** | `Array<number>` |  | [Optional] |
| **workPlanIdNotIn** | `Array<number>` |  | [Optional] |
| **distinct** | `boolean` |  | [Optional] [Defaults to `undefined`] |
| **page** | `number` | Zero-based page index (0..N) | [Optional] [Defaults to `0`] |
| **size** | `number` | The size of the page to be returned | [Optional] [Defaults to `20`] |
| **sort** | `Array<string>` | Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported. | [Optional] |

### Return type

[**Array&lt;BudgetLedgerDTO&gt;**](BudgetLedgerDTO.md)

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


## getBudgetLedger

> BudgetLedgerDTO getBudgetLedger(id)



### Example

```ts
import {
  Configuration,
  BudgetLedgerResourceApi,
} from '';
import type { GetBudgetLedgerRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new BudgetLedgerResourceApi();

  const body = {
    // number
    id: 789,
  } satisfies GetBudgetLedgerRequest;

  try {
    const data = await api.getBudgetLedger(body);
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

[**BudgetLedgerDTO**](BudgetLedgerDTO.md)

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


## partialUpdateBudgetLedger

> BudgetLedgerDTO partialUpdateBudgetLedger(id, budgetLedgerDTO)



### Example

```ts
import {
  Configuration,
  BudgetLedgerResourceApi,
} from '';
import type { PartialUpdateBudgetLedgerRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new BudgetLedgerResourceApi();

  const body = {
    // number
    id: 789,
    // BudgetLedgerDTO
    budgetLedgerDTO: ...,
  } satisfies PartialUpdateBudgetLedgerRequest;

  try {
    const data = await api.partialUpdateBudgetLedger(body);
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
| **budgetLedgerDTO** | [BudgetLedgerDTO](BudgetLedgerDTO.md) |  | |

### Return type

[**BudgetLedgerDTO**](BudgetLedgerDTO.md)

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


## updateBudgetLedger

> BudgetLedgerDTO updateBudgetLedger(id, budgetLedgerDTO)



### Example

```ts
import {
  Configuration,
  BudgetLedgerResourceApi,
} from '';
import type { UpdateBudgetLedgerRequest } from '';

async function example() {
  console.log("🚀 Testing  SDK...");
  const api = new BudgetLedgerResourceApi();

  const body = {
    // number
    id: 789,
    // BudgetLedgerDTO
    budgetLedgerDTO: ...,
  } satisfies UpdateBudgetLedgerRequest;

  try {
    const data = await api.updateBudgetLedger(body);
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
| **budgetLedgerDTO** | [BudgetLedgerDTO](BudgetLedgerDTO.md) |  | |

### Return type

[**BudgetLedgerDTO**](BudgetLedgerDTO.md)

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

