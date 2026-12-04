// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jwt_token.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$JWTTokenCWProxy {
  JWTToken idToken(String? idToken);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `JWTToken(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// JWTToken(...).copyWith(id: 12, name: "My name")
  /// ````
  JWTToken call({String? idToken});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfJWTToken.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfJWTToken.copyWith.fieldName(...)`
class _$JWTTokenCWProxyImpl implements _$JWTTokenCWProxy {
  const _$JWTTokenCWProxyImpl(this._value);

  final JWTToken _value;

  @override
  JWTToken idToken(String? idToken) => this(idToken: idToken);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `JWTToken(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// JWTToken(...).copyWith(id: 12, name: "My name")
  /// ````
  JWTToken call({Object? idToken = const $CopyWithPlaceholder()}) {
    return JWTToken(
      idToken: idToken == const $CopyWithPlaceholder()
          ? _value.idToken
          // ignore: cast_nullable_to_non_nullable
          : idToken as String?,
    );
  }
}

extension $JWTTokenCopyWith on JWTToken {
  /// Returns a callable class that can be used as follows: `instanceOfJWTToken.copyWith(...)` or like so:`instanceOfJWTToken.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$JWTTokenCWProxy get copyWith => _$JWTTokenCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JWTToken _$JWTTokenFromJson(Map<String, dynamic> json) =>
    $checkedCreate('JWTToken', json, ($checkedConvert) {
      final val = JWTToken(
        idToken: $checkedConvert('id_token', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'idToken': 'id_token'});

Map<String, dynamic> _$JWTTokenToJson(JWTToken instance) => <String, dynamic>{
  'id_token': ?instance.idToken,
};
