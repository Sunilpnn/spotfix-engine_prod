// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_vm.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$LoginVMCWProxy {
  LoginVM username(String username);

  LoginVM password(String password);

  LoginVM rememberMe(bool? rememberMe);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `LoginVM(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// LoginVM(...).copyWith(id: 12, name: "My name")
  /// ````
  LoginVM call({String username, String password, bool? rememberMe});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfLoginVM.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfLoginVM.copyWith.fieldName(...)`
class _$LoginVMCWProxyImpl implements _$LoginVMCWProxy {
  const _$LoginVMCWProxyImpl(this._value);

  final LoginVM _value;

  @override
  LoginVM username(String username) => this(username: username);

  @override
  LoginVM password(String password) => this(password: password);

  @override
  LoginVM rememberMe(bool? rememberMe) => this(rememberMe: rememberMe);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `LoginVM(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// LoginVM(...).copyWith(id: 12, name: "My name")
  /// ````
  LoginVM call({
    Object? username = const $CopyWithPlaceholder(),
    Object? password = const $CopyWithPlaceholder(),
    Object? rememberMe = const $CopyWithPlaceholder(),
  }) {
    return LoginVM(
      username: username == const $CopyWithPlaceholder()
          ? _value.username
          // ignore: cast_nullable_to_non_nullable
          : username as String,
      password: password == const $CopyWithPlaceholder()
          ? _value.password
          // ignore: cast_nullable_to_non_nullable
          : password as String,
      rememberMe: rememberMe == const $CopyWithPlaceholder()
          ? _value.rememberMe
          // ignore: cast_nullable_to_non_nullable
          : rememberMe as bool?,
    );
  }
}

extension $LoginVMCopyWith on LoginVM {
  /// Returns a callable class that can be used as follows: `instanceOfLoginVM.copyWith(...)` or like so:`instanceOfLoginVM.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$LoginVMCWProxy get copyWith => _$LoginVMCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginVM _$LoginVMFromJson(Map<String, dynamic> json) =>
    $checkedCreate('LoginVM', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['username', 'password']);
      final val = LoginVM(
        username: $checkedConvert('username', (v) => v as String),
        password: $checkedConvert('password', (v) => v as String),
        rememberMe: $checkedConvert('rememberMe', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$LoginVMToJson(LoginVM instance) => <String, dynamic>{
  'username': instance.username,
  'password': instance.password,
  'rememberMe': ?instance.rememberMe,
};
