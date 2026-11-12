
# WardDashboardDTO


## Properties

Name | Type
------------ | -------------
`wardId` | number
`wardNumber` | number
`wardName` | string
`totalTickets` | number
`openTickets` | number
`underReviewTickets` | number
`approvedTickets` | number
`assignedTickets` | number
`inProgressTickets` | number
`resolvedTickets` | number
`rejectedTickets` | number
`closedTickets` | number
`resolutionRate` | number

## Example

```typescript
import type { WardDashboardDTO } from ''

// TODO: Update the object below with actual values
const example = {
  "wardId": null,
  "wardNumber": null,
  "wardName": null,
  "totalTickets": null,
  "openTickets": null,
  "underReviewTickets": null,
  "approvedTickets": null,
  "assignedTickets": null,
  "inProgressTickets": null,
  "resolvedTickets": null,
  "rejectedTickets": null,
  "closedTickets": null,
  "resolutionRate": null,
} satisfies WardDashboardDTO

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as WardDashboardDTO
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


