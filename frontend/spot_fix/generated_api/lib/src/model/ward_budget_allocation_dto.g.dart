// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_budget_allocation_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const WardBudgetAllocationDTOFundSourceEnum
    _$wardBudgetAllocationDTOFundSourceEnum_PANCHAYAT_OWN_FUND =
    const WardBudgetAllocationDTOFundSourceEnum._('PANCHAYAT_OWN_FUND');
const WardBudgetAllocationDTOFundSourceEnum
    _$wardBudgetAllocationDTOFundSourceEnum_STATE_PLAN_FUND =
    const WardBudgetAllocationDTOFundSourceEnum._('STATE_PLAN_FUND');
const WardBudgetAllocationDTOFundSourceEnum
    _$wardBudgetAllocationDTOFundSourceEnum_CFC_GRANT =
    const WardBudgetAllocationDTOFundSourceEnum._('CFC_GRANT');
const WardBudgetAllocationDTOFundSourceEnum
    _$wardBudgetAllocationDTOFundSourceEnum_WARD_DEVELOPMENT_FUND =
    const WardBudgetAllocationDTOFundSourceEnum._('WARD_DEVELOPMENT_FUND');
const WardBudgetAllocationDTOFundSourceEnum
    _$wardBudgetAllocationDTOFundSourceEnum_CSR_OR_PUBLIC_CONTRIBUTION =
    const WardBudgetAllocationDTOFundSourceEnum._('CSR_OR_PUBLIC_CONTRIBUTION');

WardBudgetAllocationDTOFundSourceEnum
    _$wardBudgetAllocationDTOFundSourceEnumValueOf(String name) {
  switch (name) {
    case 'PANCHAYAT_OWN_FUND':
      return _$wardBudgetAllocationDTOFundSourceEnum_PANCHAYAT_OWN_FUND;
    case 'STATE_PLAN_FUND':
      return _$wardBudgetAllocationDTOFundSourceEnum_STATE_PLAN_FUND;
    case 'CFC_GRANT':
      return _$wardBudgetAllocationDTOFundSourceEnum_CFC_GRANT;
    case 'WARD_DEVELOPMENT_FUND':
      return _$wardBudgetAllocationDTOFundSourceEnum_WARD_DEVELOPMENT_FUND;
    case 'CSR_OR_PUBLIC_CONTRIBUTION':
      return _$wardBudgetAllocationDTOFundSourceEnum_CSR_OR_PUBLIC_CONTRIBUTION;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<WardBudgetAllocationDTOFundSourceEnum>
    _$wardBudgetAllocationDTOFundSourceEnumValues = BuiltSet<
        WardBudgetAllocationDTOFundSourceEnum>(const <WardBudgetAllocationDTOFundSourceEnum>[
  _$wardBudgetAllocationDTOFundSourceEnum_PANCHAYAT_OWN_FUND,
  _$wardBudgetAllocationDTOFundSourceEnum_STATE_PLAN_FUND,
  _$wardBudgetAllocationDTOFundSourceEnum_CFC_GRANT,
  _$wardBudgetAllocationDTOFundSourceEnum_WARD_DEVELOPMENT_FUND,
  _$wardBudgetAllocationDTOFundSourceEnum_CSR_OR_PUBLIC_CONTRIBUTION,
]);

Serializer<WardBudgetAllocationDTOFundSourceEnum>
    _$wardBudgetAllocationDTOFundSourceEnumSerializer =
    _$WardBudgetAllocationDTOFundSourceEnumSerializer();

class _$WardBudgetAllocationDTOFundSourceEnumSerializer
    implements PrimitiveSerializer<WardBudgetAllocationDTOFundSourceEnum> {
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
  final Iterable<Type> types = const <Type>[
    WardBudgetAllocationDTOFundSourceEnum
  ];
  @override
  final String wireName = 'WardBudgetAllocationDTOFundSourceEnum';

  @override
  Object serialize(
          Serializers serializers, WardBudgetAllocationDTOFundSourceEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  WardBudgetAllocationDTOFundSourceEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      WardBudgetAllocationDTOFundSourceEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$WardBudgetAllocationDTO extends WardBudgetAllocationDTO {
  @override
  final int? id;
  @override
  final String financialYear;
  @override
  final String schemeName;
  @override
  final num allocatedAmount;
  @override
  final num? expendedAmount;
  @override
  final WardBudgetAllocationDTOFundSourceEnum fundSource;
  @override
  final WardDTO ward;

  factory _$WardBudgetAllocationDTO(
          [void Function(WardBudgetAllocationDTOBuilder)? updates]) =>
      (WardBudgetAllocationDTOBuilder()..update(updates))._build();

  _$WardBudgetAllocationDTO._(
      {this.id,
      required this.financialYear,
      required this.schemeName,
      required this.allocatedAmount,
      this.expendedAmount,
      required this.fundSource,
      required this.ward})
      : super._();
  @override
  WardBudgetAllocationDTO rebuild(
          void Function(WardBudgetAllocationDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WardBudgetAllocationDTOBuilder toBuilder() =>
      WardBudgetAllocationDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WardBudgetAllocationDTO &&
        id == other.id &&
        financialYear == other.financialYear &&
        schemeName == other.schemeName &&
        allocatedAmount == other.allocatedAmount &&
        expendedAmount == other.expendedAmount &&
        fundSource == other.fundSource &&
        ward == other.ward;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, financialYear.hashCode);
    _$hash = $jc(_$hash, schemeName.hashCode);
    _$hash = $jc(_$hash, allocatedAmount.hashCode);
    _$hash = $jc(_$hash, expendedAmount.hashCode);
    _$hash = $jc(_$hash, fundSource.hashCode);
    _$hash = $jc(_$hash, ward.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WardBudgetAllocationDTO')
          ..add('id', id)
          ..add('financialYear', financialYear)
          ..add('schemeName', schemeName)
          ..add('allocatedAmount', allocatedAmount)
          ..add('expendedAmount', expendedAmount)
          ..add('fundSource', fundSource)
          ..add('ward', ward))
        .toString();
  }
}

class WardBudgetAllocationDTOBuilder
    implements
        Builder<WardBudgetAllocationDTO, WardBudgetAllocationDTOBuilder> {
  _$WardBudgetAllocationDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _financialYear;
  String? get financialYear => _$this._financialYear;
  set financialYear(String? financialYear) =>
      _$this._financialYear = financialYear;

  String? _schemeName;
  String? get schemeName => _$this._schemeName;
  set schemeName(String? schemeName) => _$this._schemeName = schemeName;

  num? _allocatedAmount;
  num? get allocatedAmount => _$this._allocatedAmount;
  set allocatedAmount(num? allocatedAmount) =>
      _$this._allocatedAmount = allocatedAmount;

  num? _expendedAmount;
  num? get expendedAmount => _$this._expendedAmount;
  set expendedAmount(num? expendedAmount) =>
      _$this._expendedAmount = expendedAmount;

  WardBudgetAllocationDTOFundSourceEnum? _fundSource;
  WardBudgetAllocationDTOFundSourceEnum? get fundSource => _$this._fundSource;
  set fundSource(WardBudgetAllocationDTOFundSourceEnum? fundSource) =>
      _$this._fundSource = fundSource;

  WardDTOBuilder? _ward;
  WardDTOBuilder get ward => _$this._ward ??= WardDTOBuilder();
  set ward(WardDTOBuilder? ward) => _$this._ward = ward;

  WardBudgetAllocationDTOBuilder() {
    WardBudgetAllocationDTO._defaults(this);
  }

  WardBudgetAllocationDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _financialYear = $v.financialYear;
      _schemeName = $v.schemeName;
      _allocatedAmount = $v.allocatedAmount;
      _expendedAmount = $v.expendedAmount;
      _fundSource = $v.fundSource;
      _ward = $v.ward.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WardBudgetAllocationDTO other) {
    _$v = other as _$WardBudgetAllocationDTO;
  }

  @override
  void update(void Function(WardBudgetAllocationDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WardBudgetAllocationDTO build() => _build();

  _$WardBudgetAllocationDTO _build() {
    _$WardBudgetAllocationDTO _$result;
    try {
      _$result = _$v ??
          _$WardBudgetAllocationDTO._(
            id: id,
            financialYear: BuiltValueNullFieldError.checkNotNull(
                financialYear, r'WardBudgetAllocationDTO', 'financialYear'),
            schemeName: BuiltValueNullFieldError.checkNotNull(
                schemeName, r'WardBudgetAllocationDTO', 'schemeName'),
            allocatedAmount: BuiltValueNullFieldError.checkNotNull(
                allocatedAmount, r'WardBudgetAllocationDTO', 'allocatedAmount'),
            expendedAmount: expendedAmount,
            fundSource: BuiltValueNullFieldError.checkNotNull(
                fundSource, r'WardBudgetAllocationDTO', 'fundSource'),
            ward: ward.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'ward';
        ward.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WardBudgetAllocationDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
