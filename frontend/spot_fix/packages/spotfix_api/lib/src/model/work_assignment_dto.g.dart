// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_assignment_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WorkAssignmentDTOCWProxy {
  WorkAssignmentDTO id(int? id);

  WorkAssignmentDTO assignedDate(DateTime assignedDate);

  WorkAssignmentDTO roleDescription(String? roleDescription);

  WorkAssignmentDTO workPlan(WorkPlanDTO workPlan);

  WorkAssignmentDTO member(UserDTO member);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WorkAssignmentDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WorkAssignmentDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WorkAssignmentDTO call({
    int? id,
    DateTime assignedDate,
    String? roleDescription,
    WorkPlanDTO workPlan,
    UserDTO member,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfWorkAssignmentDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfWorkAssignmentDTO.copyWith.fieldName(...)`
class _$WorkAssignmentDTOCWProxyImpl implements _$WorkAssignmentDTOCWProxy {
  const _$WorkAssignmentDTOCWProxyImpl(this._value);

  final WorkAssignmentDTO _value;

  @override
  WorkAssignmentDTO id(int? id) => this(id: id);

  @override
  WorkAssignmentDTO assignedDate(DateTime assignedDate) =>
      this(assignedDate: assignedDate);

  @override
  WorkAssignmentDTO roleDescription(String? roleDescription) =>
      this(roleDescription: roleDescription);

  @override
  WorkAssignmentDTO workPlan(WorkPlanDTO workPlan) => this(workPlan: workPlan);

  @override
  WorkAssignmentDTO member(UserDTO member) => this(member: member);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WorkAssignmentDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WorkAssignmentDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WorkAssignmentDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? assignedDate = const $CopyWithPlaceholder(),
    Object? roleDescription = const $CopyWithPlaceholder(),
    Object? workPlan = const $CopyWithPlaceholder(),
    Object? member = const $CopyWithPlaceholder(),
  }) {
    return WorkAssignmentDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      assignedDate: assignedDate == const $CopyWithPlaceholder()
          ? _value.assignedDate
          // ignore: cast_nullable_to_non_nullable
          : assignedDate as DateTime,
      roleDescription: roleDescription == const $CopyWithPlaceholder()
          ? _value.roleDescription
          // ignore: cast_nullable_to_non_nullable
          : roleDescription as String?,
      workPlan: workPlan == const $CopyWithPlaceholder()
          ? _value.workPlan
          // ignore: cast_nullable_to_non_nullable
          : workPlan as WorkPlanDTO,
      member: member == const $CopyWithPlaceholder()
          ? _value.member
          // ignore: cast_nullable_to_non_nullable
          : member as UserDTO,
    );
  }
}

extension $WorkAssignmentDTOCopyWith on WorkAssignmentDTO {
  /// Returns a callable class that can be used as follows: `instanceOfWorkAssignmentDTO.copyWith(...)` or like so:`instanceOfWorkAssignmentDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WorkAssignmentDTOCWProxy get copyWith =>
      _$WorkAssignmentDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkAssignmentDTO _$WorkAssignmentDTOFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WorkAssignmentDTO', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['assignedDate', 'workPlan', 'member']);
  final val = WorkAssignmentDTO(
    id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
    assignedDate: $checkedConvert(
      'assignedDate',
      (v) => DateTime.parse(v as String),
    ),
    roleDescription: $checkedConvert('roleDescription', (v) => v as String?),
    workPlan: $checkedConvert(
      'workPlan',
      (v) => WorkPlanDTO.fromJson(v as Map<String, dynamic>),
    ),
    member: $checkedConvert(
      'member',
      (v) => UserDTO.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$WorkAssignmentDTOToJson(WorkAssignmentDTO instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'assignedDate': instance.assignedDate.toIso8601String(),
      'roleDescription': ?instance.roleDescription,
      'workPlan': instance.workPlan.toJson(),
      'member': instance.member.toJson(),
    };
