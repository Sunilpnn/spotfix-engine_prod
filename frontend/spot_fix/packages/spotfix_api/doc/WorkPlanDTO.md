# spotfix_api.model.WorkPlanDTO

## Load the model package
```dart
import 'package:spotfix_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | [optional] 
**title** | **String** |  | 
**estimatedCost** | **num** |  | [optional] 
**startedDate** | [**DateTime**](DateTime.md) |  | [optional] 
**expectedCompletionDate** | [**DateTime**](DateTime.md) |  | [optional] 
**actualCompletionDate** | [**DateTime**](DateTime.md) |  | [optional] 
**completionPercentage** | **int** |  | [optional] 
**status** | **String** |  | 
**remarks** | **String** |  | [optional] 
**deleted** | **bool** |  | 
**deletedDate** | [**DateTime**](DateTime.md) |  | [optional] 
**ticket** | [**TicketDTO**](TicketDTO.md) |  | [optional] 
**wardProposal** | [**WardProposalDTO**](WardProposalDTO.md) |  | [optional] 
**department** | [**DepartmentDTO**](DepartmentDTO.md) |  | 
**wardBudgetAllocation** | [**WardBudgetAllocationDTO**](WardBudgetAllocationDTO.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


