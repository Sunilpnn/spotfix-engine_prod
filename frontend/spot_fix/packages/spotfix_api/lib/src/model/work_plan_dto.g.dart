// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_plan_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WorkPlanDTOCWProxy {
  WorkPlanDTO id(int? id);

  WorkPlanDTO title(String title);

  WorkPlanDTO estimatedCost(num? estimatedCost);

  WorkPlanDTO startedDate(DateTime? startedDate);

  WorkPlanDTO expectedCompletionDate(DateTime? expectedCompletionDate);

  WorkPlanDTO actualCompletionDate(DateTime? actualCompletionDate);

  WorkPlanDTO completionPercentage(int? completionPercentage);

  WorkPlanDTO status(WorkPlanDTOStatusEnum status);

  WorkPlanDTO remarks(String? remarks);

  WorkPlanDTO deleted(bool deleted);

  WorkPlanDTO deletedDate(DateTime? deletedDate);

  WorkPlanDTO ticket(TicketDTO? ticket);

  WorkPlanDTO wardProposal(WardProposalDTO? wardProposal);

  WorkPlanDTO department(DepartmentDTO department);

  WorkPlanDTO wardBudgetAllocation(
    WardBudgetAllocationDTO? wardBudgetAllocation,
  );

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WorkPlanDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WorkPlanDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WorkPlanDTO call({
    int? id,
    String title,
    num? estimatedCost,
    DateTime? startedDate,
    DateTime? expectedCompletionDate,
    DateTime? actualCompletionDate,
    int? completionPercentage,
    WorkPlanDTOStatusEnum status,
    String? remarks,
    bool deleted,
    DateTime? deletedDate,
    TicketDTO? ticket,
    WardProposalDTO? wardProposal,
    DepartmentDTO department,
    WardBudgetAllocationDTO? wardBudgetAllocation,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfWorkPlanDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfWorkPlanDTO.copyWith.fieldName(...)`
class _$WorkPlanDTOCWProxyImpl implements _$WorkPlanDTOCWProxy {
  const _$WorkPlanDTOCWProxyImpl(this._value);

  final WorkPlanDTO _value;

  @override
  WorkPlanDTO id(int? id) => this(id: id);

  @override
  WorkPlanDTO title(String title) => this(title: title);

  @override
  WorkPlanDTO estimatedCost(num? estimatedCost) =>
      this(estimatedCost: estimatedCost);

  @override
  WorkPlanDTO startedDate(DateTime? startedDate) =>
      this(startedDate: startedDate);

  @override
  WorkPlanDTO expectedCompletionDate(DateTime? expectedCompletionDate) =>
      this(expectedCompletionDate: expectedCompletionDate);

  @override
  WorkPlanDTO actualCompletionDate(DateTime? actualCompletionDate) =>
      this(actualCompletionDate: actualCompletionDate);

  @override
  WorkPlanDTO completionPercentage(int? completionPercentage) =>
      this(completionPercentage: completionPercentage);

  @override
  WorkPlanDTO status(WorkPlanDTOStatusEnum status) => this(status: status);

  @override
  WorkPlanDTO remarks(String? remarks) => this(remarks: remarks);

  @override
  WorkPlanDTO deleted(bool deleted) => this(deleted: deleted);

  @override
  WorkPlanDTO deletedDate(DateTime? deletedDate) =>
      this(deletedDate: deletedDate);

  @override
  WorkPlanDTO ticket(TicketDTO? ticket) => this(ticket: ticket);

  @override
  WorkPlanDTO wardProposal(WardProposalDTO? wardProposal) =>
      this(wardProposal: wardProposal);

  @override
  WorkPlanDTO department(DepartmentDTO department) =>
      this(department: department);

  @override
  WorkPlanDTO wardBudgetAllocation(
    WardBudgetAllocationDTO? wardBudgetAllocation,
  ) => this(wardBudgetAllocation: wardBudgetAllocation);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WorkPlanDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WorkPlanDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WorkPlanDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? estimatedCost = const $CopyWithPlaceholder(),
    Object? startedDate = const $CopyWithPlaceholder(),
    Object? expectedCompletionDate = const $CopyWithPlaceholder(),
    Object? actualCompletionDate = const $CopyWithPlaceholder(),
    Object? completionPercentage = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? remarks = const $CopyWithPlaceholder(),
    Object? deleted = const $CopyWithPlaceholder(),
    Object? deletedDate = const $CopyWithPlaceholder(),
    Object? ticket = const $CopyWithPlaceholder(),
    Object? wardProposal = const $CopyWithPlaceholder(),
    Object? department = const $CopyWithPlaceholder(),
    Object? wardBudgetAllocation = const $CopyWithPlaceholder(),
  }) {
    return WorkPlanDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      title: title == const $CopyWithPlaceholder()
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
      estimatedCost: estimatedCost == const $CopyWithPlaceholder()
          ? _value.estimatedCost
          // ignore: cast_nullable_to_non_nullable
          : estimatedCost as num?,
      startedDate: startedDate == const $CopyWithPlaceholder()
          ? _value.startedDate
          // ignore: cast_nullable_to_non_nullable
          : startedDate as DateTime?,
      expectedCompletionDate:
          expectedCompletionDate == const $CopyWithPlaceholder()
          ? _value.expectedCompletionDate
          // ignore: cast_nullable_to_non_nullable
          : expectedCompletionDate as DateTime?,
      actualCompletionDate: actualCompletionDate == const $CopyWithPlaceholder()
          ? _value.actualCompletionDate
          // ignore: cast_nullable_to_non_nullable
          : actualCompletionDate as DateTime?,
      completionPercentage: completionPercentage == const $CopyWithPlaceholder()
          ? _value.completionPercentage
          // ignore: cast_nullable_to_non_nullable
          : completionPercentage as int?,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as WorkPlanDTOStatusEnum,
      remarks: remarks == const $CopyWithPlaceholder()
          ? _value.remarks
          // ignore: cast_nullable_to_non_nullable
          : remarks as String?,
      deleted: deleted == const $CopyWithPlaceholder()
          ? _value.deleted
          // ignore: cast_nullable_to_non_nullable
          : deleted as bool,
      deletedDate: deletedDate == const $CopyWithPlaceholder()
          ? _value.deletedDate
          // ignore: cast_nullable_to_non_nullable
          : deletedDate as DateTime?,
      ticket: ticket == const $CopyWithPlaceholder()
          ? _value.ticket
          // ignore: cast_nullable_to_non_nullable
          : ticket as TicketDTO?,
      wardProposal: wardProposal == const $CopyWithPlaceholder()
          ? _value.wardProposal
          // ignore: cast_nullable_to_non_nullable
          : wardProposal as WardProposalDTO?,
      department: department == const $CopyWithPlaceholder()
          ? _value.department
          // ignore: cast_nullable_to_non_nullable
          : department as DepartmentDTO,
      wardBudgetAllocation: wardBudgetAllocation == const $CopyWithPlaceholder()
          ? _value.wardBudgetAllocation
          // ignore: cast_nullable_to_non_nullable
          : wardBudgetAllocation as WardBudgetAllocationDTO?,
    );
  }
}

extension $WorkPlanDTOCopyWith on WorkPlanDTO {
  /// Returns a callable class that can be used as follows: `instanceOfWorkPlanDTO.copyWith(...)` or like so:`instanceOfWorkPlanDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WorkPlanDTOCWProxy get copyWith => _$WorkPlanDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkPlanDTO _$WorkPlanDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('WorkPlanDTO', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['title', 'status', 'deleted', 'department'],
      );
      final val = WorkPlanDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        title: $checkedConvert('title', (v) => v as String),
        estimatedCost: $checkedConvert('estimatedCost', (v) => v as num?),
        startedDate: $checkedConvert(
          'startedDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        expectedCompletionDate: $checkedConvert(
          'expectedCompletionDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        actualCompletionDate: $checkedConvert(
          'actualCompletionDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        completionPercentage: $checkedConvert(
          'completionPercentage',
          (v) => (v as num?)?.toInt(),
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(_$WorkPlanDTOStatusEnumEnumMap, v),
        ),
        remarks: $checkedConvert('remarks', (v) => v as String?),
        deleted: $checkedConvert('deleted', (v) => v as bool),
        deletedDate: $checkedConvert(
          'deletedDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        ticket: $checkedConvert(
          'ticket',
          (v) =>
              v == null ? null : TicketDTO.fromJson(v as Map<String, dynamic>),
        ),
        wardProposal: $checkedConvert(
          'wardProposal',
          (v) => v == null
              ? null
              : WardProposalDTO.fromJson(v as Map<String, dynamic>),
        ),
        department: $checkedConvert(
          'department',
          (v) => DepartmentDTO.fromJson(v as Map<String, dynamic>),
        ),
        wardBudgetAllocation: $checkedConvert(
          'wardBudgetAllocation',
          (v) => v == null
              ? null
              : WardBudgetAllocationDTO.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$WorkPlanDTOToJson(
  WorkPlanDTO instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'title': instance.title,
  'estimatedCost': ?instance.estimatedCost,
  'startedDate': ?instance.startedDate?.toIso8601String(),
  'expectedCompletionDate': ?instance.expectedCompletionDate?.toIso8601String(),
  'actualCompletionDate': ?instance.actualCompletionDate?.toIso8601String(),
  'completionPercentage': ?instance.completionPercentage,
  'status': _$WorkPlanDTOStatusEnumEnumMap[instance.status]!,
  'remarks': ?instance.remarks,
  'deleted': instance.deleted,
  'deletedDate': ?instance.deletedDate?.toIso8601String(),
  'ticket': ?instance.ticket?.toJson(),
  'wardProposal': ?instance.wardProposal?.toJson(),
  'department': instance.department.toJson(),
  'wardBudgetAllocation': ?instance.wardBudgetAllocation?.toJson(),
};

const _$WorkPlanDTOStatusEnumEnumMap = {
  WorkPlanDTOStatusEnum.PLANNED: 'PLANNED',
  WorkPlanDTOStatusEnum.ASSIGNED: 'ASSIGNED',
  WorkPlanDTOStatusEnum.ACTIVE: 'ACTIVE',
  WorkPlanDTOStatusEnum.ON_HOLD: 'ON_HOLD',
  WorkPlanDTOStatusEnum.DELAYED: 'DELAYED',
  WorkPlanDTOStatusEnum.COMPLETED: 'COMPLETED',
  WorkPlanDTOStatusEnum.CANCELLED: 'CANCELLED',
};
