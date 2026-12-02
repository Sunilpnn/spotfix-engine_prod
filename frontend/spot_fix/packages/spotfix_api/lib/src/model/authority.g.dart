// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'authority.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AuthorityCWProxy {
  Authority name(String name);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `Authority(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// Authority(...).copyWith(id: 12, name: "My name")
  /// ````
  Authority call({String name});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAuthority.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAuthority.copyWith.fieldName(...)`
class _$AuthorityCWProxyImpl implements _$AuthorityCWProxy {
  const _$AuthorityCWProxyImpl(this._value);

  final Authority _value;

  @override
  Authority name(String name) => this(name: name);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `Authority(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// Authority(...).copyWith(id: 12, name: "My name")
  /// ````
  Authority call({Object? name = const $CopyWithPlaceholder()}) {
    return Authority(
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
    );
  }
}

extension $AuthorityCopyWith on Authority {
  /// Returns a callable class that can be used as follows: `instanceOfAuthority.copyWith(...)` or like so:`instanceOfAuthority.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AuthorityCWProxy get copyWith => _$AuthorityCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Authority _$AuthorityFromJson(Map<String, dynamic> json) =>
    $checkedCreate('Authority', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['name']);
      final val = Authority(name: $checkedConvert('name', (v) => v as String));
      return val;
    });

Map<String, dynamic> _$AuthorityToJson(Authority instance) => <String, dynamic>{
  'name': instance.name,
};
