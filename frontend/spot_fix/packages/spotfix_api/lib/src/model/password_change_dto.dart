//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'password_change_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PasswordChangeDTO {
  /// Returns a new [PasswordChangeDTO] instance.
  PasswordChangeDTO({

     this.currentPassword,

     this.newPassword,
  });

  @JsonKey(
    
    name: r'currentPassword',
    required: false,
    includeIfNull: false,
  )


  final String? currentPassword;



  @JsonKey(
    
    name: r'newPassword',
    required: false,
    includeIfNull: false,
  )


  final String? newPassword;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PasswordChangeDTO &&
      other.currentPassword == currentPassword &&
      other.newPassword == newPassword;

    @override
    int get hashCode =>
        currentPassword.hashCode +
        newPassword.hashCode;

  factory PasswordChangeDTO.fromJson(Map<String, dynamic> json) => _$PasswordChangeDTOFromJson(json);

  Map<String, dynamic> toJson() => _$PasswordChangeDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

