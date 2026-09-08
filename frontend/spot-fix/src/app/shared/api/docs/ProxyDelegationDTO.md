
# ProxyDelegationDTO


## Properties

Name | Type
------------ | -------------
`id` | number
`scope` | string
`category` | string
`delegatedDate` | Date
`expiryDate` | Date
`active` | boolean
`ward` | [WardDTO](WardDTO.md)
`delegator` | [UserDTO](UserDTO.md)
`delegatee` | [UserDTO](UserDTO.md)

## Example

```typescript
import type { ProxyDelegationDTO } from ''

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "scope": null,
  "category": null,
  "delegatedDate": null,
  "expiryDate": null,
  "active": null,
  "ward": null,
  "delegator": null,
  "delegatee": null,
} satisfies ProxyDelegationDTO

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ProxyDelegationDTO
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


