
# WorkAssignmentDTO


## Properties

Name | Type
------------ | -------------
`id` | number
`assignedDate` | Date
`roleDescription` | string
`workPlan` | [WorkPlanDTO](WorkPlanDTO.md)
`member` | [UserDTO](UserDTO.md)

## Example

```typescript
import type { WorkAssignmentDTO } from ''

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "assignedDate": null,
  "roleDescription": null,
  "workPlan": null,
  "member": null,
} satisfies WorkAssignmentDTO

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WorkAssignmentDTO
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


