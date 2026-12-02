// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_proposal_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WardProposalDTOCWProxy {
  WardProposalDTO id(int? id);

  WardProposalDTO title(String title);

  WardProposalDTO description(String? description);

  WardProposalDTO category(WardProposalDTOCategoryEnum category);

  WardProposalDTO estimatedCost(num? estimatedCost);

  WardProposalDTO status(WardProposalDTOStatusEnum status);

  WardProposalDTO wardSabhaEligible(bool wardSabhaEligible);

  WardProposalDTO supportCount(int supportCount);

  WardProposalDTO createdDate(DateTime createdDate);

  WardProposalDTO deadline(DateTime? deadline);

  WardProposalDTO ward(WardDTO ward);

  WardProposalDTO proposer(UserDTO proposer);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WardProposalDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WardProposalDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WardProposalDTO call({
    int? id,
    String title,
    String? description,
    WardProposalDTOCategoryEnum category,
    num? estimatedCost,
    WardProposalDTOStatusEnum status,
    bool wardSabhaEligible,
    int supportCount,
    DateTime createdDate,
    DateTime? deadline,
    WardDTO ward,
    UserDTO proposer,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfWardProposalDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfWardProposalDTO.copyWith.fieldName(...)`
class _$WardProposalDTOCWProxyImpl implements _$WardProposalDTOCWProxy {
  const _$WardProposalDTOCWProxyImpl(this._value);

  final WardProposalDTO _value;

  @override
  WardProposalDTO id(int? id) => this(id: id);

  @override
  WardProposalDTO title(String title) => this(title: title);

  @override
  WardProposalDTO description(String? description) =>
      this(description: description);

  @override
  WardProposalDTO category(WardProposalDTOCategoryEnum category) =>
      this(category: category);

  @override
  WardProposalDTO estimatedCost(num? estimatedCost) =>
      this(estimatedCost: estimatedCost);

  @override
  WardProposalDTO status(WardProposalDTOStatusEnum status) =>
      this(status: status);

  @override
  WardProposalDTO wardSabhaEligible(bool wardSabhaEligible) =>
      this(wardSabhaEligible: wardSabhaEligible);

  @override
  WardProposalDTO supportCount(int supportCount) =>
      this(supportCount: supportCount);

  @override
  WardProposalDTO createdDate(DateTime createdDate) =>
      this(createdDate: createdDate);

  @override
  WardProposalDTO deadline(DateTime? deadline) => this(deadline: deadline);

  @override
  WardProposalDTO ward(WardDTO ward) => this(ward: ward);

  @override
  WardProposalDTO proposer(UserDTO proposer) => this(proposer: proposer);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WardProposalDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WardProposalDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WardProposalDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? description = const $CopyWithPlaceholder(),
    Object? category = const $CopyWithPlaceholder(),
    Object? estimatedCost = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? wardSabhaEligible = const $CopyWithPlaceholder(),
    Object? supportCount = const $CopyWithPlaceholder(),
    Object? createdDate = const $CopyWithPlaceholder(),
    Object? deadline = const $CopyWithPlaceholder(),
    Object? ward = const $CopyWithPlaceholder(),
    Object? proposer = const $CopyWithPlaceholder(),
  }) {
    return WardProposalDTO(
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
      category: category == const $CopyWithPlaceholder()
          ? _value.category
          // ignore: cast_nullable_to_non_nullable
          : category as WardProposalDTOCategoryEnum,
      estimatedCost: estimatedCost == const $CopyWithPlaceholder()
          ? _value.estimatedCost
          // ignore: cast_nullable_to_non_nullable
          : estimatedCost as num?,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as WardProposalDTOStatusEnum,
      wardSabhaEligible: wardSabhaEligible == const $CopyWithPlaceholder()
          ? _value.wardSabhaEligible
          // ignore: cast_nullable_to_non_nullable
          : wardSabhaEligible as bool,
      supportCount: supportCount == const $CopyWithPlaceholder()
          ? _value.supportCount
          // ignore: cast_nullable_to_non_nullable
          : supportCount as int,
      createdDate: createdDate == const $CopyWithPlaceholder()
          ? _value.createdDate
          // ignore: cast_nullable_to_non_nullable
          : createdDate as DateTime,
      deadline: deadline == const $CopyWithPlaceholder()
          ? _value.deadline
          // ignore: cast_nullable_to_non_nullable
          : deadline as DateTime?,
      ward: ward == const $CopyWithPlaceholder()
          ? _value.ward
          // ignore: cast_nullable_to_non_nullable
          : ward as WardDTO,
      proposer: proposer == const $CopyWithPlaceholder()
          ? _value.proposer
          // ignore: cast_nullable_to_non_nullable
          : proposer as UserDTO,
    );
  }
}

extension $WardProposalDTOCopyWith on WardProposalDTO {
  /// Returns a callable class that can be used as follows: `instanceOfWardProposalDTO.copyWith(...)` or like so:`instanceOfWardProposalDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WardProposalDTOCWProxy get copyWith => _$WardProposalDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WardProposalDTO _$WardProposalDTOFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WardProposalDTO', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'title',
      'category',
      'status',
      'wardSabhaEligible',
      'supportCount',
      'createdDate',
      'ward',
      'proposer',
    ],
  );
  final val = WardProposalDTO(
    id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
    title: $checkedConvert('title', (v) => v as String),
    description: $checkedConvert('description', (v) => v as String?),
    category: $checkedConvert(
      'category',
      (v) => $enumDecode(_$WardProposalDTOCategoryEnumEnumMap, v),
    ),
    estimatedCost: $checkedConvert('estimatedCost', (v) => v as num?),
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(_$WardProposalDTOStatusEnumEnumMap, v),
    ),
    wardSabhaEligible: $checkedConvert('wardSabhaEligible', (v) => v as bool),
    supportCount: $checkedConvert('supportCount', (v) => (v as num).toInt()),
    createdDate: $checkedConvert(
      'createdDate',
      (v) => DateTime.parse(v as String),
    ),
    deadline: $checkedConvert(
      'deadline',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    ward: $checkedConvert(
      'ward',
      (v) => WardDTO.fromJson(v as Map<String, dynamic>),
    ),
    proposer: $checkedConvert(
      'proposer',
      (v) => UserDTO.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$WardProposalDTOToJson(WardProposalDTO instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'title': instance.title,
      'description': ?instance.description,
      'category': _$WardProposalDTOCategoryEnumEnumMap[instance.category]!,
      'estimatedCost': ?instance.estimatedCost,
      'status': _$WardProposalDTOStatusEnumEnumMap[instance.status]!,
      'wardSabhaEligible': instance.wardSabhaEligible,
      'supportCount': instance.supportCount,
      'createdDate': instance.createdDate.toIso8601String(),
      'deadline': ?instance.deadline?.toIso8601String(),
      'ward': instance.ward.toJson(),
      'proposer': instance.proposer.toJson(),
    };

const _$WardProposalDTOCategoryEnumEnumMap = {
  WardProposalDTOCategoryEnum.ROAD_DAMAGE: 'ROAD_DAMAGE',
  WardProposalDTOCategoryEnum.WATER_SUPPLY: 'WATER_SUPPLY',
  WardProposalDTOCategoryEnum.STREET_LIGHT: 'STREET_LIGHT',
  WardProposalDTOCategoryEnum.DRAINAGE: 'DRAINAGE',
  WardProposalDTOCategoryEnum.GARBAGE: 'GARBAGE',
  WardProposalDTOCategoryEnum.ELECTRICITY: 'ELECTRICITY',
  WardProposalDTOCategoryEnum.TREE: 'TREE',
  WardProposalDTOCategoryEnum.HEALTH_AND_SANITATION: 'HEALTH_AND_SANITATION',
  WardProposalDTOCategoryEnum.PUBLIC_INFRASTRUCTURE: 'PUBLIC_INFRASTRUCTURE',
  WardProposalDTOCategoryEnum.OTHER: 'OTHER',
};

const _$WardProposalDTOStatusEnumEnumMap = {
  WardProposalDTOStatusEnum.DRAFT: 'DRAFT',
  WardProposalDTOStatusEnum.GATHERING_SUPPORT: 'GATHERING_SUPPORT',
  WardProposalDTOStatusEnum.SUBMITTED_TO_WARD_SABHA: 'SUBMITTED_TO_WARD_SABHA',
  WardProposalDTOStatusEnum.AGENDA_APPROVED: 'AGENDA_APPROVED',
  WardProposalDTOStatusEnum.SANCTIONED: 'SANCTIONED',
  WardProposalDTOStatusEnum.REJECTED: 'REJECTED',
  WardProposalDTOStatusEnum.COMPLETED: 'COMPLETED',
};
