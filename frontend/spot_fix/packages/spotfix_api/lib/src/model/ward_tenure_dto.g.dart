// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_tenure_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WardTenureDTOCWProxy {
  WardTenureDTO id(int? id);

  WardTenureDTO startDate(DateTime startDate);

  WardTenureDTO endDate(DateTime? endDate);

  WardTenureDTO electionYear(int electionYear);

  WardTenureDTO active(bool active);

  WardTenureDTO ward(WardDTO ward);

  WardTenureDTO member(UserDTO member);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WardTenureDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WardTenureDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WardTenureDTO call({
    int? id,
    DateTime startDate,
    DateTime? endDate,
    int electionYear,
    bool active,
    WardDTO ward,
    UserDTO member,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfWardTenureDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfWardTenureDTO.copyWith.fieldName(...)`
class _$WardTenureDTOCWProxyImpl implements _$WardTenureDTOCWProxy {
  const _$WardTenureDTOCWProxyImpl(this._value);

  final WardTenureDTO _value;

  @override
  WardTenureDTO id(int? id) => this(id: id);

  @override
  WardTenureDTO startDate(DateTime startDate) => this(startDate: startDate);

  @override
  WardTenureDTO endDate(DateTime? endDate) => this(endDate: endDate);

  @override
  WardTenureDTO electionYear(int electionYear) =>
      this(electionYear: electionYear);

  @override
  WardTenureDTO active(bool active) => this(active: active);

  @override
  WardTenureDTO ward(WardDTO ward) => this(ward: ward);

  @override
  WardTenureDTO member(UserDTO member) => this(member: member);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WardTenureDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WardTenureDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WardTenureDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? startDate = const $CopyWithPlaceholder(),
    Object? endDate = const $CopyWithPlaceholder(),
    Object? electionYear = const $CopyWithPlaceholder(),
    Object? active = const $CopyWithPlaceholder(),
    Object? ward = const $CopyWithPlaceholder(),
    Object? member = const $CopyWithPlaceholder(),
  }) {
    return WardTenureDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      startDate: startDate == const $CopyWithPlaceholder()
          ? _value.startDate
          // ignore: cast_nullable_to_non_nullable
          : startDate as DateTime,
      endDate: endDate == const $CopyWithPlaceholder()
          ? _value.endDate
          // ignore: cast_nullable_to_non_nullable
          : endDate as DateTime?,
      electionYear: electionYear == const $CopyWithPlaceholder()
          ? _value.electionYear
          // ignore: cast_nullable_to_non_nullable
          : electionYear as int,
      active: active == const $CopyWithPlaceholder()
          ? _value.active
          // ignore: cast_nullable_to_non_nullable
          : active as bool,
      ward: ward == const $CopyWithPlaceholder()
          ? _value.ward
          // ignore: cast_nullable_to_non_nullable
          : ward as WardDTO,
      member: member == const $CopyWithPlaceholder()
          ? _value.member
          // ignore: cast_nullable_to_non_nullable
          : member as UserDTO,
    );
  }
}

extension $WardTenureDTOCopyWith on WardTenureDTO {
  /// Returns a callable class that can be used as follows: `instanceOfWardTenureDTO.copyWith(...)` or like so:`instanceOfWardTenureDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WardTenureDTOCWProxy get copyWith => _$WardTenureDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WardTenureDTO _$WardTenureDTOFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WardTenureDTO', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'startDate',
      'electionYear',
      'active',
      'ward',
      'member',
    ],
  );
  final val = WardTenureDTO(
    id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
    startDate: $checkedConvert('startDate', (v) => DateTime.parse(v as String)),
    endDate: $checkedConvert(
      'endDate',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    electionYear: $checkedConvert('electionYear', (v) => (v as num).toInt()),
    active: $checkedConvert('active', (v) => v as bool),
    ward: $checkedConvert(
      'ward',
      (v) => WardDTO.fromJson(v as Map<String, dynamic>),
    ),
    member: $checkedConvert(
      'member',
      (v) => UserDTO.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$WardTenureDTOToJson(WardTenureDTO instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': ?instance.endDate?.toIso8601String(),
      'electionYear': instance.electionYear,
      'active': instance.active,
      'ward': instance.ward.toJson(),
      'member': instance.member.toJson(),
    };
