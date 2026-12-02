//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:spotfix_api/src/model/ward_tenure_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ward_member_rating_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WardMemberRatingDTO {
  /// Returns a new [WardMemberRatingDTO] instance.
  WardMemberRatingDTO({

     this.id,

    required  this.ratingScore,

     this.responsivenessScore,

     this.executionScore,

     this.feedback,

    required  this.createdDate,

    required  this.wardTenure,

    required  this.citizen,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



          // minimum: 1
          // maximum: 5
  @JsonKey(
    
    name: r'ratingScore',
    required: true,
    includeIfNull: false,
  )


  final int ratingScore;



          // minimum: 1
          // maximum: 5
  @JsonKey(
    
    name: r'responsivenessScore',
    required: false,
    includeIfNull: false,
  )


  final int? responsivenessScore;



          // minimum: 1
          // maximum: 5
  @JsonKey(
    
    name: r'executionScore',
    required: false,
    includeIfNull: false,
  )


  final int? executionScore;



  @JsonKey(
    
    name: r'feedback',
    required: false,
    includeIfNull: false,
  )


  final String? feedback;



  @JsonKey(
    
    name: r'createdDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdDate;



  @JsonKey(
    
    name: r'wardTenure',
    required: true,
    includeIfNull: false,
  )


  final WardTenureDTO wardTenure;



  @JsonKey(
    
    name: r'citizen',
    required: true,
    includeIfNull: false,
  )


  final UserDTO citizen;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WardMemberRatingDTO &&
      other.id == id &&
      other.ratingScore == ratingScore &&
      other.responsivenessScore == responsivenessScore &&
      other.executionScore == executionScore &&
      other.feedback == feedback &&
      other.createdDate == createdDate &&
      other.wardTenure == wardTenure &&
      other.citizen == citizen;

    @override
    int get hashCode =>
        id.hashCode +
        ratingScore.hashCode +
        responsivenessScore.hashCode +
        executionScore.hashCode +
        feedback.hashCode +
        createdDate.hashCode +
        wardTenure.hashCode +
        citizen.hashCode;

  factory WardMemberRatingDTO.fromJson(Map<String, dynamic> json) => _$WardMemberRatingDTOFromJson(json);

  Map<String, dynamic> toJson() => _$WardMemberRatingDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

