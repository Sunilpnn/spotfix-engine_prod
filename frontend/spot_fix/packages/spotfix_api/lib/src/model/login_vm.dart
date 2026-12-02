//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'login_vm.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LoginVM {
  /// Returns a new [LoginVM] instance.
  LoginVM({

    required  this.username,

    required  this.password,

     this.rememberMe,
  });

  @JsonKey(
    
    name: r'username',
    required: true,
    includeIfNull: false,
  )


  final String username;



  @JsonKey(
    
    name: r'password',
    required: true,
    includeIfNull: false,
  )


  final String password;



  @JsonKey(
    
    name: r'rememberMe',
    required: false,
    includeIfNull: false,
  )


  final bool? rememberMe;





    @override
    bool operator ==(Object other) => identical(this, other) || other is LoginVM &&
      other.username == username &&
      other.password == password &&
      other.rememberMe == rememberMe;

    @override
    int get hashCode =>
        username.hashCode +
        password.hashCode +
        rememberMe.hashCode;

  factory LoginVM.fromJson(Map<String, dynamic> json) => _$LoginVMFromJson(json);

  Map<String, dynamic> toJson() => _$LoginVMToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

