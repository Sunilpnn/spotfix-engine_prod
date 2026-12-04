# spotfix_api.model.TicketDTO

## Load the model package
```dart
import 'package:spotfix_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | [optional] 
**title** | **String** |  | 
**description** | **String** |  | [optional] 
**status** | **String** |  | 
**priority** | **String** |  | 
**visibility** | **String** |  | 
**category** | **String** |  | 
**createdDate** | [**DateTime**](DateTime.md) |  | 
**updatedDate** | [**DateTime**](DateTime.md) |  | [optional] 
**expectedResolutionDate** | [**DateTime**](DateTime.md) |  | [optional] 
**resolvedDate** | [**DateTime**](DateTime.md) |  | [optional] 
**aiSummary** | **String** |  | [optional] 
**aiDuplicate** | **bool** |  | [optional] 
**duplicateScore** | **double** |  | [optional] 
**aiConfidence** | **double** |  | [optional] 
**deleted** | **bool** |  | 
**deletedDate** | [**DateTime**](DateTime.md) |  | [optional] 
**reportedBy** | [**UserDTO**](UserDTO.md) |  | 
**location** | [**LocationDTO**](LocationDTO.md) |  | 
**ward** | [**WardDTO**](WardDTO.md) |  | 
**assignedDepartment** | [**DepartmentDTO**](DepartmentDTO.md) |  | [optional] 
**duplicateTicket** | [**TicketDTO**](TicketDTO.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


