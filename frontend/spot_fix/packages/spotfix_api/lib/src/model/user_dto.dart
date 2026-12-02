//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UserDTO {
  /// Returns a new [UserDTO] instance.
  UserDTO({

     this.id,

     this.login,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'login',
    required: false,
    includeIfNull: false,
  )


  final String? login;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UserDTO &&
      other.id == id &&
      other.login == login;

    @override
    int get hashCode =>
        id.hashCode +
        login.hashCode;

  factory UserDTO.fromJson(Map<String, dynamic> json) => _$UserDTOFromJson(json);

  Map<String, dynamic> toJson() => _$UserDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

