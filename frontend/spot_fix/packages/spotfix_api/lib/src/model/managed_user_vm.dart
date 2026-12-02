//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'managed_user_vm.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ManagedUserVM {
  /// Returns a new [ManagedUserVM] instance.
  ManagedUserVM({

     this.id,

    required  this.login,

     this.firstName,

     this.lastName,

     this.email,

     this.imageUrl,

     this.activated,

     this.langKey,

     this.createdBy,

     this.createdDate,

     this.lastModifiedBy,

     this.lastModifiedDate,

     this.authorities,

     this.password,
  });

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
    
    name: r'imageUrl',
    required: false,
    includeIfNull: false,
  )


  final String? imageUrl;



  @JsonKey(
    
    name: r'activated',
    required: false,
    includeIfNull: false,
  )


  final bool? activated;



  @JsonKey(
    
    name: r'langKey',
    required: false,
    includeIfNull: false,
  )


  final String? langKey;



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
    
    name: r'authorities',
    required: false,
    includeIfNull: false,
  )


  final Set<String>? authorities;



  @JsonKey(
    
    name: r'password',
    required: false,
    includeIfNull: false,
  )


  final String? password;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ManagedUserVM &&
      other.id == id &&
      other.login == login &&
      other.firstName == firstName &&
      other.lastName == lastName &&
      other.email == email &&
      other.imageUrl == imageUrl &&
      other.activated == activated &&
      other.langKey == langKey &&
      other.createdBy == createdBy &&
      other.createdDate == createdDate &&
      other.lastModifiedBy == lastModifiedBy &&
      other.lastModifiedDate == lastModifiedDate &&
      other.authorities == authorities &&
      other.password == password;

    @override
    int get hashCode =>
        id.hashCode +
        login.hashCode +
        firstName.hashCode +
        lastName.hashCode +
        email.hashCode +
        imageUrl.hashCode +
        activated.hashCode +
        langKey.hashCode +
        createdBy.hashCode +
        createdDate.hashCode +
        lastModifiedBy.hashCode +
        lastModifiedDate.hashCode +
        authorities.hashCode +
        password.hashCode;

  factory ManagedUserVM.fromJson(Map<String, dynamic> json) => _$ManagedUserVMFromJson(json);

  Map<String, dynamic> toJson() => _$ManagedUserVMToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

