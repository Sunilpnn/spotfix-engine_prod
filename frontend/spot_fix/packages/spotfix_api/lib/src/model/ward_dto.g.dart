// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WardDTOCWProxy {
  WardDTO id(int? id);

  WardDTO wardNumber(int wardNumber);

  WardDTO name(String name);

  WardDTO delimitationYear(int delimitationYear);

  WardDTO totalVoters(int? totalVoters);

  WardDTO description(String? description);

  WardDTO panchayat(GramaPanchayatDTO panchayat);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WardDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WardDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WardDTO call({
    int? id,
    int wardNumber,
    String name,
    int delimitationYear,
    int? totalVoters,
    String? description,
    GramaPanchayatDTO panchayat,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfWardDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfWardDTO.copyWith.fieldName(...)`
class _$WardDTOCWProxyImpl implements _$WardDTOCWProxy {
  const _$WardDTOCWProxyImpl(this._value);

  final WardDTO _value;

  @override
  WardDTO id(int? id) => this(id: id);

  @override
  WardDTO wardNumber(int wardNumber) => this(wardNumber: wardNumber);

  @override
  WardDTO name(String name) => this(name: name);

  @override
  WardDTO delimitationYear(int delimitationYear) =>
      this(delimitationYear: delimitationYear);

  @override
  WardDTO totalVoters(int? totalVoters) => this(totalVoters: totalVoters);

  @override
  WardDTO description(String? description) => this(description: description);

  @override
  WardDTO panchayat(GramaPanchayatDTO panchayat) => this(panchayat: panchayat);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WardDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WardDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WardDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? wardNumber = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? delimitationYear = const $CopyWithPlaceholder(),
    Object? totalVoters = const $CopyWithPlaceholder(),
    Object? description = const $CopyWithPlaceholder(),
    Object? panchayat = const $CopyWithPlaceholder(),
  }) {
    return WardDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      wardNumber: wardNumber == const $CopyWithPlaceholder()
          ? _value.wardNumber
          // ignore: cast_nullable_to_non_nullable
          : wardNumber as int,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      delimitationYear: delimitationYear == const $CopyWithPlaceholder()
          ? _value.delimitationYear
          // ignore: cast_nullable_to_non_nullable
          : delimitationYear as int,
      totalVoters: totalVoters == const $CopyWithPlaceholder()
          ? _value.totalVoters
          // ignore: cast_nullable_to_non_nullable
          : totalVoters as int?,
      description: description == const $CopyWithPlaceholder()
          ? _value.description
          // ignore: cast_nullable_to_non_nullable
          : description as String?,
      panchayat: panchayat == const $CopyWithPlaceholder()
          ? _value.panchayat
          // ignore: cast_nullable_to_non_nullable
          : panchayat as GramaPanchayatDTO,
    );
  }
}

extension $WardDTOCopyWith on WardDTO {
  /// Returns a callable class that can be used as follows: `instanceOfWardDTO.copyWith(...)` or like so:`instanceOfWardDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WardDTOCWProxy get copyWith => _$WardDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WardDTO _$WardDTOFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WardDTO', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['wardNumber', 'name', 'delimitationYear', 'panchayat'],
  );
  final val = WardDTO(
    id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
    wardNumber: $checkedConvert('wardNumber', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    delimitationYear: $checkedConvert(
      'delimitationYear',
      (v) => (v as num).toInt(),
    ),
    totalVoters: $checkedConvert('totalVoters', (v) => (v as num?)?.toInt()),
    description: $checkedConvert('description', (v) => v as String?),
    panchayat: $checkedConvert(
      'panchayat',
      (v) => GramaPanchayatDTO.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$WardDTOToJson(WardDTO instance) => <String, dynamic>{
  'id': ?instance.id,
  'wardNumber': instance.wardNumber,
  'name': instance.name,
  'delimitationYear': instance.delimitationYear,
  'totalVoters': ?instance.totalVoters,
  'description': ?instance.description,
  'panchayat': instance.panchayat.toJson(),
};
