
# BudgetLedgerDTO


## Properties

Name | Type
------------ | -------------
`id` | number
`fundSource` | string
`sanctionOrderNumber` | string
`allocatedAmount` | number
`disbursedAmount` | number
`transactionDate` | Date
`contractorName` | string
`contractorPanOrGstin` | string
`invoiceUrl` | string
`workPlan` | [WorkPlanDTO](WorkPlanDTO.md)

## Example

```typescript
import type { BudgetLedgerDTO } from ''

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "fundSource": null,
  "sanctionOrderNumber": null,
  "allocatedAmount": null,
  "disbursedAmount": null,
  "transactionDate": null,
  "contractorName": null,
  "contractorPanOrGstin": null,
  "invoiceUrl": null,
  "workPlan": null,
} satisfies BudgetLedgerDTO

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as BudgetLedgerDTO
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


