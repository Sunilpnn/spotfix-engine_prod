// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_ledger_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BudgetLedgerDTOFundSourceEnum
    _$budgetLedgerDTOFundSourceEnum_PANCHAYAT_OWN_FUND =
    const BudgetLedgerDTOFundSourceEnum._('PANCHAYAT_OWN_FUND');
const BudgetLedgerDTOFundSourceEnum
    _$budgetLedgerDTOFundSourceEnum_STATE_PLAN_FUND =
    const BudgetLedgerDTOFundSourceEnum._('STATE_PLAN_FUND');
const BudgetLedgerDTOFundSourceEnum _$budgetLedgerDTOFundSourceEnum_CFC_GRANT =
    const BudgetLedgerDTOFundSourceEnum._('CFC_GRANT');
const BudgetLedgerDTOFundSourceEnum
    _$budgetLedgerDTOFundSourceEnum_WARD_DEVELOPMENT_FUND =
    const BudgetLedgerDTOFundSourceEnum._('WARD_DEVELOPMENT_FUND');
const BudgetLedgerDTOFundSourceEnum
    _$budgetLedgerDTOFundSourceEnum_CSR_OR_PUBLIC_CONTRIBUTION =
    const BudgetLedgerDTOFundSourceEnum._('CSR_OR_PUBLIC_CONTRIBUTION');

BudgetLedgerDTOFundSourceEnum _$budgetLedgerDTOFundSourceEnumValueOf(
    String name) {
  switch (name) {
    case 'PANCHAYAT_OWN_FUND':
      return _$budgetLedgerDTOFundSourceEnum_PANCHAYAT_OWN_FUND;
    case 'STATE_PLAN_FUND':
      return _$budgetLedgerDTOFundSourceEnum_STATE_PLAN_FUND;
    case 'CFC_GRANT':
      return _$budgetLedgerDTOFundSourceEnum_CFC_GRANT;
    case 'WARD_DEVELOPMENT_FUND':
      return _$budgetLedgerDTOFundSourceEnum_WARD_DEVELOPMENT_FUND;
    case 'CSR_OR_PUBLIC_CONTRIBUTION':
      return _$budgetLedgerDTOFundSourceEnum_CSR_OR_PUBLIC_CONTRIBUTION;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BudgetLedgerDTOFundSourceEnum>
    _$budgetLedgerDTOFundSourceEnumValues = BuiltSet<
        BudgetLedgerDTOFundSourceEnum>(const <BudgetLedgerDTOFundSourceEnum>[
  _$budgetLedgerDTOFundSourceEnum_PANCHAYAT_OWN_FUND,
  _$budgetLedgerDTOFundSourceEnum_STATE_PLAN_FUND,
  _$budgetLedgerDTOFundSourceEnum_CFC_GRANT,
  _$budgetLedgerDTOFundSourceEnum_WARD_DEVELOPMENT_FUND,
  _$budgetLedgerDTOFundSourceEnum_CSR_OR_PUBLIC_CONTRIBUTION,
]);

Serializer<BudgetLedgerDTOFundSourceEnum>
    _$budgetLedgerDTOFundSourceEnumSerializer =
    _$BudgetLedgerDTOFundSourceEnumSerializer();

class _$BudgetLedgerDTOFundSourceEnumSerializer
    implements PrimitiveSerializer<BudgetLedgerDTOFundSourceEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PANCHAYAT_OWN_FUND': 'PANCHAYAT_OWN_FUND',
    'STATE_PLAN_FUND': 'STATE_PLAN_FUND',
    'CFC_GRANT': 'CFC_GRANT',
    'WARD_DEVELOPMENT_FUND': 'WARD_DEVELOPMENT_FUND',
    'CSR_OR_PUBLIC_CONTRIBUTION': 'CSR_OR_PUBLIC_CONTRIBUTION',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PANCHAYAT_OWN_FUND': 'PANCHAYAT_OWN_FUND',
    'STATE_PLAN_FUND': 'STATE_PLAN_FUND',
    'CFC_GRANT': 'CFC_GRANT',
    'WARD_DEVELOPMENT_FUND': 'WARD_DEVELOPMENT_FUND',
    'CSR_OR_PUBLIC_CONTRIBUTION': 'CSR_OR_PUBLIC_CONTRIBUTION',
  };

  @override
  final Iterable<Type> types = const <Type>[BudgetLedgerDTOFundSourceEnum];
  @override
  final String wireName = 'BudgetLedgerDTOFundSourceEnum';

  @override
  Object serialize(
          Serializers serializers, BudgetLedgerDTOFundSourceEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  BudgetLedgerDTOFundSourceEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      BudgetLedgerDTOFundSourceEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$BudgetLedgerDTO extends BudgetLedgerDTO {
  @override
  final int? id;
  @override
  final BudgetLedgerDTOFundSourceEnum fundSource;
  @override
  final String sanctionOrderNumber;
  @override
  final num allocatedAmount;
  @override
  final num? disbursedAmount;
  @override
  final DateTime transactionDate;
  @override
  final String? contractorName;
  @override
  final String? contractorPanOrGstin;
  @override
  final String? invoiceUrl;
  @override
  final WorkPlanDTO workPlan;

  factory _$BudgetLedgerDTO([void Function(BudgetLedgerDTOBuilder)? updates]) =>
      (BudgetLedgerDTOBuilder()..update(updates))._build();

  _$BudgetLedgerDTO._(
      {this.id,
      required this.fundSource,
      required this.sanctionOrderNumber,
      required this.allocatedAmount,
      this.disbursedAmount,
      required this.transactionDate,
      this.contractorName,
      this.contractorPanOrGstin,
      this.invoiceUrl,
      required this.workPlan})
      : super._();
  @override
  BudgetLedgerDTO rebuild(void Function(BudgetLedgerDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetLedgerDTOBuilder toBuilder() => BudgetLedgerDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetLedgerDTO &&
        id == other.id &&
        fundSource == other.fundSource &&
        sanctionOrderNumber == other.sanctionOrderNumber &&
        allocatedAmount == other.allocatedAmount &&
        disbursedAmount == other.disbursedAmount &&
        transactionDate == other.transactionDate &&
        contractorName == other.contractorName &&
        contractorPanOrGstin == other.contractorPanOrGstin &&
        invoiceUrl == other.invoiceUrl &&
        workPlan == other.workPlan;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, fundSource.hashCode);
    _$hash = $jc(_$hash, sanctionOrderNumber.hashCode);
    _$hash = $jc(_$hash, allocatedAmount.hashCode);
    _$hash = $jc(_$hash, disbursedAmount.hashCode);
    _$hash = $jc(_$hash, transactionDate.hashCode);
    _$hash = $jc(_$hash, contractorName.hashCode);
    _$hash = $jc(_$hash, contractorPanOrGstin.hashCode);
    _$hash = $jc(_$hash, invoiceUrl.hashCode);
    _$hash = $jc(_$hash, workPlan.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BudgetLedgerDTO')
          ..add('id', id)
          ..add('fundSource', fundSource)
          ..add('sanctionOrderNumber', sanctionOrderNumber)
          ..add('allocatedAmount', allocatedAmount)
          ..add('disbursedAmount', disbursedAmount)
          ..add('transactionDate', transactionDate)
          ..add('contractorName', contractorName)
          ..add('contractorPanOrGstin', contractorPanOrGstin)
          ..add('invoiceUrl', invoiceUrl)
          ..add('workPlan', workPlan))
        .toString();
  }
}

class BudgetLedgerDTOBuilder
    implements Builder<BudgetLedgerDTO, BudgetLedgerDTOBuilder> {
  _$BudgetLedgerDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  BudgetLedgerDTOFundSourceEnum? _fundSource;
  BudgetLedgerDTOFundSourceEnum? get fundSource => _$this._fundSource;
  set fundSource(BudgetLedgerDTOFundSourceEnum? fundSource) =>
      _$this._fundSource = fundSource;

  String? _sanctionOrderNumber;
  String? get sanctionOrderNumber => _$this._sanctionOrderNumber;
  set sanctionOrderNumber(String? sanctionOrderNumber) =>
      _$this._sanctionOrderNumber = sanctionOrderNumber;

  num? _allocatedAmount;
  num? get allocatedAmount => _$this._allocatedAmount;
  set allocatedAmount(num? allocatedAmount) =>
      _$this._allocatedAmount = allocatedAmount;

  num? _disbursedAmount;
  num? get disbursedAmount => _$this._disbursedAmount;
  set disbursedAmount(num? disbursedAmount) =>
      _$this._disbursedAmount = disbursedAmount;

  DateTime? _transactionDate;
  DateTime? get transactionDate => _$this._transactionDate;
  set transactionDate(DateTime? transactionDate) =>
      _$this._transactionDate = transactionDate;

  String? _contractorName;
  String? get contractorName => _$this._contractorName;
  set contractorName(String? contractorName) =>
      _$this._contractorName = contractorName;

  String? _contractorPanOrGstin;
  String? get contractorPanOrGstin => _$this._contractorPanOrGstin;
  set contractorPanOrGstin(String? contractorPanOrGstin) =>
      _$this._contractorPanOrGstin = contractorPanOrGstin;

  String? _invoiceUrl;
  String? get invoiceUrl => _$this._invoiceUrl;
  set invoiceUrl(String? invoiceUrl) => _$this._invoiceUrl = invoiceUrl;

  WorkPlanDTOBuilder? _workPlan;
  WorkPlanDTOBuilder get workPlan => _$this._workPlan ??= WorkPlanDTOBuilder();
  set workPlan(WorkPlanDTOBuilder? workPlan) => _$this._workPlan = workPlan;

  BudgetLedgerDTOBuilder() {
    BudgetLedgerDTO._defaults(this);
  }

  BudgetLedgerDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _fundSource = $v.fundSource;
      _sanctionOrderNumber = $v.sanctionOrderNumber;
      _allocatedAmount = $v.allocatedAmount;
      _disbursedAmount = $v.disbursedAmount;
      _transactionDate = $v.transactionDate;
      _contractorName = $v.contractorName;
      _contractorPanOrGstin = $v.contractorPanOrGstin;
      _invoiceUrl = $v.invoiceUrl;
      _workPlan = $v.workPlan.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetLedgerDTO other) {
    _$v = other as _$BudgetLedgerDTO;
  }

  @override
  void update(void Function(BudgetLedgerDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetLedgerDTO build() => _build();

  _$BudgetLedgerDTO _build() {
    _$BudgetLedgerDTO _$result;
    try {
      _$result = _$v ??
          _$BudgetLedgerDTO._(
            id: id,
            fundSource: BuiltValueNullFieldError.checkNotNull(
                fundSource, r'BudgetLedgerDTO', 'fundSource'),
            sanctionOrderNumber: BuiltValueNullFieldError.checkNotNull(
                sanctionOrderNumber, r'BudgetLedgerDTO', 'sanctionOrderNumber'),
            allocatedAmount: BuiltValueNullFieldError.checkNotNull(
                allocatedAmount, r'BudgetLedgerDTO', 'allocatedAmount'),
            disbursedAmount: disbursedAmount,
            transactionDate: BuiltValueNullFieldError.checkNotNull(
                transactionDate, r'BudgetLedgerDTO', 'transactionDate'),
            contractorName: contractorName,
            contractorPanOrGstin: contractorPanOrGstin,
            invoiceUrl: invoiceUrl,
            workPlan: workPlan.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'workPlan';
        workPlan.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BudgetLedgerDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
