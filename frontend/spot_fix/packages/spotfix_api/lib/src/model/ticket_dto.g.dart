// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TicketDTOCWProxy {
  TicketDTO id(int? id);

  TicketDTO title(String title);

  TicketDTO description(String? description);

  TicketDTO status(TicketDTOStatusEnum status);

  TicketDTO priority(TicketDTOPriorityEnum priority);

  TicketDTO visibility(TicketDTOVisibilityEnum visibility);

  TicketDTO category(TicketDTOCategoryEnum category);

  TicketDTO createdDate(DateTime createdDate);

  TicketDTO updatedDate(DateTime? updatedDate);

  TicketDTO expectedResolutionDate(DateTime? expectedResolutionDate);

  TicketDTO resolvedDate(DateTime? resolvedDate);

  TicketDTO aiSummary(String? aiSummary);

  TicketDTO aiDuplicate(bool? aiDuplicate);

  TicketDTO duplicateScore(double? duplicateScore);

  TicketDTO aiConfidence(double? aiConfidence);

  TicketDTO deleted(bool deleted);

  TicketDTO deletedDate(DateTime? deletedDate);

  TicketDTO reportedBy(UserDTO reportedBy);

  TicketDTO location(LocationDTO location);

  TicketDTO ward(WardDTO ward);

  TicketDTO assignedDepartment(DepartmentDTO? assignedDepartment);

  TicketDTO duplicateTicket(TicketDTO? duplicateTicket);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TicketDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TicketDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  TicketDTO call({
    int? id,
    String title,
    String? description,
    TicketDTOStatusEnum status,
    TicketDTOPriorityEnum priority,
    TicketDTOVisibilityEnum visibility,
    TicketDTOCategoryEnum category,
    DateTime createdDate,
    DateTime? updatedDate,
    DateTime? expectedResolutionDate,
    DateTime? resolvedDate,
    String? aiSummary,
    bool? aiDuplicate,
    double? duplicateScore,
    double? aiConfidence,
    bool deleted,
    DateTime? deletedDate,
    UserDTO reportedBy,
    LocationDTO location,
    WardDTO ward,
    DepartmentDTO? assignedDepartment,
    TicketDTO? duplicateTicket,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfTicketDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfTicketDTO.copyWith.fieldName(...)`
class _$TicketDTOCWProxyImpl implements _$TicketDTOCWProxy {
  const _$TicketDTOCWProxyImpl(this._value);

  final TicketDTO _value;

  @override
  TicketDTO id(int? id) => this(id: id);

  @override
  TicketDTO title(String title) => this(title: title);

  @override
  TicketDTO description(String? description) => this(description: description);

  @override
  TicketDTO status(TicketDTOStatusEnum status) => this(status: status);

  @override
  TicketDTO priority(TicketDTOPriorityEnum priority) =>
      this(priority: priority);

  @override
  TicketDTO visibility(TicketDTOVisibilityEnum visibility) =>
      this(visibility: visibility);

  @override
  TicketDTO category(TicketDTOCategoryEnum category) =>
      this(category: category);

  @override
  TicketDTO createdDate(DateTime createdDate) => this(createdDate: createdDate);

  @override
  TicketDTO updatedDate(DateTime? updatedDate) =>
      this(updatedDate: updatedDate);

  @override
  TicketDTO expectedResolutionDate(DateTime? expectedResolutionDate) =>
      this(expectedResolutionDate: expectedResolutionDate);

  @override
  TicketDTO resolvedDate(DateTime? resolvedDate) =>
      this(resolvedDate: resolvedDate);

  @override
  TicketDTO aiSummary(String? aiSummary) => this(aiSummary: aiSummary);

  @override
  TicketDTO aiDuplicate(bool? aiDuplicate) => this(aiDuplicate: aiDuplicate);

  @override
  TicketDTO duplicateScore(double? duplicateScore) =>
      this(duplicateScore: duplicateScore);

  @override
  TicketDTO aiConfidence(double? aiConfidence) =>
      this(aiConfidence: aiConfidence);

  @override
  TicketDTO deleted(bool deleted) => this(deleted: deleted);

  @override
  TicketDTO deletedDate(DateTime? deletedDate) =>
      this(deletedDate: deletedDate);

  @override
  TicketDTO reportedBy(UserDTO reportedBy) => this(reportedBy: reportedBy);

  @override
  TicketDTO location(LocationDTO location) => this(location: location);

  @override
  TicketDTO ward(WardDTO ward) => this(ward: ward);

  @override
  TicketDTO assignedDepartment(DepartmentDTO? assignedDepartment) =>
      this(assignedDepartment: assignedDepartment);

  @override
  TicketDTO duplicateTicket(TicketDTO? duplicateTicket) =>
      this(duplicateTicket: duplicateTicket);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TicketDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TicketDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  TicketDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? description = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? priority = const $CopyWithPlaceholder(),
    Object? visibility = const $CopyWithPlaceholder(),
    Object? category = const $CopyWithPlaceholder(),
    Object? createdDate = const $CopyWithPlaceholder(),
    Object? updatedDate = const $CopyWithPlaceholder(),
    Object? expectedResolutionDate = const $CopyWithPlaceholder(),
    Object? resolvedDate = const $CopyWithPlaceholder(),
    Object? aiSummary = const $CopyWithPlaceholder(),
    Object? aiDuplicate = const $CopyWithPlaceholder(),
    Object? duplicateScore = const $CopyWithPlaceholder(),
    Object? aiConfidence = const $CopyWithPlaceholder(),
    Object? deleted = const $CopyWithPlaceholder(),
    Object? deletedDate = const $CopyWithPlaceholder(),
    Object? reportedBy = const $CopyWithPlaceholder(),
    Object? location = const $CopyWithPlaceholder(),
    Object? ward = const $CopyWithPlaceholder(),
    Object? assignedDepartment = const $CopyWithPlaceholder(),
    Object? duplicateTicket = const $CopyWithPlaceholder(),
  }) {
    return TicketDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      title: title == const $CopyWithPlaceholder()
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
      description: description == const $CopyWithPlaceholder()
          ? _value.description
          // ignore: cast_nullable_to_non_nullable
          : description as String?,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as TicketDTOStatusEnum,
      priority: priority == const $CopyWithPlaceholder()
          ? _value.priority
          // ignore: cast_nullable_to_non_nullable
          : priority as TicketDTOPriorityEnum,
      visibility: visibility == const $CopyWithPlaceholder()
          ? _value.visibility
          // ignore: cast_nullable_to_non_nullable
          : visibility as TicketDTOVisibilityEnum,
      category: category == const $CopyWithPlaceholder()
          ? _value.category
          // ignore: cast_nullable_to_non_nullable
          : category as TicketDTOCategoryEnum,
      createdDate: createdDate == const $CopyWithPlaceholder()
          ? _value.createdDate
          // ignore: cast_nullable_to_non_nullable
          : createdDate as DateTime,
      updatedDate: updatedDate == const $CopyWithPlaceholder()
          ? _value.updatedDate
          // ignore: cast_nullable_to_non_nullable
          : updatedDate as DateTime?,
      expectedResolutionDate:
          expectedResolutionDate == const $CopyWithPlaceholder()
          ? _value.expectedResolutionDate
          // ignore: cast_nullable_to_non_nullable
          : expectedResolutionDate as DateTime?,
      resolvedDate: resolvedDate == const $CopyWithPlaceholder()
          ? _value.resolvedDate
          // ignore: cast_nullable_to_non_nullable
          : resolvedDate as DateTime?,
      aiSummary: aiSummary == const $CopyWithPlaceholder()
          ? _value.aiSummary
          // ignore: cast_nullable_to_non_nullable
          : aiSummary as String?,
      aiDuplicate: aiDuplicate == const $CopyWithPlaceholder()
          ? _value.aiDuplicate
          // ignore: cast_nullable_to_non_nullable
          : aiDuplicate as bool?,
      duplicateScore: duplicateScore == const $CopyWithPlaceholder()
          ? _value.duplicateScore
          // ignore: cast_nullable_to_non_nullable
          : duplicateScore as double?,
      aiConfidence: aiConfidence == const $CopyWithPlaceholder()
          ? _value.aiConfidence
          // ignore: cast_nullable_to_non_nullable
          : aiConfidence as double?,
      deleted: deleted == const $CopyWithPlaceholder()
          ? _value.deleted
          // ignore: cast_nullable_to_non_nullable
          : deleted as bool,
      deletedDate: deletedDate == const $CopyWithPlaceholder()
          ? _value.deletedDate
          // ignore: cast_nullable_to_non_nullable
          : deletedDate as DateTime?,
      reportedBy: reportedBy == const $CopyWithPlaceholder()
          ? _value.reportedBy
          // ignore: cast_nullable_to_non_nullable
          : reportedBy as UserDTO,
      location: location == const $CopyWithPlaceholder()
          ? _value.location
          // ignore: cast_nullable_to_non_nullable
          : location as LocationDTO,
      ward: ward == const $CopyWithPlaceholder()
          ? _value.ward
          // ignore: cast_nullable_to_non_nullable
          : ward as WardDTO,
      assignedDepartment: assignedDepartment == const $CopyWithPlaceholder()
          ? _value.assignedDepartment
          // ignore: cast_nullable_to_non_nullable
          : assignedDepartment as DepartmentDTO?,
      duplicateTicket: duplicateTicket == const $CopyWithPlaceholder()
          ? _value.duplicateTicket
          // ignore: cast_nullable_to_non_nullable
          : duplicateTicket as TicketDTO?,
    );
  }
}

extension $TicketDTOCopyWith on TicketDTO {
  /// Returns a callable class that can be used as follows: `instanceOfTicketDTO.copyWith(...)` or like so:`instanceOfTicketDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TicketDTOCWProxy get copyWith => _$TicketDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketDTO _$TicketDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TicketDTO', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'title',
          'status',
          'priority',
          'visibility',
          'category',
          'createdDate',
          'deleted',
          'reportedBy',
          'location',
          'ward',
        ],
      );
      final val = TicketDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        title: $checkedConvert('title', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(_$TicketDTOStatusEnumEnumMap, v),
        ),
        priority: $checkedConvert(
          'priority',
          (v) => $enumDecode(_$TicketDTOPriorityEnumEnumMap, v),
        ),
        visibility: $checkedConvert(
          'visibility',
          (v) => $enumDecode(_$TicketDTOVisibilityEnumEnumMap, v),
        ),
        category: $checkedConvert(
          'category',
          (v) => $enumDecode(_$TicketDTOCategoryEnumEnumMap, v),
        ),
        createdDate: $checkedConvert(
          'createdDate',
          (v) => DateTime.parse(v as String),
        ),
        updatedDate: $checkedConvert(
          'updatedDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        expectedResolutionDate: $checkedConvert(
          'expectedResolutionDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        resolvedDate: $checkedConvert(
          'resolvedDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        aiSummary: $checkedConvert('aiSummary', (v) => v as String?),
        aiDuplicate: $checkedConvert('aiDuplicate', (v) => v as bool?),
        duplicateScore: $checkedConvert(
          'duplicateScore',
          (v) => (v as num?)?.toDouble(),
        ),
        aiConfidence: $checkedConvert(
          'aiConfidence',
          (v) => (v as num?)?.toDouble(),
        ),
        deleted: $checkedConvert('deleted', (v) => v as bool),
        deletedDate: $checkedConvert(
          'deletedDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        reportedBy: $checkedConvert(
          'reportedBy',
          (v) => UserDTO.fromJson(v as Map<String, dynamic>),
        ),
        location: $checkedConvert(
          'location',
          (v) => LocationDTO.fromJson(v as Map<String, dynamic>),
        ),
        ward: $checkedConvert(
          'ward',
          (v) => WardDTO.fromJson(v as Map<String, dynamic>),
        ),
        assignedDepartment: $checkedConvert(
          'assignedDepartment',
          (v) => v == null
              ? null
              : DepartmentDTO.fromJson(v as Map<String, dynamic>),
        ),
        duplicateTicket: $checkedConvert(
          'duplicateTicket',
          (v) =>
              v == null ? null : TicketDTO.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$TicketDTOToJson(TicketDTO instance) => <String, dynamic>{
  'id': ?instance.id,
  'title': instance.title,
  'description': ?instance.description,
  'status': _$TicketDTOStatusEnumEnumMap[instance.status]!,
  'priority': _$TicketDTOPriorityEnumEnumMap[instance.priority]!,
  'visibility': _$TicketDTOVisibilityEnumEnumMap[instance.visibility]!,
  'category': _$TicketDTOCategoryEnumEnumMap[instance.category]!,
  'createdDate': instance.createdDate.toIso8601String(),
  'updatedDate': ?instance.updatedDate?.toIso8601String(),
  'expectedResolutionDate': ?instance.expectedResolutionDate?.toIso8601String(),
  'resolvedDate': ?instance.resolvedDate?.toIso8601String(),
  'aiSummary': ?instance.aiSummary,
  'aiDuplicate': ?instance.aiDuplicate,
  'duplicateScore': ?instance.duplicateScore,
  'aiConfidence': ?instance.aiConfidence,
  'deleted': instance.deleted,
  'deletedDate': ?instance.deletedDate?.toIso8601String(),
  'reportedBy': instance.reportedBy.toJson(),
  'location': instance.location.toJson(),
  'ward': instance.ward.toJson(),
  'assignedDepartment': ?instance.assignedDepartment?.toJson(),
  'duplicateTicket': ?instance.duplicateTicket?.toJson(),
};

const _$TicketDTOStatusEnumEnumMap = {
  TicketDTOStatusEnum.OPEN: 'OPEN',
  TicketDTOStatusEnum.UNDER_REVIEW: 'UNDER_REVIEW',
  TicketDTOStatusEnum.APPROVED: 'APPROVED',
  TicketDTOStatusEnum.ASSIGNED: 'ASSIGNED',
  TicketDTOStatusEnum.IN_PROGRESS: 'IN_PROGRESS',
  TicketDTOStatusEnum.RESOLVED: 'RESOLVED',
  TicketDTOStatusEnum.REJECTED: 'REJECTED',
  TicketDTOStatusEnum.CLOSED: 'CLOSED',
};

const _$TicketDTOPriorityEnumEnumMap = {
  TicketDTOPriorityEnum.LOW: 'LOW',
  TicketDTOPriorityEnum.MEDIUM: 'MEDIUM',
  TicketDTOPriorityEnum.HIGH: 'HIGH',
  TicketDTOPriorityEnum.URGENT: 'URGENT',
};

const _$TicketDTOVisibilityEnumEnumMap = {
  TicketDTOVisibilityEnum.PUBLIC: 'PUBLIC',
  TicketDTOVisibilityEnum.PRIVATE: 'PRIVATE',
};

const _$TicketDTOCategoryEnumEnumMap = {
  TicketDTOCategoryEnum.ROAD_DAMAGE: 'ROAD_DAMAGE',
  TicketDTOCategoryEnum.WATER_SUPPLY: 'WATER_SUPPLY',
  TicketDTOCategoryEnum.STREET_LIGHT: 'STREET_LIGHT',
  TicketDTOCategoryEnum.DRAINAGE: 'DRAINAGE',
  TicketDTOCategoryEnum.GARBAGE: 'GARBAGE',
  TicketDTOCategoryEnum.ELECTRICITY: 'ELECTRICITY',
  TicketDTOCategoryEnum.TREE: 'TREE',
  TicketDTOCategoryEnum.HEALTH_AND_SANITATION: 'HEALTH_AND_SANITATION',
  TicketDTOCategoryEnum.PUBLIC_INFRASTRUCTURE: 'PUBLIC_INFRASTRUCTURE',
  TicketDTOCategoryEnum.OTHER: 'OTHER',
};
