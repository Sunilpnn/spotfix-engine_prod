
# WardProposalDTO


## Properties

Name | Type
------------ | -------------
`id` | number
`title` | string
`description` | string
`category` | string
`estimatedCost` | number
`status` | string
`wardSabhaEligible` | boolean
`supportCount` | number
`createdDate` | Date
`deadline` | Date
`ward` | [WardDTO](WardDTO.md)
`proposer` | [UserDTO](UserDTO.md)

## Example

```typescript
import type { WardProposalDTO } from ''

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "title": null,
  "description": null,
  "category": null,
  "estimatedCost": null,
  "status": null,
  "wardSabhaEligible": null,
  "supportCount": null,
  "createdDate": null,
  "deadline": null,
  "ward": null,
  "proposer": null,
} satisfies WardProposalDTO

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WardProposalDTO
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


