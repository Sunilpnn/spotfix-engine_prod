//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:spotfix_api/src/model/ward_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ward_proposal_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WardProposalDTO {
  /// Returns a new [WardProposalDTO] instance.
  WardProposalDTO({

     this.id,

    required  this.title,

     this.description,

    required  this.category,

     this.estimatedCost,

    required  this.status,

    required  this.wardSabhaEligible,

    required  this.supportCount,

    required  this.createdDate,

     this.deadline,

    required  this.ward,

    required  this.proposer,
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
    
    name: r'category',
    required: true,
    includeIfNull: false,
  )


  final WardProposalDTOCategoryEnum category;



          // minimum: 0
  @JsonKey(
    
    name: r'estimatedCost',
    required: false,
    includeIfNull: false,
  )


  final num? estimatedCost;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final WardProposalDTOStatusEnum status;



  @JsonKey(
    
    name: r'wardSabhaEligible',
    required: true,
    includeIfNull: false,
  )


  final bool wardSabhaEligible;



          // minimum: 0
  @JsonKey(
    
    name: r'supportCount',
    required: true,
    includeIfNull: false,
  )


  final int supportCount;



  @JsonKey(
    
    name: r'createdDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdDate;



  @JsonKey(
    
    name: r'deadline',
    required: false,
    includeIfNull: false,
  )


  final DateTime? deadline;



  @JsonKey(
    
    name: r'ward',
    required: true,
    includeIfNull: false,
  )


  final WardDTO ward;



  @JsonKey(
    
    name: r'proposer',
    required: true,
    includeIfNull: false,
  )


  final UserDTO proposer;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WardProposalDTO &&
      other.id == id &&
      other.title == title &&
      other.description == description &&
      other.category == category &&
      other.estimatedCost == estimatedCost &&
      other.status == status &&
      other.wardSabhaEligible == wardSabhaEligible &&
      other.supportCount == supportCount &&
      other.createdDate == createdDate &&
      other.deadline == deadline &&
      other.ward == ward &&
      other.proposer == proposer;

    @override
    int get hashCode =>
        id.hashCode +
        title.hashCode +
        description.hashCode +
        category.hashCode +
        estimatedCost.hashCode +
        status.hashCode +
        wardSabhaEligible.hashCode +
        supportCount.hashCode +
        createdDate.hashCode +
        deadline.hashCode +
        ward.hashCode +
        proposer.hashCode;

  factory WardProposalDTO.fromJson(Map<String, dynamic> json) => _$WardProposalDTOFromJson(json);

  Map<String, dynamic> toJson() => _$WardProposalDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum WardProposalDTOCategoryEnum {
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

const WardProposalDTOCategoryEnum(this.value);

final String value;

@override
String toString() => value;
}



enum WardProposalDTOStatusEnum {
@JsonValue(r'DRAFT')
DRAFT(r'DRAFT'),
@JsonValue(r'GATHERING_SUPPORT')
GATHERING_SUPPORT(r'GATHERING_SUPPORT'),
@JsonValue(r'SUBMITTED_TO_WARD_SABHA')
SUBMITTED_TO_WARD_SABHA(r'SUBMITTED_TO_WARD_SABHA'),
@JsonValue(r'AGENDA_APPROVED')
AGENDA_APPROVED(r'AGENDA_APPROVED'),
@JsonValue(r'SANCTIONED')
SANCTIONED(r'SANCTIONED'),
@JsonValue(r'REJECTED')
REJECTED(r'REJECTED'),
@JsonValue(r'COMPLETED')
COMPLETED(r'COMPLETED');

const WardProposalDTOStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


