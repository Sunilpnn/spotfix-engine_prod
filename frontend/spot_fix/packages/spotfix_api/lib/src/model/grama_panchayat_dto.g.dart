// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grama_panchayat_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GramaPanchayatDTOCWProxy {
  GramaPanchayatDTO id(int? id);

  GramaPanchayatDTO name(String name);

  GramaPanchayatDTO lsgdCode(String lsgdCode);

  GramaPanchayatDTO district(String district);

  GramaPanchayatDTO block(String? block);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `GramaPanchayatDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// GramaPanchayatDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  GramaPanchayatDTO call({
    int? id,
    String name,
    String lsgdCode,
    String district,
    String? block,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfGramaPanchayatDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfGramaPanchayatDTO.copyWith.fieldName(...)`
class _$GramaPanchayatDTOCWProxyImpl implements _$GramaPanchayatDTOCWProxy {
  const _$GramaPanchayatDTOCWProxyImpl(this._value);

  final GramaPanchayatDTO _value;

  @override
  GramaPanchayatDTO id(int? id) => this(id: id);

  @override
  GramaPanchayatDTO name(String name) => this(name: name);

  @override
  GramaPanchayatDTO lsgdCode(String lsgdCode) => this(lsgdCode: lsgdCode);

  @override
  GramaPanchayatDTO district(String district) => this(district: district);

  @override
  GramaPanchayatDTO block(String? block) => this(block: block);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `GramaPanchayatDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// GramaPanchayatDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  GramaPanchayatDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? lsgdCode = const $CopyWithPlaceholder(),
    Object? district = const $CopyWithPlaceholder(),
    Object? block = const $CopyWithPlaceholder(),
  }) {
    return GramaPanchayatDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      lsgdCode: lsgdCode == const $CopyWithPlaceholder()
          ? _value.lsgdCode
          // ignore: cast_nullable_to_non_nullable
          : lsgdCode as String,
      district: district == const $CopyWithPlaceholder()
          ? _value.district
          // ignore: cast_nullable_to_non_nullable
          : district as String,
      block: block == const $CopyWithPlaceholder()
          ? _value.block
          // ignore: cast_nullable_to_non_nullable
          : block as String?,
    );
  }
}

extension $GramaPanchayatDTOCopyWith on GramaPanchayatDTO {
  /// Returns a callable class that can be used as follows: `instanceOfGramaPanchayatDTO.copyWith(...)` or like so:`instanceOfGramaPanchayatDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GramaPanchayatDTOCWProxy get copyWith =>
      _$GramaPanchayatDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GramaPanchayatDTO _$GramaPanchayatDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GramaPanchayatDTO', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['name', 'lsgdCode', 'district']);
      final val = GramaPanchayatDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        name: $checkedConvert('name', (v) => v as String),
        lsgdCode: $checkedConvert('lsgdCode', (v) => v as String),
        district: $checkedConvert('district', (v) => v as String),
        block: $checkedConvert('block', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$GramaPanchayatDTOToJson(GramaPanchayatDTO instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': instance.name,
      'lsgdCode': instance.lsgdCode,
      'district': instance.district,
      'block': ?instance.block,
    };
