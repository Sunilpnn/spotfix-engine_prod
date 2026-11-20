// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'proxy_delegation_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ProxyDelegationDTOScopeEnum _$proxyDelegationDTOScopeEnum_ALL =
    const ProxyDelegationDTOScopeEnum._('ALL');
const ProxyDelegationDTOScopeEnum
    _$proxyDelegationDTOScopeEnum_CATEGORY_SPECIFIC =
    const ProxyDelegationDTOScopeEnum._('CATEGORY_SPECIFIC');

ProxyDelegationDTOScopeEnum _$proxyDelegationDTOScopeEnumValueOf(String name) {
  switch (name) {
    case 'ALL':
      return _$proxyDelegationDTOScopeEnum_ALL;
    case 'CATEGORY_SPECIFIC':
      return _$proxyDelegationDTOScopeEnum_CATEGORY_SPECIFIC;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ProxyDelegationDTOScopeEnum>
    _$proxyDelegationDTOScopeEnumValues =
    BuiltSet<ProxyDelegationDTOScopeEnum>(const <ProxyDelegationDTOScopeEnum>[
  _$proxyDelegationDTOScopeEnum_ALL,
  _$proxyDelegationDTOScopeEnum_CATEGORY_SPECIFIC,
]);

const ProxyDelegationDTOCategoryEnum
    _$proxyDelegationDTOCategoryEnum_ROAD_DAMAGE =
    const ProxyDelegationDTOCategoryEnum._('ROAD_DAMAGE');
const ProxyDelegationDTOCategoryEnum
    _$proxyDelegationDTOCategoryEnum_WATER_SUPPLY =
    const ProxyDelegationDTOCategoryEnum._('WATER_SUPPLY');
const ProxyDelegationDTOCategoryEnum
    _$proxyDelegationDTOCategoryEnum_STREET_LIGHT =
    const ProxyDelegationDTOCategoryEnum._('STREET_LIGHT');
const ProxyDelegationDTOCategoryEnum _$proxyDelegationDTOCategoryEnum_DRAINAGE =
    const ProxyDelegationDTOCategoryEnum._('DRAINAGE');
const ProxyDelegationDTOCategoryEnum _$proxyDelegationDTOCategoryEnum_GARBAGE =
    const ProxyDelegationDTOCategoryEnum._('GARBAGE');
const ProxyDelegationDTOCategoryEnum
    _$proxyDelegationDTOCategoryEnum_ELECTRICITY =
    const ProxyDelegationDTOCategoryEnum._('ELECTRICITY');
const ProxyDelegationDTOCategoryEnum _$proxyDelegationDTOCategoryEnum_TREE =
    const ProxyDelegationDTOCategoryEnum._('TREE');
const ProxyDelegationDTOCategoryEnum
    _$proxyDelegationDTOCategoryEnum_HEALTH_AND_SANITATION =
    const ProxyDelegationDTOCategoryEnum._('HEALTH_AND_SANITATION');
const ProxyDelegationDTOCategoryEnum
    _$proxyDelegationDTOCategoryEnum_PUBLIC_INFRASTRUCTURE =
    const ProxyDelegationDTOCategoryEnum._('PUBLIC_INFRASTRUCTURE');
const ProxyDelegationDTOCategoryEnum _$proxyDelegationDTOCategoryEnum_OTHER =
    const ProxyDelegationDTOCategoryEnum._('OTHER');

ProxyDelegationDTOCategoryEnum _$proxyDelegationDTOCategoryEnumValueOf(
    String name) {
  switch (name) {
    case 'ROAD_DAMAGE':
      return _$proxyDelegationDTOCategoryEnum_ROAD_DAMAGE;
    case 'WATER_SUPPLY':
      return _$proxyDelegationDTOCategoryEnum_WATER_SUPPLY;
    case 'STREET_LIGHT':
      return _$proxyDelegationDTOCategoryEnum_STREET_LIGHT;
    case 'DRAINAGE':
      return _$proxyDelegationDTOCategoryEnum_DRAINAGE;
    case 'GARBAGE':
      return _$proxyDelegationDTOCategoryEnum_GARBAGE;
    case 'ELECTRICITY':
      return _$proxyDelegationDTOCategoryEnum_ELECTRICITY;
    case 'TREE':
      return _$proxyDelegationDTOCategoryEnum_TREE;
    case 'HEALTH_AND_SANITATION':
      return _$proxyDelegationDTOCategoryEnum_HEALTH_AND_SANITATION;
    case 'PUBLIC_INFRASTRUCTURE':
      return _$proxyDelegationDTOCategoryEnum_PUBLIC_INFRASTRUCTURE;
    case 'OTHER':
      return _$proxyDelegationDTOCategoryEnum_OTHER;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ProxyDelegationDTOCategoryEnum>
    _$proxyDelegationDTOCategoryEnumValues = BuiltSet<
        ProxyDelegationDTOCategoryEnum>(const <ProxyDelegationDTOCategoryEnum>[
  _$proxyDelegationDTOCategoryEnum_ROAD_DAMAGE,
  _$proxyDelegationDTOCategoryEnum_WATER_SUPPLY,
  _$proxyDelegationDTOCategoryEnum_STREET_LIGHT,
  _$proxyDelegationDTOCategoryEnum_DRAINAGE,
  _$proxyDelegationDTOCategoryEnum_GARBAGE,
  _$proxyDelegationDTOCategoryEnum_ELECTRICITY,
  _$proxyDelegationDTOCategoryEnum_TREE,
  _$proxyDelegationDTOCategoryEnum_HEALTH_AND_SANITATION,
  _$proxyDelegationDTOCategoryEnum_PUBLIC_INFRASTRUCTURE,
  _$proxyDelegationDTOCategoryEnum_OTHER,
]);

Serializer<ProxyDelegationDTOScopeEnum>
    _$proxyDelegationDTOScopeEnumSerializer =
    _$ProxyDelegationDTOScopeEnumSerializer();
Serializer<ProxyDelegationDTOCategoryEnum>
    _$proxyDelegationDTOCategoryEnumSerializer =
    _$ProxyDelegationDTOCategoryEnumSerializer();

class _$ProxyDelegationDTOScopeEnumSerializer
    implements PrimitiveSerializer<ProxyDelegationDTOScopeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ALL': 'ALL',
    'CATEGORY_SPECIFIC': 'CATEGORY_SPECIFIC',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ALL': 'ALL',
    'CATEGORY_SPECIFIC': 'CATEGORY_SPECIFIC',
  };

  @override
  final Iterable<Type> types = const <Type>[ProxyDelegationDTOScopeEnum];
  @override
  final String wireName = 'ProxyDelegationDTOScopeEnum';

  @override
  Object serialize(Serializers serializers, ProxyDelegationDTOScopeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ProxyDelegationDTOScopeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ProxyDelegationDTOScopeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$ProxyDelegationDTOCategoryEnumSerializer
    implements PrimitiveSerializer<ProxyDelegationDTOCategoryEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ROAD_DAMAGE': 'ROAD_DAMAGE',
    'WATER_SUPPLY': 'WATER_SUPPLY',
    'STREET_LIGHT': 'STREET_LIGHT',
    'DRAINAGE': 'DRAINAGE',
    'GARBAGE': 'GARBAGE',
    'ELECTRICITY': 'ELECTRICITY',
    'TREE': 'TREE',
    'HEALTH_AND_SANITATION': 'HEALTH_AND_SANITATION',
    'PUBLIC_INFRASTRUCTURE': 'PUBLIC_INFRASTRUCTURE',
    'OTHER': 'OTHER',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ROAD_DAMAGE': 'ROAD_DAMAGE',
    'WATER_SUPPLY': 'WATER_SUPPLY',
    'STREET_LIGHT': 'STREET_LIGHT',
    'DRAINAGE': 'DRAINAGE',
    'GARBAGE': 'GARBAGE',
    'ELECTRICITY': 'ELECTRICITY',
    'TREE': 'TREE',
    'HEALTH_AND_SANITATION': 'HEALTH_AND_SANITATION',
    'PUBLIC_INFRASTRUCTURE': 'PUBLIC_INFRASTRUCTURE',
    'OTHER': 'OTHER',
  };

  @override
  final Iterable<Type> types = const <Type>[ProxyDelegationDTOCategoryEnum];
  @override
  final String wireName = 'ProxyDelegationDTOCategoryEnum';

  @override
  Object serialize(
          Serializers serializers, ProxyDelegationDTOCategoryEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ProxyDelegationDTOCategoryEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ProxyDelegationDTOCategoryEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$ProxyDelegationDTO extends ProxyDelegationDTO {
  @override
  final int? id;
  @override
  final ProxyDelegationDTOScopeEnum scope;
  @override
  final ProxyDelegationDTOCategoryEnum? category;
  @override
  final DateTime delegatedDate;
  @override
  final DateTime? expiryDate;
  @override
  final bool active;
  @override
  final WardDTO ward;
  @override
  final UserDTO delegator;
  @override
  final UserDTO delegatee;

  factory _$ProxyDelegationDTO(
          [void Function(ProxyDelegationDTOBuilder)? updates]) =>
      (ProxyDelegationDTOBuilder()..update(updates))._build();

  _$ProxyDelegationDTO._(
      {this.id,
      required this.scope,
      this.category,
      required this.delegatedDate,
      this.expiryDate,
      required this.active,
      required this.ward,
      required this.delegator,
      required this.delegatee})
      : super._();
  @override
  ProxyDelegationDTO rebuild(
          void Function(ProxyDelegationDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProxyDelegationDTOBuilder toBuilder() =>
      ProxyDelegationDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProxyDelegationDTO &&
        id == other.id &&
        scope == other.scope &&
        category == other.category &&
        delegatedDate == other.delegatedDate &&
        expiryDate == other.expiryDate &&
        active == other.active &&
        ward == other.ward &&
        delegator == other.delegator &&
        delegatee == other.delegatee;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, scope.hashCode);
    _$hash = $jc(_$hash, category.hashCode);
    _$hash = $jc(_$hash, delegatedDate.hashCode);
    _$hash = $jc(_$hash, expiryDate.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, ward.hashCode);
    _$hash = $jc(_$hash, delegator.hashCode);
    _$hash = $jc(_$hash, delegatee.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProxyDelegationDTO')
          ..add('id', id)
          ..add('scope', scope)
          ..add('category', category)
          ..add('delegatedDate', delegatedDate)
          ..add('expiryDate', expiryDate)
          ..add('active', active)
          ..add('ward', ward)
          ..add('delegator', delegator)
          ..add('delegatee', delegatee))
        .toString();
  }
}

class ProxyDelegationDTOBuilder
    implements Builder<ProxyDelegationDTO, ProxyDelegationDTOBuilder> {
  _$ProxyDelegationDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  ProxyDelegationDTOScopeEnum? _scope;
  ProxyDelegationDTOScopeEnum? get scope => _$this._scope;
  set scope(ProxyDelegationDTOScopeEnum? scope) => _$this._scope = scope;

  ProxyDelegationDTOCategoryEnum? _category;
  ProxyDelegationDTOCategoryEnum? get category => _$this._category;
  set category(ProxyDelegationDTOCategoryEnum? category) =>
      _$this._category = category;

  DateTime? _delegatedDate;
  DateTime? get delegatedDate => _$this._delegatedDate;
  set delegatedDate(DateTime? delegatedDate) =>
      _$this._delegatedDate = delegatedDate;

  DateTime? _expiryDate;
  DateTime? get expiryDate => _$this._expiryDate;
  set expiryDate(DateTime? expiryDate) => _$this._expiryDate = expiryDate;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  WardDTOBuilder? _ward;
  WardDTOBuilder get ward => _$this._ward ??= WardDTOBuilder();
  set ward(WardDTOBuilder? ward) => _$this._ward = ward;

  UserDTOBuilder? _delegator;
  UserDTOBuilder get delegator => _$this._delegator ??= UserDTOBuilder();
  set delegator(UserDTOBuilder? delegator) => _$this._delegator = delegator;

  UserDTOBuilder? _delegatee;
  UserDTOBuilder get delegatee => _$this._delegatee ??= UserDTOBuilder();
  set delegatee(UserDTOBuilder? delegatee) => _$this._delegatee = delegatee;

  ProxyDelegationDTOBuilder() {
    ProxyDelegationDTO._defaults(this);
  }

  ProxyDelegationDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _scope = $v.scope;
      _category = $v.category;
      _delegatedDate = $v.delegatedDate;
      _expiryDate = $v.expiryDate;
      _active = $v.active;
      _ward = $v.ward.toBuilder();
      _delegator = $v.delegator.toBuilder();
      _delegatee = $v.delegatee.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProxyDelegationDTO other) {
    _$v = other as _$ProxyDelegationDTO;
  }

  @override
  void update(void Function(ProxyDelegationDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProxyDelegationDTO build() => _build();

  _$ProxyDelegationDTO _build() {
    _$ProxyDelegationDTO _$result;
    try {
      _$result = _$v ??
          _$ProxyDelegationDTO._(
            id: id,
            scope: BuiltValueNullFieldError.checkNotNull(
                scope, r'ProxyDelegationDTO', 'scope'),
            category: category,
            delegatedDate: BuiltValueNullFieldError.checkNotNull(
                delegatedDate, r'ProxyDelegationDTO', 'delegatedDate'),
            expiryDate: expiryDate,
            active: BuiltValueNullFieldError.checkNotNull(
                active, r'ProxyDelegationDTO', 'active'),
            ward: ward.build(),
            delegator: delegator.build(),
            delegatee: delegatee.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'ward';
        ward.build();
        _$failedField = 'delegator';
        delegator.build();
        _$failedField = 'delegatee';
        delegatee.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ProxyDelegationDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
