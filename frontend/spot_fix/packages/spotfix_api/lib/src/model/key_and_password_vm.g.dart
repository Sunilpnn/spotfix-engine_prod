// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'key_and_password_vm.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$KeyAndPasswordVMCWProxy {
  KeyAndPasswordVM key(String? key);

  KeyAndPasswordVM newPassword(String? newPassword);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `KeyAndPasswordVM(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// KeyAndPasswordVM(...).copyWith(id: 12, name: "My name")
  /// ````
  KeyAndPasswordVM call({String? key, String? newPassword});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfKeyAndPasswordVM.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfKeyAndPasswordVM.copyWith.fieldName(...)`
class _$KeyAndPasswordVMCWProxyImpl implements _$KeyAndPasswordVMCWProxy {
  const _$KeyAndPasswordVMCWProxyImpl(this._value);

  final KeyAndPasswordVM _value;

  @override
  KeyAndPasswordVM key(String? key) => this(key: key);

  @override
  KeyAndPasswordVM newPassword(String? newPassword) =>
      this(newPassword: newPassword);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `KeyAndPasswordVM(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// KeyAndPasswordVM(...).copyWith(id: 12, name: "My name")
  /// ````
  KeyAndPasswordVM call({
    Object? key = const $CopyWithPlaceholder(),
    Object? newPassword = const $CopyWithPlaceholder(),
  }) {
    return KeyAndPasswordVM(
      key: key == const $CopyWithPlaceholder()
          ? _value.key
          // ignore: cast_nullable_to_non_nullable
          : key as String?,
      newPassword: newPassword == const $CopyWithPlaceholder()
          ? _value.newPassword
          // ignore: cast_nullable_to_non_nullable
          : newPassword as String?,
    );
  }
}

extension $KeyAndPasswordVMCopyWith on KeyAndPasswordVM {
  /// Returns a callable class that can be used as follows: `instanceOfKeyAndPasswordVM.copyWith(...)` or like so:`instanceOfKeyAndPasswordVM.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$KeyAndPasswordVMCWProxy get copyWith => _$KeyAndPasswordVMCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KeyAndPasswordVM _$KeyAndPasswordVMFromJson(Map<String, dynamic> json) =>
    $checkedCreate('KeyAndPasswordVM', json, ($checkedConvert) {
      final val = KeyAndPasswordVM(
        key: $checkedConvert('key', (v) => v as String?),
        newPassword: $checkedConvert('newPassword', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$KeyAndPasswordVMToJson(KeyAndPasswordVM instance) =>
    <String, dynamic>{
      'key': ?instance.key,
      'newPassword': ?instance.newPassword,
    };
