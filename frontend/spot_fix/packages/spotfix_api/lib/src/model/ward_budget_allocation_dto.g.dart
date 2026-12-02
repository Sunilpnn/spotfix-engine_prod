// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_budget_allocation_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WardBudgetAllocationDTOCWProxy {
  WardBudgetAllocationDTO id(int? id);

  WardBudgetAllocationDTO financialYear(String financialYear);

  WardBudgetAllocationDTO schemeName(String schemeName);

  WardBudgetAllocationDTO allocatedAmount(num allocatedAmount);

  WardBudgetAllocationDTO expendedAmount(num? expendedAmount);

  WardBudgetAllocationDTO fundSource(
    WardBudgetAllocationDTOFundSourceEnum fundSource,
  );

  WardBudgetAllocationDTO ward(WardDTO ward);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WardBudgetAllocationDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WardBudgetAllocationDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WardBudgetAllocationDTO call({
    int? id,
    String financialYear,
    String schemeName,
    num allocatedAmount,
    num? expendedAmount,
    WardBudgetAllocationDTOFundSourceEnum fundSource,
    WardDTO ward,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfWardBudgetAllocationDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfWardBudgetAllocationDTO.copyWith.fieldName(...)`
class _$WardBudgetAllocationDTOCWProxyImpl
    implements _$WardBudgetAllocationDTOCWProxy {
  const _$WardBudgetAllocationDTOCWProxyImpl(this._value);

  final WardBudgetAllocationDTO _value;

  @override
  WardBudgetAllocationDTO id(int? id) => this(id: id);

  @override
  WardBudgetAllocationDTO financialYear(String financialYear) =>
      this(financialYear: financialYear);

  @override
  WardBudgetAllocationDTO schemeName(String schemeName) =>
      this(schemeName: schemeName);

  @override
  WardBudgetAllocationDTO allocatedAmount(num allocatedAmount) =>
      this(allocatedAmount: allocatedAmount);

  @override
  WardBudgetAllocationDTO expendedAmount(num? expendedAmount) =>
      this(expendedAmount: expendedAmount);

  @override
  WardBudgetAllocationDTO fundSource(
    WardBudgetAllocationDTOFundSourceEnum fundSource,
  ) => this(fundSource: fundSource);

  @override
  WardBudgetAllocationDTO ward(WardDTO ward) => this(ward: ward);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WardBudgetAllocationDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WardBudgetAllocationDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WardBudgetAllocationDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? financialYear = const $CopyWithPlaceholder(),
    Object? schemeName = const $CopyWithPlaceholder(),
    Object? allocatedAmount = const $CopyWithPlaceholder(),
    Object? expendedAmount = const $CopyWithPlaceholder(),
    Object? fundSource = const $CopyWithPlaceholder(),
    Object? ward = const $CopyWithPlaceholder(),
  }) {
    return WardBudgetAllocationDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      financialYear: financialYear == const $CopyWithPlaceholder()
          ? _value.financialYear
          // ignore: cast_nullable_to_non_nullable
          : financialYear as String,
      schemeName: schemeName == const $CopyWithPlaceholder()
          ? _value.schemeName
          // ignore: cast_nullable_to_non_nullable
          : schemeName as String,
      allocatedAmount: allocatedAmount == const $CopyWithPlaceholder()
          ? _value.allocatedAmount
          // ignore: cast_nullable_to_non_nullable
          : allocatedAmount as num,
      expendedAmount: expendedAmount == const $CopyWithPlaceholder()
          ? _value.expendedAmount
          // ignore: cast_nullable_to_non_nullable
          : expendedAmount as num?,
      fundSource: fundSource == const $CopyWithPlaceholder()
          ? _value.fundSource
          // ignore: cast_nullable_to_non_nullable
          : fundSource as WardBudgetAllocationDTOFundSourceEnum,
      ward: ward == const $CopyWithPlaceholder()
          ? _value.ward
          // ignore: cast_nullable_to_non_nullable
          : ward as WardDTO,
    );
  }
}

extension $WardBudgetAllocationDTOCopyWith on WardBudgetAllocationDTO {
  /// Returns a callable class that can be used as follows: `instanceOfWardBudgetAllocationDTO.copyWith(...)` or like so:`instanceOfWardBudgetAllocationDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WardBudgetAllocationDTOCWProxy get copyWith =>
      _$WardBudgetAllocationDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WardBudgetAllocationDTO _$WardBudgetAllocationDTOFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WardBudgetAllocationDTO', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'financialYear',
      'schemeName',
      'allocatedAmount',
      'fundSource',
      'ward',
    ],
  );
  final val = WardBudgetAllocationDTO(
    id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
    financialYear: $checkedConvert('financialYear', (v) => v as String),
    schemeName: $checkedConvert('schemeName', (v) => v as String),
    allocatedAmount: $checkedConvert('allocatedAmount', (v) => v as num),
    expendedAmount: $checkedConvert('expendedAmount', (v) => v as num?),
    fundSource: $checkedConvert(
      'fundSource',
      (v) => $enumDecode(_$WardBudgetAllocationDTOFundSourceEnumEnumMap, v),
    ),
    ward: $checkedConvert(
      'ward',
      (v) => WardDTO.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$WardBudgetAllocationDTOToJson(
  WardBudgetAllocationDTO instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'financialYear': instance.financialYear,
  'schemeName': instance.schemeName,
  'allocatedAmount': instance.allocatedAmount,
  'expendedAmount': ?instance.expendedAmount,
  'fundSource':
      _$WardBudgetAllocationDTOFundSourceEnumEnumMap[instance.fundSource]!,
  'ward': instance.ward.toJson(),
};

const _$WardBudgetAllocationDTOFundSourceEnumEnumMap = {
  WardBudgetAllocationDTOFundSourceEnum.PANCHAYAT_OWN_FUND:
      'PANCHAYAT_OWN_FUND',
  WardBudgetAllocationDTOFundSourceEnum.STATE_PLAN_FUND: 'STATE_PLAN_FUND',
  WardBudgetAllocationDTOFundSourceEnum.CFC_GRANT: 'CFC_GRANT',
  WardBudgetAllocationDTOFundSourceEnum.WARD_DEVELOPMENT_FUND:
      'WARD_DEVELOPMENT_FUND',
  WardBudgetAllocationDTOFundSourceEnum.CSR_OR_PUBLIC_CONTRIBUTION:
      'CSR_OR_PUBLIC_CONTRIBUTION',
};
