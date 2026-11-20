// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WardDTO extends WardDTO {
  @override
  final int? id;
  @override
  final int wardNumber;
  @override
  final String name;
  @override
  final int delimitationYear;
  @override
  final int? totalVoters;
  @override
  final String? description;
  @override
  final GramaPanchayatDTO panchayat;

  factory _$WardDTO([void Function(WardDTOBuilder)? updates]) =>
      (WardDTOBuilder()..update(updates))._build();

  _$WardDTO._(
      {this.id,
      required this.wardNumber,
      required this.name,
      required this.delimitationYear,
      this.totalVoters,
      this.description,
      required this.panchayat})
      : super._();
  @override
  WardDTO rebuild(void Function(WardDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WardDTOBuilder toBuilder() => WardDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WardDTO &&
        id == other.id &&
        wardNumber == other.wardNumber &&
        name == other.name &&
        delimitationYear == other.delimitationYear &&
        totalVoters == other.totalVoters &&
        description == other.description &&
        panchayat == other.panchayat;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, wardNumber.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, delimitationYear.hashCode);
    _$hash = $jc(_$hash, totalVoters.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, panchayat.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WardDTO')
          ..add('id', id)
          ..add('wardNumber', wardNumber)
          ..add('name', name)
          ..add('delimitationYear', delimitationYear)
          ..add('totalVoters', totalVoters)
          ..add('description', description)
          ..add('panchayat', panchayat))
        .toString();
  }
}

class WardDTOBuilder implements Builder<WardDTO, WardDTOBuilder> {
  _$WardDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  int? _wardNumber;
  int? get wardNumber => _$this._wardNumber;
  set wardNumber(int? wardNumber) => _$this._wardNumber = wardNumber;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _delimitationYear;
  int? get delimitationYear => _$this._delimitationYear;
  set delimitationYear(int? delimitationYear) =>
      _$this._delimitationYear = delimitationYear;

  int? _totalVoters;
  int? get totalVoters => _$this._totalVoters;
  set totalVoters(int? totalVoters) => _$this._totalVoters = totalVoters;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  GramaPanchayatDTOBuilder? _panchayat;
  GramaPanchayatDTOBuilder get panchayat =>
      _$this._panchayat ??= GramaPanchayatDTOBuilder();
  set panchayat(GramaPanchayatDTOBuilder? panchayat) =>
      _$this._panchayat = panchayat;

  WardDTOBuilder() {
    WardDTO._defaults(this);
  }

  WardDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _wardNumber = $v.wardNumber;
      _name = $v.name;
      _delimitationYear = $v.delimitationYear;
      _totalVoters = $v.totalVoters;
      _description = $v.description;
      _panchayat = $v.panchayat.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WardDTO other) {
    _$v = other as _$WardDTO;
  }

  @override
  void update(void Function(WardDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WardDTO build() => _build();

  _$WardDTO _build() {
    _$WardDTO _$result;
    try {
      _$result = _$v ??
          _$WardDTO._(
            id: id,
            wardNumber: BuiltValueNullFieldError.checkNotNull(
                wardNumber, r'WardDTO', 'wardNumber'),
            name:
                BuiltValueNullFieldError.checkNotNull(name, r'WardDTO', 'name'),
            delimitationYear: BuiltValueNullFieldError.checkNotNull(
                delimitationYear, r'WardDTO', 'delimitationYear'),
            totalVoters: totalVoters,
            description: description,
            panchayat: panchayat.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'panchayat';
        panchayat.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WardDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
