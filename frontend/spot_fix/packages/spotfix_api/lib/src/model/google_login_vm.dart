//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'google_login_vm.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GoogleLoginVM {
  /// Returns a new [GoogleLoginVM] instance.
  GoogleLoginVM({

    required  this.idToken,
  });

      /// Google ID token (JWT) obtained from Google Sign-In on the device
  @JsonKey(
    
    name: r'idToken',
    required: true,
    includeIfNull: false,
  )


  final String idToken;





    @override
    bool operator ==(Object other) => identical(this, other) || other is GoogleLoginVM &&
      other.idToken == idToken;

    @override
    int get hashCode =>
        idToken.hashCode;

  factory GoogleLoginVM.fromJson(Map<String, dynamic> json) => _$GoogleLoginVMFromJson(json);

  Map<String, dynamic> toJson() => _$GoogleLoginVMToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

