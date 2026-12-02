// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'milestone_audit_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MilestoneAuditDTOCWProxy {
  MilestoneAuditDTO id(int? id);

  MilestoneAuditDTO verifiedMilestone(String verifiedMilestone);

  MilestoneAuditDTO isSatisfactory(bool isSatisfactory);

  MilestoneAuditDTO auditDate(DateTime auditDate);

  MilestoneAuditDTO remarks(String? remarks);

  MilestoneAuditDTO latitude(double? latitude);

  MilestoneAuditDTO longitude(double? longitude);

  MilestoneAuditDTO workPlan(WorkPlanDTO workPlan);

  MilestoneAuditDTO auditor(UserDTO auditor);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MilestoneAuditDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MilestoneAuditDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  MilestoneAuditDTO call({
    int? id,
    String verifiedMilestone,
    bool isSatisfactory,
    DateTime auditDate,
    String? remarks,
    double? latitude,
    double? longitude,
    WorkPlanDTO workPlan,
    UserDTO auditor,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfMilestoneAuditDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfMilestoneAuditDTO.copyWith.fieldName(...)`
class _$MilestoneAuditDTOCWProxyImpl implements _$MilestoneAuditDTOCWProxy {
  const _$MilestoneAuditDTOCWProxyImpl(this._value);

  final MilestoneAuditDTO _value;

  @override
  MilestoneAuditDTO id(int? id) => this(id: id);

  @override
  MilestoneAuditDTO verifiedMilestone(String verifiedMilestone) =>
      this(verifiedMilestone: verifiedMilestone);

  @override
  MilestoneAuditDTO isSatisfactory(bool isSatisfactory) =>
      this(isSatisfactory: isSatisfactory);

  @override
  MilestoneAuditDTO auditDate(DateTime auditDate) => this(auditDate: auditDate);

  @override
  MilestoneAuditDTO remarks(String? remarks) => this(remarks: remarks);

  @override
  MilestoneAuditDTO latitude(double? latitude) => this(latitude: latitude);

  @override
  MilestoneAuditDTO longitude(double? longitude) => this(longitude: longitude);

  @override
  MilestoneAuditDTO workPlan(WorkPlanDTO workPlan) => this(workPlan: workPlan);

  @override
  MilestoneAuditDTO auditor(UserDTO auditor) => this(auditor: auditor);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MilestoneAuditDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MilestoneAuditDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  MilestoneAuditDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? verifiedMilestone = const $CopyWithPlaceholder(),
    Object? isSatisfactory = const $CopyWithPlaceholder(),
    Object? auditDate = const $CopyWithPlaceholder(),
    Object? remarks = const $CopyWithPlaceholder(),
    Object? latitude = const $CopyWithPlaceholder(),
    Object? longitude = const $CopyWithPlaceholder(),
    Object? workPlan = const $CopyWithPlaceholder(),
    Object? auditor = const $CopyWithPlaceholder(),
  }) {
    return MilestoneAuditDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      verifiedMilestone: verifiedMilestone == const $CopyWithPlaceholder()
          ? _value.verifiedMilestone
          // ignore: cast_nullable_to_non_nullable
          : verifiedMilestone as String,
      isSatisfactory: isSatisfactory == const $CopyWithPlaceholder()
          ? _value.isSatisfactory
          // ignore: cast_nullable_to_non_nullable
          : isSatisfactory as bool,
      auditDate: auditDate == const $CopyWithPlaceholder()
          ? _value.auditDate
          // ignore: cast_nullable_to_non_nullable
          : auditDate as DateTime,
      remarks: remarks == const $CopyWithPlaceholder()
          ? _value.remarks
          // ignore: cast_nullable_to_non_nullable
          : remarks as String?,
      latitude: latitude == const $CopyWithPlaceholder()
          ? _value.latitude
          // ignore: cast_nullable_to_non_nullable
          : latitude as double?,
      longitude: longitude == const $CopyWithPlaceholder()
          ? _value.longitude
          // ignore: cast_nullable_to_non_nullable
          : longitude as double?,
      workPlan: workPlan == const $CopyWithPlaceholder()
          ? _value.workPlan
          // ignore: cast_nullable_to_non_nullable
          : workPlan as WorkPlanDTO,
      auditor: auditor == const $CopyWithPlaceholder()
          ? _value.auditor
          // ignore: cast_nullable_to_non_nullable
          : auditor as UserDTO,
    );
  }
}

extension $MilestoneAuditDTOCopyWith on MilestoneAuditDTO {
  /// Returns a callable class that can be used as follows: `instanceOfMilestoneAuditDTO.copyWith(...)` or like so:`instanceOfMilestoneAuditDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MilestoneAuditDTOCWProxy get copyWith =>
      _$MilestoneAuditDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MilestoneAuditDTO _$MilestoneAuditDTOFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MilestoneAuditDTO', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'verifiedMilestone',
      'isSatisfactory',
      'auditDate',
      'workPlan',
      'auditor',
    ],
  );
  final val = MilestoneAuditDTO(
    id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
    verifiedMilestone: $checkedConvert('verifiedMilestone', (v) => v as String),
    isSatisfactory: $checkedConvert('isSatisfactory', (v) => v as bool),
    auditDate: $checkedConvert('auditDate', (v) => DateTime.parse(v as String)),
    remarks: $checkedConvert('remarks', (v) => v as String?),
    latitude: $checkedConvert('latitude', (v) => (v as num?)?.toDouble()),
    longitude: $checkedConvert('longitude', (v) => (v as num?)?.toDouble()),
    workPlan: $checkedConvert(
      'workPlan',
      (v) => WorkPlanDTO.fromJson(v as Map<String, dynamic>),
    ),
    auditor: $checkedConvert(
      'auditor',
      (v) => UserDTO.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$MilestoneAuditDTOToJson(MilestoneAuditDTO instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'verifiedMilestone': instance.verifiedMilestone,
      'isSatisfactory': instance.isSatisfactory,
      'auditDate': instance.auditDate.toIso8601String(),
      'remarks': ?instance.remarks,
      'latitude': ?instance.latitude,
      'longitude': ?instance.longitude,
      'workPlan': instance.workPlan.toJson(),
      'auditor': instance.auditor.toJson(),
    };
