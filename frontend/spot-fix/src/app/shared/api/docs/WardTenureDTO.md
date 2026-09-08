
# WardTenureDTO


## Properties

Name | Type
------------ | -------------
`id` | number
`startDate` | Date
`endDate` | Date
`electionYear` | number
`active` | boolean
`ward` | [WardDTO](WardDTO.md)
`member` | [UserDTO](UserDTO.md)

## Example

```typescript
import type { WardTenureDTO } from ''

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "startDate": null,
  "endDate": null,
  "electionYear": null,
  "active": null,
  "ward": null,
  "member": null,
} satisfies WardTenureDTO

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WardTenureDTO
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


