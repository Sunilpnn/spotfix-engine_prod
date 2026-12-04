// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_ledger_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$BudgetLedgerDTOCWProxy {
  BudgetLedgerDTO id(int? id);

  BudgetLedgerDTO fundSource(BudgetLedgerDTOFundSourceEnum fundSource);

  BudgetLedgerDTO sanctionOrderNumber(String sanctionOrderNumber);

  BudgetLedgerDTO allocatedAmount(num allocatedAmount);

  BudgetLedgerDTO disbursedAmount(num? disbursedAmount);

  BudgetLedgerDTO transactionDate(DateTime transactionDate);

  BudgetLedgerDTO contractorName(String? contractorName);

  BudgetLedgerDTO contractorPanOrGstin(String? contractorPanOrGstin);

  BudgetLedgerDTO invoiceUrl(String? invoiceUrl);

  BudgetLedgerDTO workPlan(WorkPlanDTO workPlan);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `BudgetLedgerDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// BudgetLedgerDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  BudgetLedgerDTO call({
    int? id,
    BudgetLedgerDTOFundSourceEnum fundSource,
    String sanctionOrderNumber,
    num allocatedAmount,
    num? disbursedAmount,
    DateTime transactionDate,
    String? contractorName,
    String? contractorPanOrGstin,
    String? invoiceUrl,
    WorkPlanDTO workPlan,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfBudgetLedgerDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfBudgetLedgerDTO.copyWith.fieldName(...)`
class _$BudgetLedgerDTOCWProxyImpl implements _$BudgetLedgerDTOCWProxy {
  const _$BudgetLedgerDTOCWProxyImpl(this._value);

  final BudgetLedgerDTO _value;

  @override
  BudgetLedgerDTO id(int? id) => this(id: id);

  @override
  BudgetLedgerDTO fundSource(BudgetLedgerDTOFundSourceEnum fundSource) =>
      this(fundSource: fundSource);

  @override
  BudgetLedgerDTO sanctionOrderNumber(String sanctionOrderNumber) =>
      this(sanctionOrderNumber: sanctionOrderNumber);

  @override
  BudgetLedgerDTO allocatedAmount(num allocatedAmount) =>
      this(allocatedAmount: allocatedAmount);

  @override
  BudgetLedgerDTO disbursedAmount(num? disbursedAmount) =>
      this(disbursedAmount: disbursedAmount);

  @override
  BudgetLedgerDTO transactionDate(DateTime transactionDate) =>
      this(transactionDate: transactionDate);

  @override
  BudgetLedgerDTO contractorName(String? contractorName) =>
      this(contractorName: contractorName);

  @override
  BudgetLedgerDTO contractorPanOrGstin(String? contractorPanOrGstin) =>
      this(contractorPanOrGstin: contractorPanOrGstin);

  @override
  BudgetLedgerDTO invoiceUrl(String? invoiceUrl) =>
      this(invoiceUrl: invoiceUrl);

  @override
  BudgetLedgerDTO workPlan(WorkPlanDTO workPlan) => this(workPlan: workPlan);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `BudgetLedgerDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// BudgetLedgerDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  BudgetLedgerDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? fundSource = const $CopyWithPlaceholder(),
    Object? sanctionOrderNumber = const $CopyWithPlaceholder(),
    Object? allocatedAmount = const $CopyWithPlaceholder(),
    Object? disbursedAmount = const $CopyWithPlaceholder(),
    Object? transactionDate = const $CopyWithPlaceholder(),
    Object? contractorName = const $CopyWithPlaceholder(),
    Object? contractorPanOrGstin = const $CopyWithPlaceholder(),
    Object? invoiceUrl = const $CopyWithPlaceholder(),
    Object? workPlan = const $CopyWithPlaceholder(),
  }) {
    return BudgetLedgerDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      fundSource: fundSource == const $CopyWithPlaceholder()
          ? _value.fundSource
          // ignore: cast_nullable_to_non_nullable
          : fundSource as BudgetLedgerDTOFundSourceEnum,
      sanctionOrderNumber: sanctionOrderNumber == const $CopyWithPlaceholder()
          ? _value.sanctionOrderNumber
          // ignore: cast_nullable_to_non_nullable
          : sanctionOrderNumber as String,
      allocatedAmount: allocatedAmount == const $CopyWithPlaceholder()
          ? _value.allocatedAmount
          // ignore: cast_nullable_to_non_nullable
          : allocatedAmount as num,
      disbursedAmount: disbursedAmount == const $CopyWithPlaceholder()
          ? _value.disbursedAmount
          // ignore: cast_nullable_to_non_nullable
          : disbursedAmount as num?,
      transactionDate: transactionDate == const $CopyWithPlaceholder()
          ? _value.transactionDate
          // ignore: cast_nullable_to_non_nullable
          : transactionDate as DateTime,
      contractorName: contractorName == const $CopyWithPlaceholder()
          ? _value.contractorName
          // ignore: cast_nullable_to_non_nullable
          : contractorName as String?,
      contractorPanOrGstin: contractorPanOrGstin == const $CopyWithPlaceholder()
          ? _value.contractorPanOrGstin
          // ignore: cast_nullable_to_non_nullable
          : contractorPanOrGstin as String?,
      invoiceUrl: invoiceUrl == const $CopyWithPlaceholder()
          ? _value.invoiceUrl
          // ignore: cast_nullable_to_non_nullable
          : invoiceUrl as String?,
      workPlan: workPlan == const $CopyWithPlaceholder()
          ? _value.workPlan
          // ignore: cast_nullable_to_non_nullable
          : workPlan as WorkPlanDTO,
    );
  }
}

extension $BudgetLedgerDTOCopyWith on BudgetLedgerDTO {
  /// Returns a callable class that can be used as follows: `instanceOfBudgetLedgerDTO.copyWith(...)` or like so:`instanceOfBudgetLedgerDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$BudgetLedgerDTOCWProxy get copyWith => _$BudgetLedgerDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BudgetLedgerDTO _$BudgetLedgerDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BudgetLedgerDTO', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'fundSource',
          'sanctionOrderNumber',
          'allocatedAmount',
          'transactionDate',
          'workPlan',
        ],
      );
      final val = BudgetLedgerDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        fundSource: $checkedConvert(
          'fundSource',
          (v) => $enumDecode(_$BudgetLedgerDTOFundSourceEnumEnumMap, v),
        ),
        sanctionOrderNumber: $checkedConvert(
          'sanctionOrderNumber',
          (v) => v as String,
        ),
        allocatedAmount: $checkedConvert('allocatedAmount', (v) => v as num),
        disbursedAmount: $checkedConvert('disbursedAmount', (v) => v as num?),
        transactionDate: $checkedConvert(
          'transactionDate',
          (v) => DateTime.parse(v as String),
        ),
        contractorName: $checkedConvert('contractorName', (v) => v as String?),
        contractorPanOrGstin: $checkedConvert(
          'contractorPanOrGstin',
          (v) => v as String?,
        ),
        invoiceUrl: $checkedConvert('invoiceUrl', (v) => v as String?),
        workPlan: $checkedConvert(
          'workPlan',
          (v) => WorkPlanDTO.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BudgetLedgerDTOToJson(
  BudgetLedgerDTO instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'fundSource': _$BudgetLedgerDTOFundSourceEnumEnumMap[instance.fundSource]!,
  'sanctionOrderNumber': instance.sanctionOrderNumber,
  'allocatedAmount': instance.allocatedAmount,
  'disbursedAmount': ?instance.disbursedAmount,
  'transactionDate': instance.transactionDate.toIso8601String(),
  'contractorName': ?instance.contractorName,
  'contractorPanOrGstin': ?instance.contractorPanOrGstin,
  'invoiceUrl': ?instance.invoiceUrl,
  'workPlan': instance.workPlan.toJson(),
};

const _$BudgetLedgerDTOFundSourceEnumEnumMap = {
  BudgetLedgerDTOFundSourceEnum.PANCHAYAT_OWN_FUND: 'PANCHAYAT_OWN_FUND',
  BudgetLedgerDTOFundSourceEnum.STATE_PLAN_FUND: 'STATE_PLAN_FUND',
  BudgetLedgerDTOFundSourceEnum.CFC_GRANT: 'CFC_GRANT',
  BudgetLedgerDTOFundSourceEnum.WARD_DEVELOPMENT_FUND: 'WARD_DEVELOPMENT_FUND',
  BudgetLedgerDTOFundSourceEnum.CSR_OR_PUBLIC_CONTRIBUTION:
      'CSR_OR_PUBLIC_CONTRIBUTION',
};
