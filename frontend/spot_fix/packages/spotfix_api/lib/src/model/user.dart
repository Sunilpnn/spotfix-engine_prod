//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class User {
  /// Returns a new [User] instance.
  User({

     this.createdBy,

     this.createdDate,

     this.lastModifiedBy,

     this.lastModifiedDate,

     this.id,

    required  this.login,

     this.firstName,

     this.lastName,

     this.email,

    required  this.activated,

     this.langKey,

     this.imageUrl,

     this.resetDate,
  });

  @JsonKey(
    
    name: r'createdBy',
    required: false,
    includeIfNull: false,
  )


  final String? createdBy;



  @JsonKey(
    
    name: r'createdDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdDate;



  @JsonKey(
    
    name: r'lastModifiedBy',
    required: false,
    includeIfNull: false,
  )


  final String? lastModifiedBy;



  @JsonKey(
    
    name: r'lastModifiedDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastModifiedDate;



  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'login',
    required: true,
    includeIfNull: false,
  )


  final String login;



  @JsonKey(
    
    name: r'firstName',
    required: false,
    includeIfNull: false,
  )


  final String? firstName;



  @JsonKey(
    
    name: r'lastName',
    required: false,
    includeIfNull: false,
  )


  final String? lastName;



  @JsonKey(
    
    name: r'email',
    required: false,
    includeIfNull: false,
  )


  final String? email;



  @JsonKey(
    
    name: r'activated',
    required: true,
    includeIfNull: false,
  )


  final bool activated;



  @JsonKey(
    
    name: r'langKey',
    required: false,
    includeIfNull: false,
  )


  final String? langKey;



  @JsonKey(
    
    name: r'imageUrl',
    required: false,
    includeIfNull: false,
  )


  final String? imageUrl;



  @JsonKey(
    
    name: r'resetDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? resetDate;





    @override
    bool operator ==(Object other) => identical(this, other) || other is User &&
      other.createdBy == createdBy &&
      other.createdDate == createdDate &&
      other.lastModifiedBy == lastModifiedBy &&
      other.lastModifiedDate == lastModifiedDate &&
      other.id == id &&
      other.login == login &&
      other.firstName == firstName &&
      other.lastName == lastName &&
      other.email == email &&
      other.activated == activated &&
      other.langKey == langKey &&
      other.imageUrl == imageUrl &&
      other.resetDate == resetDate;

    @override
    int get hashCode =>
        createdBy.hashCode +
        createdDate.hashCode +
        lastModifiedBy.hashCode +
        lastModifiedDate.hashCode +
        id.hashCode +
        login.hashCode +
        firstName.hashCode +
        lastName.hashCode +
        email.hashCode +
        activated.hashCode +
        langKey.hashCode +
        imageUrl.hashCode +
        resetDate.hashCode;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

