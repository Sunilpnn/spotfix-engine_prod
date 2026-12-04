// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UserDTOCWProxy {
  UserDTO id(int? id);

  UserDTO login(String? login);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UserDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UserDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  UserDTO call({int? id, String? login});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfUserDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfUserDTO.copyWith.fieldName(...)`
class _$UserDTOCWProxyImpl implements _$UserDTOCWProxy {
  const _$UserDTOCWProxyImpl(this._value);

  final UserDTO _value;

  @override
  UserDTO id(int? id) => this(id: id);

  @override
  UserDTO login(String? login) => this(login: login);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UserDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UserDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  UserDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? login = const $CopyWithPlaceholder(),
  }) {
    return UserDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      login: login == const $CopyWithPlaceholder()
          ? _value.login
          // ignore: cast_nullable_to_non_nullable
          : login as String?,
    );
  }
}

extension $UserDTOCopyWith on UserDTO {
  /// Returns a callable class that can be used as follows: `instanceOfUserDTO.copyWith(...)` or like so:`instanceOfUserDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UserDTOCWProxy get copyWith => _$UserDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserDTO _$UserDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UserDTO', json, ($checkedConvert) {
      final val = UserDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        login: $checkedConvert('login', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$UserDTOToJson(UserDTO instance) => <String, dynamic>{
  'id': ?instance.id,
  'login': ?instance.login,
};
