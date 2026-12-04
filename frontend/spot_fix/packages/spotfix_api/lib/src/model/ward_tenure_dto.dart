//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:spotfix_api/src/model/ward_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ward_tenure_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WardTenureDTO {
  /// Returns a new [WardTenureDTO] instance.
  WardTenureDTO({

     this.id,

    required  this.startDate,

     this.endDate,

    required  this.electionYear,

    required  this.active,

    required  this.ward,

    required  this.member,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'startDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime startDate;



  @JsonKey(
    
    name: r'endDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? endDate;



  @JsonKey(
    
    name: r'electionYear',
    required: true,
    includeIfNull: false,
  )


  final int electionYear;



  @JsonKey(
    
    name: r'active',
    required: true,
    includeIfNull: false,
  )


  final bool active;



  @JsonKey(
    
    name: r'ward',
    required: true,
    includeIfNull: false,
  )


  final WardDTO ward;



  @JsonKey(
    
    name: r'member',
    required: true,
    includeIfNull: false,
  )


  final UserDTO member;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WardTenureDTO &&
      other.id == id &&
      other.startDate == startDate &&
      other.endDate == endDate &&
      other.electionYear == electionYear &&
      other.active == active &&
      other.ward == ward &&
      other.member == member;

    @override
    int get hashCode =>
        id.hashCode +
        startDate.hashCode +
        endDate.hashCode +
        electionYear.hashCode +
        active.hashCode +
        ward.hashCode +
        member.hashCode;

  factory WardTenureDTO.fromJson(Map<String, dynamic> json) => _$WardTenureDTOFromJson(json);

  Map<String, dynamic> toJson() => _$WardTenureDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

