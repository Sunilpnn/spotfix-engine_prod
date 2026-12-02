//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/location_dto.dart';
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:spotfix_api/src/model/department_dto.dart';
import 'package:spotfix_api/src/model/ward_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ticket_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TicketDTO {
  /// Returns a new [TicketDTO] instance.
  TicketDTO({

     this.id,

    required  this.title,

     this.description,

    required  this.status,

    required  this.priority,

    required  this.visibility,

    required  this.category,

    required  this.createdDate,

     this.updatedDate,

     this.expectedResolutionDate,

     this.resolvedDate,

     this.aiSummary,

     this.aiDuplicate,

     this.duplicateScore,

     this.aiConfidence,

    required  this.deleted,

     this.deletedDate,

    required  this.reportedBy,

    required  this.location,

    required  this.ward,

     this.assignedDepartment,

     this.duplicateTicket,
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



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final TicketDTOStatusEnum status;



  @JsonKey(
    
    name: r'priority',
    required: true,
    includeIfNull: false,
  )


  final TicketDTOPriorityEnum priority;



  @JsonKey(
    
    name: r'visibility',
    required: true,
    includeIfNull: false,
  )


  final TicketDTOVisibilityEnum visibility;



  @JsonKey(
    
    name: r'category',
    required: true,
    includeIfNull: false,
  )


  final TicketDTOCategoryEnum category;



  @JsonKey(
    
    name: r'createdDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdDate;



  @JsonKey(
    
    name: r'updatedDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? updatedDate;



  @JsonKey(
    
    name: r'expectedResolutionDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? expectedResolutionDate;



  @JsonKey(
    
    name: r'resolvedDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? resolvedDate;



  @JsonKey(
    
    name: r'aiSummary',
    required: false,
    includeIfNull: false,
  )


  final String? aiSummary;



  @JsonKey(
    
    name: r'aiDuplicate',
    required: false,
    includeIfNull: false,
  )


  final bool? aiDuplicate;



          // minimum: 0
          // maximum: 1
  @JsonKey(
    
    name: r'duplicateScore',
    required: false,
    includeIfNull: false,
  )


  final double? duplicateScore;



          // minimum: 0
          // maximum: 1
  @JsonKey(
    
    name: r'aiConfidence',
    required: false,
    includeIfNull: false,
  )


  final double? aiConfidence;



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
    
    name: r'reportedBy',
    required: true,
    includeIfNull: false,
  )


  final UserDTO reportedBy;



  @JsonKey(
    
    name: r'location',
    required: true,
    includeIfNull: false,
  )


  final LocationDTO location;



  @JsonKey(
    
    name: r'ward',
    required: true,
    includeIfNull: false,
  )


  final WardDTO ward;



  @JsonKey(
    
    name: r'assignedDepartment',
    required: false,
    includeIfNull: false,
  )


  final DepartmentDTO? assignedDepartment;



  @JsonKey(
    
    name: r'duplicateTicket',
    required: false,
    includeIfNull: false,
  )


  final TicketDTO? duplicateTicket;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TicketDTO &&
      other.id == id &&
      other.title == title &&
      other.description == description &&
      other.status == status &&
      other.priority == priority &&
      other.visibility == visibility &&
      other.category == category &&
      other.createdDate == createdDate &&
      other.updatedDate == updatedDate &&
      other.expectedResolutionDate == expectedResolutionDate &&
      other.resolvedDate == resolvedDate &&
      other.aiSummary == aiSummary &&
      other.aiDuplicate == aiDuplicate &&
      other.duplicateScore == duplicateScore &&
      other.aiConfidence == aiConfidence &&
      other.deleted == deleted &&
      other.deletedDate == deletedDate &&
      other.reportedBy == reportedBy &&
      other.location == location &&
      other.ward == ward &&
      other.assignedDepartment == assignedDepartment &&
      other.duplicateTicket == duplicateTicket;

    @override
    int get hashCode =>
        id.hashCode +
        title.hashCode +
        description.hashCode +
        status.hashCode +
        priority.hashCode +
        visibility.hashCode +
        category.hashCode +
        createdDate.hashCode +
        updatedDate.hashCode +
        expectedResolutionDate.hashCode +
        resolvedDate.hashCode +
        aiSummary.hashCode +
        aiDuplicate.hashCode +
        duplicateScore.hashCode +
        aiConfidence.hashCode +
        deleted.hashCode +
        deletedDate.hashCode +
        reportedBy.hashCode +
        location.hashCode +
        ward.hashCode +
        assignedDepartment.hashCode +
        duplicateTicket.hashCode;

  factory TicketDTO.fromJson(Map<String, dynamic> json) => _$TicketDTOFromJson(json);

  Map<String, dynamic> toJson() => _$TicketDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum TicketDTOStatusEnum {
@JsonValue(r'OPEN')
OPEN(r'OPEN'),
@JsonValue(r'UNDER_REVIEW')
UNDER_REVIEW(r'UNDER_REVIEW'),
@JsonValue(r'APPROVED')
APPROVED(r'APPROVED'),
@JsonValue(r'ASSIGNED')
ASSIGNED(r'ASSIGNED'),
@JsonValue(r'IN_PROGRESS')
IN_PROGRESS(r'IN_PROGRESS'),
@JsonValue(r'RESOLVED')
RESOLVED(r'RESOLVED'),
@JsonValue(r'REJECTED')
REJECTED(r'REJECTED'),
@JsonValue(r'CLOSED')
CLOSED(r'CLOSED');

const TicketDTOStatusEnum(this.value);

final String value;

@override
String toString() => value;
}



enum TicketDTOPriorityEnum {
@JsonValue(r'LOW')
LOW(r'LOW'),
@JsonValue(r'MEDIUM')
MEDIUM(r'MEDIUM'),
@JsonValue(r'HIGH')
HIGH(r'HIGH'),
@JsonValue(r'URGENT')
URGENT(r'URGENT');

const TicketDTOPriorityEnum(this.value);

final String value;

@override
String toString() => value;
}



enum TicketDTOVisibilityEnum {
@JsonValue(r'PUBLIC')
PUBLIC(r'PUBLIC'),
@JsonValue(r'PRIVATE')
PRIVATE(r'PRIVATE');

const TicketDTOVisibilityEnum(this.value);

final String value;

@override
String toString() => value;
}



enum TicketDTOCategoryEnum {
@JsonValue(r'ROAD_DAMAGE')
ROAD_DAMAGE(r'ROAD_DAMAGE'),
@JsonValue(r'WATER_SUPPLY')
WATER_SUPPLY(r'WATER_SUPPLY'),
@JsonValue(r'STREET_LIGHT')
STREET_LIGHT(r'STREET_LIGHT'),
@JsonValue(r'DRAINAGE')
DRAINAGE(r'DRAINAGE'),
@JsonValue(r'GARBAGE')
GARBAGE(r'GARBAGE'),
@JsonValue(r'ELECTRICITY')
ELECTRICITY(r'ELECTRICITY'),
@JsonValue(r'TREE')
TREE(r'TREE'),
@JsonValue(r'HEALTH_AND_SANITATION')
HEALTH_AND_SANITATION(r'HEALTH_AND_SANITATION'),
@JsonValue(r'PUBLIC_INFRASTRUCTURE')
PUBLIC_INFRASTRUCTURE(r'PUBLIC_INFRASTRUCTURE'),
@JsonValue(r'OTHER')
OTHER(r'OTHER');

const TicketDTOCategoryEnum(this.value);

final String value;

@override
String toString() => value;
}


