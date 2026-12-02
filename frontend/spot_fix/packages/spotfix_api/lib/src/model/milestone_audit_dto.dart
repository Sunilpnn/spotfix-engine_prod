//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:spotfix_api/src/model/work_plan_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'milestone_audit_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MilestoneAuditDTO {
  /// Returns a new [MilestoneAuditDTO] instance.
  MilestoneAuditDTO({

     this.id,

    required  this.verifiedMilestone,

    required  this.isSatisfactory,

    required  this.auditDate,

     this.remarks,

     this.latitude,

     this.longitude,

    required  this.workPlan,

    required  this.auditor,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'verifiedMilestone',
    required: true,
    includeIfNull: false,
  )


  final String verifiedMilestone;



  @JsonKey(
    
    name: r'isSatisfactory',
    required: true,
    includeIfNull: false,
  )


  final bool isSatisfactory;



  @JsonKey(
    
    name: r'auditDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime auditDate;



  @JsonKey(
    
    name: r'remarks',
    required: false,
    includeIfNull: false,
  )


  final String? remarks;



          // minimum: -90
          // maximum: 90
  @JsonKey(
    
    name: r'latitude',
    required: false,
    includeIfNull: false,
  )


  final double? latitude;



          // minimum: -180
          // maximum: 180
  @JsonKey(
    
    name: r'longitude',
    required: false,
    includeIfNull: false,
  )


  final double? longitude;



  @JsonKey(
    
    name: r'workPlan',
    required: true,
    includeIfNull: false,
  )


  final WorkPlanDTO workPlan;



  @JsonKey(
    
    name: r'auditor',
    required: true,
    includeIfNull: false,
  )


  final UserDTO auditor;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MilestoneAuditDTO &&
      other.id == id &&
      other.verifiedMilestone == verifiedMilestone &&
      other.isSatisfactory == isSatisfactory &&
      other.auditDate == auditDate &&
      other.remarks == remarks &&
      other.latitude == latitude &&
      other.longitude == longitude &&
      other.workPlan == workPlan &&
      other.auditor == auditor;

    @override
    int get hashCode =>
        id.hashCode +
        verifiedMilestone.hashCode +
        isSatisfactory.hashCode +
        auditDate.hashCode +
        remarks.hashCode +
        latitude.hashCode +
        longitude.hashCode +
        workPlan.hashCode +
        auditor.hashCode;

  factory MilestoneAuditDTO.fromJson(Map<String, dynamic> json) => _$MilestoneAuditDTOFromJson(json);

  Map<String, dynamic> toJson() => _$MilestoneAuditDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

