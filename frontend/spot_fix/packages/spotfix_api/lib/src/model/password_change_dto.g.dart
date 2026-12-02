// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_change_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PasswordChangeDTOCWProxy {
  PasswordChangeDTO currentPassword(String? currentPassword);

  PasswordChangeDTO newPassword(String? newPassword);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `PasswordChangeDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// PasswordChangeDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  PasswordChangeDTO call({String? currentPassword, String? newPassword});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfPasswordChangeDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfPasswordChangeDTO.copyWith.fieldName(...)`
class _$PasswordChangeDTOCWProxyImpl implements _$PasswordChangeDTOCWProxy {
  const _$PasswordChangeDTOCWProxyImpl(this._value);

  final PasswordChangeDTO _value;

  @override
  PasswordChangeDTO currentPassword(String? currentPassword) =>
      this(currentPassword: currentPassword);

  @override
  PasswordChangeDTO newPassword(String? newPassword) =>
      this(newPassword: newPassword);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `PasswordChangeDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// PasswordChangeDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  PasswordChangeDTO call({
    Object? currentPassword = const $CopyWithPlaceholder(),
    Object? newPassword = const $CopyWithPlaceholder(),
  }) {
    return PasswordChangeDTO(
      currentPassword: currentPassword == const $CopyWithPlaceholder()
          ? _value.currentPassword
          // ignore: cast_nullable_to_non_nullable
          : currentPassword as String?,
      newPassword: newPassword == const $CopyWithPlaceholder()
          ? _value.newPassword
          // ignore: cast_nullable_to_non_nullable
          : newPassword as String?,
    );
  }
}

extension $PasswordChangeDTOCopyWith on PasswordChangeDTO {
  /// Returns a callable class that can be used as follows: `instanceOfPasswordChangeDTO.copyWith(...)` or like so:`instanceOfPasswordChangeDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PasswordChangeDTOCWProxy get copyWith =>
      _$PasswordChangeDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordChangeDTO _$PasswordChangeDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PasswordChangeDTO', json, ($checkedConvert) {
      final val = PasswordChangeDTO(
        currentPassword: $checkedConvert(
          'currentPassword',
          (v) => v as String?,
        ),
        newPassword: $checkedConvert('newPassword', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$PasswordChangeDTOToJson(PasswordChangeDTO instance) =>
    <String, dynamic>{
      'currentPassword': ?instance.currentPassword,
      'newPassword': ?instance.newPassword,
    };
