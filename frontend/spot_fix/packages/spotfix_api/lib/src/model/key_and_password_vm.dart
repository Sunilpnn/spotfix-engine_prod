//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'key_and_password_vm.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class KeyAndPasswordVM {
  /// Returns a new [KeyAndPasswordVM] instance.
  KeyAndPasswordVM({

     this.key,

     this.newPassword,
  });

  @JsonKey(
    
    name: r'key',
    required: false,
    includeIfNull: false,
  )


  final String? key;



  @JsonKey(
    
    name: r'newPassword',
    required: false,
    includeIfNull: false,
  )


  final String? newPassword;





    @override
    bool operator ==(Object other) => identical(this, other) || other is KeyAndPasswordVM &&
      other.key == key &&
      other.newPassword == newPassword;

    @override
    int get hashCode =>
        key.hashCode +
        newPassword.hashCode;

  factory KeyAndPasswordVM.fromJson(Map<String, dynamic> json) => _$KeyAndPasswordVMFromJson(json);

  Map<String, dynamic> toJson() => _$KeyAndPasswordVMToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

