//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/ticket_dto.dart';
import 'package:spotfix_api/src/model/ward_proposal_dto.dart';
import 'package:spotfix_api/src/model/ward_budget_allocation_dto.dart';
import 'package:spotfix_api/src/model/department_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'work_plan_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WorkPlanDTO {
  /// Returns a new [WorkPlanDTO] instance.
  WorkPlanDTO({

     this.id,

    required  this.title,

     this.estimatedCost,

     this.startedDate,

     this.expectedCompletionDate,

     this.actualCompletionDate,

     this.completionPercentage,

    required  this.status,

     this.remarks,

    required  this.deleted,

     this.deletedDate,

     this.ticket,

     this.wardProposal,

    required  this.department,

     this.wardBudgetAllocation,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'title',
    required: true,
    includeIfNull: false,
  )


  final String title;



          // minimum: 0
  @JsonKey(
    
    name: r'estimatedCost',
    required: false,
    includeIfNull: false,
  )


  final num? estimatedCost;



  @JsonKey(
    
    name: r'startedDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? startedDate;



  @JsonKey(
    
    name: r'expectedCompletionDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? expectedCompletionDate;



  @JsonKey(
    
    name: r'actualCompletionDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? actualCompletionDate;



          // minimum: 0
          // maximum: 100
  @JsonKey(
    
    name: r'completionPercentage',
    required: false,
    includeIfNull: false,
  )


  final int? completionPercentage;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final WorkPlanDTOStatusEnum status;



  @JsonKey(
    
    name: r'remarks',
    required: false,
    includeIfNull: false,
  )


  final String? remarks;



  @JsonKey(
    
    name: r'deleted',
    required: true,
    includeIfNull: false,
  )


  final bool deleted;



  @JsonKey(
    
    name: r'deletedDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? deletedDate;



  @JsonKey(
    
    name: r'ticket',
    required: false,
    includeIfNull: false,
  )


  final TicketDTO? ticket;



  @JsonKey(
    
    name: r'wardProposal',
    required: false,
    includeIfNull: false,
  )


  final WardProposalDTO? wardProposal;



  @JsonKey(
    
    name: r'department',
    required: true,
    includeIfNull: false,
  )


  final DepartmentDTO department;



  @JsonKey(
    
    name: r'wardBudgetAllocation',
    required: false,
    includeIfNull: false,
  )


  final WardBudgetAllocationDTO? wardBudgetAllocation;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WorkPlanDTO &&
      other.id == id &&
      other.title == title &&
      other.estimatedCost == estimatedCost &&
      other.startedDate == startedDate &&
      other.expectedCompletionDate == expectedCompletionDate &&
      other.actualCompletionDate == actualCompletionDate &&
      other.completionPercentage == completionPercentage &&
      other.status == status &&
      other.remarks == remarks &&
      other.deleted == deleted &&
      other.deletedDate == deletedDate &&
      other.ticket == ticket &&
      other.wardProposal == wardProposal &&
      other.department == department &&
      other.wardBudgetAllocation == wardBudgetAllocation;

    @override
    int get hashCode =>
        id.hashCode +
        title.hashCode +
        estimatedCost.hashCode +
        startedDate.hashCode +
        expectedCompletionDate.hashCode +
        actualCompletionDate.hashCode +
        completionPercentage.hashCode +
        status.hashCode +
        remarks.hashCode +
        deleted.hashCode +
        deletedDate.hashCode +
        ticket.hashCode +
        wardProposal.hashCode +
        department.hashCode +
        wardBudgetAllocation.hashCode;

  factory WorkPlanDTO.fromJson(Map<String, dynamic> json) => _$WorkPlanDTOFromJson(json);

  Map<String, dynamic> toJson() => _$WorkPlanDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum WorkPlanDTOStatusEnum {
@JsonValue(r'PLANNED')
PLANNED(r'PLANNED'),
@JsonValue(r'ASSIGNED')
ASSIGNED(r'ASSIGNED'),
@JsonValue(r'ACTIVE')
ACTIVE(r'ACTIVE'),
@JsonValue(r'ON_HOLD')
ON_HOLD(r'ON_HOLD'),
@JsonValue(r'DELAYED')
DELAYED(r'DELAYED'),
@JsonValue(r'COMPLETED')
COMPLETED(r'COMPLETED'),
@JsonValue(r'CANCELLED')
CANCELLED(r'CANCELLED');

const WorkPlanDTOStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


