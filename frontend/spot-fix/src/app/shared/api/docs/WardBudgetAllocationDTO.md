
# WardBudgetAllocationDTO


## Properties

Name | Type
------------ | -------------
`id` | number
`financialYear` | string
`schemeName` | string
`allocatedAmount` | number
`expendedAmount` | number
`fundSource` | string
`ward` | [WardDTO](WardDTO.md)

## Example

```typescript
import type { WardBudgetAllocationDTO } from ''

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "financialYear": null,
  "schemeName": null,
  "allocatedAmount": null,
  "expendedAmount": null,
  "fundSource": null,
  "ward": null,
} satisfies WardBudgetAllocationDTO

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WardBudgetAllocationDTO
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


