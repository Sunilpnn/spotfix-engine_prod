// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'department_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DepartmentDTOCWProxy {
  DepartmentDTO id(int? id);

  DepartmentDTO name(String? name);

  DepartmentDTO description(String? description);

  DepartmentDTO contactEmail(String? contactEmail);

  DepartmentDTO contactPhone(String? contactPhone);

  DepartmentDTO active(bool? active);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DepartmentDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DepartmentDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  DepartmentDTO call({
    int? id,
    String? name,
    String? description,
    String? contactEmail,
    String? contactPhone,
    bool? active,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfDepartmentDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfDepartmentDTO.copyWith.fieldName(...)`
class _$DepartmentDTOCWProxyImpl implements _$DepartmentDTOCWProxy {
  const _$DepartmentDTOCWProxyImpl(this._value);

  final DepartmentDTO _value;

  @override
  DepartmentDTO id(int? id) => this(id: id);

  @override
  DepartmentDTO name(String? name) => this(name: name);

  @override
  DepartmentDTO description(String? description) =>
      this(description: description);

  @override
  DepartmentDTO contactEmail(String? contactEmail) =>
      this(contactEmail: contactEmail);

  @override
  DepartmentDTO contactPhone(String? contactPhone) =>
      this(contactPhone: contactPhone);

  @override
  DepartmentDTO active(bool? active) => this(active: active);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DepartmentDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DepartmentDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  DepartmentDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? description = const $CopyWithPlaceholder(),
    Object? contactEmail = const $CopyWithPlaceholder(),
    Object? contactPhone = const $CopyWithPlaceholder(),
    Object? active = const $CopyWithPlaceholder(),
  }) {
    return DepartmentDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      description: description == const $CopyWithPlaceholder()
          ? _value.description
          // ignore: cast_nullable_to_non_nullable
          : description as String?,
      contactEmail: contactEmail == const $CopyWithPlaceholder()
          ? _value.contactEmail
          // ignore: cast_nullable_to_non_nullable
          : contactEmail as String?,
      contactPhone: contactPhone == const $CopyWithPlaceholder()
          ? _value.contactPhone
          // ignore: cast_nullable_to_non_nullable
          : contactPhone as String?,
      active: active == const $CopyWithPlaceholder()
          ? _value.active
          // ignore: cast_nullable_to_non_nullable
          : active as bool?,
    );
  }
}

extension $DepartmentDTOCopyWith on DepartmentDTO {
  /// Returns a callable class that can be used as follows: `instanceOfDepartmentDTO.copyWith(...)` or like so:`instanceOfDepartmentDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DepartmentDTOCWProxy get copyWith => _$DepartmentDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DepartmentDTO _$DepartmentDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DepartmentDTO', json, ($checkedConvert) {
      final val = DepartmentDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        name: $checkedConvert('name', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        contactEmail: $checkedConvert('contactEmail', (v) => v as String?),
        contactPhone: $checkedConvert('contactPhone', (v) => v as String?),
        active: $checkedConvert('active', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$DepartmentDTOToJson(DepartmentDTO instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'description': ?instance.description,
      'contactEmail': ?instance.contactEmail,
      'contactPhone': ?instance.contactPhone,
      'active': ?instance.active,
    };
