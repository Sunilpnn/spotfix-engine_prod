//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:spotfix_api/src/model/work_plan_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'work_assignment_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WorkAssignmentDTO {
  /// Returns a new [WorkAssignmentDTO] instance.
  WorkAssignmentDTO({

     this.id,

    required  this.assignedDate,

     this.roleDescription,

    required  this.workPlan,

    required  this.member,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'assignedDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime assignedDate;



  @JsonKey(
    
    name: r'roleDescription',
    required: false,
    includeIfNull: false,
  )


  final String? roleDescription;



  @JsonKey(
    
    name: r'workPlan',
    required: true,
    includeIfNull: false,
  )


  final WorkPlanDTO workPlan;



  @JsonKey(
    
    name: r'member',
    required: true,
    includeIfNull: false,
  )


  final UserDTO member;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WorkAssignmentDTO &&
      other.id == id &&
      other.assignedDate == assignedDate &&
      other.roleDescription == roleDescription &&
      other.workPlan == workPlan &&
      other.member == member;

    @override
    int get hashCode =>
        id.hashCode +
        assignedDate.hashCode +
        roleDescription.hashCode +
        workPlan.hashCode +
        member.hashCode;

  factory WorkAssignmentDTO.fromJson(Map<String, dynamic> json) => _$WorkAssignmentDTOFromJson(json);

  Map<String, dynamic> toJson() => _$WorkAssignmentDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

