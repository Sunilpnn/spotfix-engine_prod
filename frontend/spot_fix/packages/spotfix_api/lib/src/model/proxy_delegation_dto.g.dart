// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'proxy_delegation_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ProxyDelegationDTOCWProxy {
  ProxyDelegationDTO id(int? id);

  ProxyDelegationDTO scope(ProxyDelegationDTOScopeEnum scope);

  ProxyDelegationDTO category(ProxyDelegationDTOCategoryEnum? category);

  ProxyDelegationDTO delegatedDate(DateTime delegatedDate);

  ProxyDelegationDTO expiryDate(DateTime? expiryDate);

  ProxyDelegationDTO active(bool active);

  ProxyDelegationDTO ward(WardDTO ward);

  ProxyDelegationDTO delegator(UserDTO delegator);

  ProxyDelegationDTO delegatee(UserDTO delegatee);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ProxyDelegationDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ProxyDelegationDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  ProxyDelegationDTO call({
    int? id,
    ProxyDelegationDTOScopeEnum scope,
    ProxyDelegationDTOCategoryEnum? category,
    DateTime delegatedDate,
    DateTime? expiryDate,
    bool active,
    WardDTO ward,
    UserDTO delegator,
    UserDTO delegatee,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfProxyDelegationDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfProxyDelegationDTO.copyWith.fieldName(...)`
class _$ProxyDelegationDTOCWProxyImpl implements _$ProxyDelegationDTOCWProxy {
  const _$ProxyDelegationDTOCWProxyImpl(this._value);

  final ProxyDelegationDTO _value;

  @override
  ProxyDelegationDTO id(int? id) => this(id: id);

  @override
  ProxyDelegationDTO scope(ProxyDelegationDTOScopeEnum scope) =>
      this(scope: scope);

  @override
  ProxyDelegationDTO category(ProxyDelegationDTOCategoryEnum? category) =>
      this(category: category);

  @override
  ProxyDelegationDTO delegatedDate(DateTime delegatedDate) =>
      this(delegatedDate: delegatedDate);

  @override
  ProxyDelegationDTO expiryDate(DateTime? expiryDate) =>
      this(expiryDate: expiryDate);

  @override
  ProxyDelegationDTO active(bool active) => this(active: active);

  @override
  ProxyDelegationDTO ward(WardDTO ward) => this(ward: ward);

  @override
  ProxyDelegationDTO delegator(UserDTO delegator) => this(delegator: delegator);

  @override
  ProxyDelegationDTO delegatee(UserDTO delegatee) => this(delegatee: delegatee);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ProxyDelegationDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ProxyDelegationDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  ProxyDelegationDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? scope = const $CopyWithPlaceholder(),
    Object? category = const $CopyWithPlaceholder(),
    Object? delegatedDate = const $CopyWithPlaceholder(),
    Object? expiryDate = const $CopyWithPlaceholder(),
    Object? active = const $CopyWithPlaceholder(),
    Object? ward = const $CopyWithPlaceholder(),
    Object? delegator = const $CopyWithPlaceholder(),
    Object? delegatee = const $CopyWithPlaceholder(),
  }) {
    return ProxyDelegationDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      scope: scope == const $CopyWithPlaceholder()
          ? _value.scope
          // ignore: cast_nullable_to_non_nullable
          : scope as ProxyDelegationDTOScopeEnum,
      category: category == const $CopyWithPlaceholder()
          ? _value.category
          // ignore: cast_nullable_to_non_nullable
          : category as ProxyDelegationDTOCategoryEnum?,
      delegatedDate: delegatedDate == const $CopyWithPlaceholder()
          ? _value.delegatedDate
          // ignore: cast_nullable_to_non_nullable
          : delegatedDate as DateTime,
      expiryDate: expiryDate == const $CopyWithPlaceholder()
          ? _value.expiryDate
          // ignore: cast_nullable_to_non_nullable
          : expiryDate as DateTime?,
      active: active == const $CopyWithPlaceholder()
          ? _value.active
          // ignore: cast_nullable_to_non_nullable
          : active as bool,
      ward: ward == const $CopyWithPlaceholder()
          ? _value.ward
          // ignore: cast_nullable_to_non_nullable
          : ward as WardDTO,
      delegator: delegator == const $CopyWithPlaceholder()
          ? _value.delegator
          // ignore: cast_nullable_to_non_nullable
          : delegator as UserDTO,
      delegatee: delegatee == const $CopyWithPlaceholder()
          ? _value.delegatee
          // ignore: cast_nullable_to_non_nullable
          : delegatee as UserDTO,
    );
  }
}

extension $ProxyDelegationDTOCopyWith on ProxyDelegationDTO {
  /// Returns a callable class that can be used as follows: `instanceOfProxyDelegationDTO.copyWith(...)` or like so:`instanceOfProxyDelegationDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ProxyDelegationDTOCWProxy get copyWith =>
      _$ProxyDelegationDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProxyDelegationDTO _$ProxyDelegationDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ProxyDelegationDTO', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'scope',
          'delegatedDate',
          'active',
          'ward',
          'delegator',
          'delegatee',
        ],
      );
      final val = ProxyDelegationDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        scope: $checkedConvert(
          'scope',
          (v) => $enumDecode(_$ProxyDelegationDTOScopeEnumEnumMap, v),
        ),
        category: $checkedConvert(
          'category',
          (v) =>
              $enumDecodeNullable(_$ProxyDelegationDTOCategoryEnumEnumMap, v),
        ),
        delegatedDate: $checkedConvert(
          'delegatedDate',
          (v) => DateTime.parse(v as String),
        ),
        expiryDate: $checkedConvert(
          'expiryDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        active: $checkedConvert('active', (v) => v as bool),
        ward: $checkedConvert(
          'ward',
          (v) => WardDTO.fromJson(v as Map<String, dynamic>),
        ),
        delegator: $checkedConvert(
          'delegator',
          (v) => UserDTO.fromJson(v as Map<String, dynamic>),
        ),
        delegatee: $checkedConvert(
          'delegatee',
          (v) => UserDTO.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ProxyDelegationDTOToJson(ProxyDelegationDTO instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'scope': _$ProxyDelegationDTOScopeEnumEnumMap[instance.scope]!,
      'category': ?_$ProxyDelegationDTOCategoryEnumEnumMap[instance.category],
      'delegatedDate': instance.delegatedDate.toIso8601String(),
      'expiryDate': ?instance.expiryDate?.toIso8601String(),
      'active': instance.active,
      'ward': instance.ward.toJson(),
      'delegator': instance.delegator.toJson(),
      'delegatee': instance.delegatee.toJson(),
    };

const _$ProxyDelegationDTOScopeEnumEnumMap = {
  ProxyDelegationDTOScopeEnum.ALL: 'ALL',
  ProxyDelegationDTOScopeEnum.CATEGORY_SPECIFIC: 'CATEGORY_SPECIFIC',
};

const _$ProxyDelegationDTOCategoryEnumEnumMap = {
  ProxyDelegationDTOCategoryEnum.ROAD_DAMAGE: 'ROAD_DAMAGE',
  ProxyDelegationDTOCategoryEnum.WATER_SUPPLY: 'WATER_SUPPLY',
  ProxyDelegationDTOCategoryEnum.STREET_LIGHT: 'STREET_LIGHT',
  ProxyDelegationDTOCategoryEnum.DRAINAGE: 'DRAINAGE',
  ProxyDelegationDTOCategoryEnum.GARBAGE: 'GARBAGE',
  ProxyDelegationDTOCategoryEnum.ELECTRICITY: 'ELECTRICITY',
  ProxyDelegationDTOCategoryEnum.TREE: 'TREE',
  ProxyDelegationDTOCategoryEnum.HEALTH_AND_SANITATION: 'HEALTH_AND_SANITATION',
  ProxyDelegationDTOCategoryEnum.PUBLIC_INFRASTRUCTURE: 'PUBLIC_INFRASTRUCTURE',
  ProxyDelegationDTOCategoryEnum.OTHER: 'OTHER',
};
