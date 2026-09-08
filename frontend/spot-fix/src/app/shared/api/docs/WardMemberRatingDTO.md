
# WardMemberRatingDTO


## Properties

Name | Type
------------ | -------------
`id` | number
`ratingScore` | number
`responsivenessScore` | number
`executionScore` | number
`feedback` | string
`createdDate` | Date
`wardTenure` | [WardTenureDTO](WardTenureDTO.md)
`citizen` | [UserDTO](UserDTO.md)

## Example

```typescript
import type { WardMemberRatingDTO } from ''

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "ratingScore": null,
  "responsivenessScore": null,
  "executionScore": null,
  "feedback": null,
  "createdDate": null,
  "wardTenure": null,
  "citizen": null,
} satisfies WardMemberRatingDTO

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WardMemberRatingDTO
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


