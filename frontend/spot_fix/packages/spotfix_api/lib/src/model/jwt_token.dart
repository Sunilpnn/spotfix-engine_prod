//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'jwt_token.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class JWTToken {
  /// Returns a new [JWTToken] instance.
  JWTToken({

     this.idToken,
  });

  @JsonKey(
    
    name: r'id_token',
    required: false,
    includeIfNull: false,
  )


  final String? idToken;





    @override
    bool operator ==(Object other) => identical(this, other) || other is JWTToken &&
      other.idToken == idToken;

    @override
    int get hashCode =>
        idToken.hashCode;

  factory JWTToken.fromJson(Map<String, dynamic> json) => _$JWTTokenFromJson(json);

  Map<String, dynamic> toJson() => _$JWTTokenToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

