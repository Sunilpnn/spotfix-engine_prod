// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'google_login_vm.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GoogleLoginVMCWProxy {
  GoogleLoginVM idToken(String idToken);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `GoogleLoginVM(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// GoogleLoginVM(...).copyWith(id: 12, name: "My name")
  /// ````
  GoogleLoginVM call({String idToken});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfGoogleLoginVM.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfGoogleLoginVM.copyWith.fieldName(...)`
class _$GoogleLoginVMCWProxyImpl implements _$GoogleLoginVMCWProxy {
  const _$GoogleLoginVMCWProxyImpl(this._value);

  final GoogleLoginVM _value;

  @override
  GoogleLoginVM idToken(String idToken) => this(idToken: idToken);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `GoogleLoginVM(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// GoogleLoginVM(...).copyWith(id: 12, name: "My name")
  /// ````
  GoogleLoginVM call({Object? idToken = const $CopyWithPlaceholder()}) {
    return GoogleLoginVM(
      idToken: idToken == const $CopyWithPlaceholder()
          ? _value.idToken
          // ignore: cast_nullable_to_non_nullable
          : idToken as String,
    );
  }
}

extension $GoogleLoginVMCopyWith on GoogleLoginVM {
  /// Returns a callable class that can be used as follows: `instanceOfGoogleLoginVM.copyWith(...)` or like so:`instanceOfGoogleLoginVM.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GoogleLoginVMCWProxy get copyWith => _$GoogleLoginVMCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoogleLoginVM _$GoogleLoginVMFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GoogleLoginVM', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['idToken']);
      final val = GoogleLoginVM(
        idToken: $checkedConvert('idToken', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$GoogleLoginVMToJson(GoogleLoginVM instance) =>
    <String, dynamic>{'idToken': instance.idToken};
