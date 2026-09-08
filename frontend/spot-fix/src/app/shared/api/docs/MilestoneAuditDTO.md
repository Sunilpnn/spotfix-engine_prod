
# MilestoneAuditDTO


## Properties

Name | Type
------------ | -------------
`id` | number
`verifiedMilestone` | string
`isSatisfactory` | boolean
`auditDate` | Date
`remarks` | string
`latitude` | number
`longitude` | number
`workPlan` | [WorkPlanDTO](WorkPlanDTO.md)
`auditor` | [UserDTO](UserDTO.md)

## Example

```typescript
import type { MilestoneAuditDTO } from ''

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "verifiedMilestone": null,
  "isSatisfactory": null,
  "auditDate": null,
  "remarks": null,
  "latitude": null,
  "longitude": null,
  "workPlan": null,
  "auditor": null,
} satisfies MilestoneAuditDTO

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as MilestoneAuditDTO
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


