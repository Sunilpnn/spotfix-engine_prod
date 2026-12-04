//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:spotfix_api/src/model/ward_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_profile_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UserProfileDTO {
  /// Returns a new [UserProfileDTO] instance.
  UserProfileDTO({

     this.id,

     this.phone,

     this.address,

     this.avatarUrl,

     this.bio,

    required  this.userRole,

    required  this.totalPoints,

     this.voterIdNumber,

    required  this.isVerifiedResident,

    required  this.user,

    required  this.ward,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'phone',
    required: false,
    includeIfNull: false,
  )


  final String? phone;



  @JsonKey(
    
    name: r'address',
    required: false,
    includeIfNull: false,
  )


  final String? address;



  @JsonKey(
    
    name: r'avatarUrl',
    required: false,
    includeIfNull: false,
  )


  final String? avatarUrl;



  @JsonKey(
    
    name: r'bio',
    required: false,
    includeIfNull: false,
  )


  final String? bio;



  @JsonKey(
    
    name: r'userRole',
    required: true,
    includeIfNull: false,
  )


  final UserProfileDTOUserRoleEnum userRole;



          // minimum: 0
  @JsonKey(
    
    name: r'totalPoints',
    required: true,
    includeIfNull: false,
  )


  final int totalPoints;



  @JsonKey(
    
    name: r'voterIdNumber',
    required: false,
    includeIfNull: false,
  )


  final String? voterIdNumber;



  @JsonKey(
    
    name: r'isVerifiedResident',
    required: true,
    includeIfNull: false,
  )


  final bool isVerifiedResident;



  @JsonKey(
    
    name: r'user',
    required: true,
    includeIfNull: false,
  )


  final UserDTO user;



  @JsonKey(
    
    name: r'ward',
    required: true,
    includeIfNull: false,
  )


  final WardDTO ward;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UserProfileDTO &&
      other.id == id &&
      other.phone == phone &&
      other.address == address &&
      other.avatarUrl == avatarUrl &&
      other.bio == bio &&
      other.userRole == userRole &&
      other.totalPoints == totalPoints &&
      other.voterIdNumber == voterIdNumber &&
      other.isVerifiedResident == isVerifiedResident &&
      other.user == user &&
      other.ward == ward;

    @override
    int get hashCode =>
        id.hashCode +
        phone.hashCode +
        address.hashCode +
        avatarUrl.hashCode +
        bio.hashCode +
        userRole.hashCode +
        totalPoints.hashCode +
        voterIdNumber.hashCode +
        isVerifiedResident.hashCode +
        user.hashCode +
        ward.hashCode;

  factory UserProfileDTO.fromJson(Map<String, dynamic> json) => _$UserProfileDTOFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum UserProfileDTOUserRoleEnum {
@JsonValue(r'CITIZEN')
CITIZEN(r'CITIZEN'),
@JsonValue(r'WARD_MEMBER')
WARD_MEMBER(r'WARD_MEMBER'),
@JsonValue(r'PANCHAYAT_SECRETARY')
PANCHAYAT_SECRETARY(r'PANCHAYAT_SECRETARY'),
@JsonValue(r'ADMIN')
ADMIN(r'ADMIN');

const UserProfileDTOUserRoleEnum(this.value);

final String value;

@override
String toString() => value;
}


