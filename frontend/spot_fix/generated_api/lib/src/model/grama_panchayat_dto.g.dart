// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grama_panchayat_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GramaPanchayatDTO extends GramaPanchayatDTO {
  @override
  final int? id;
  @override
  final String name;
  @override
  final String lsgdCode;
  @override
  final String district;
  @override
  final String? block;

  factory _$GramaPanchayatDTO(
          [void Function(GramaPanchayatDTOBuilder)? updates]) =>
      (GramaPanchayatDTOBuilder()..update(updates))._build();

  _$GramaPanchayatDTO._(
      {this.id,
      required this.name,
      required this.lsgdCode,
      required this.district,
      this.block})
      : super._();
  @override
  GramaPanchayatDTO rebuild(void Function(GramaPanchayatDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GramaPanchayatDTOBuilder toBuilder() =>
      GramaPanchayatDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GramaPanchayatDTO &&
        id == other.id &&
        name == other.name &&
        lsgdCode == other.lsgdCode &&
        district == other.district &&
        block == other.block;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, lsgdCode.hashCode);
    _$hash = $jc(_$hash, district.hashCode);
    _$hash = $jc(_$hash, block.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GramaPanchayatDTO')
          ..add('id', id)
          ..add('name', name)
          ..add('lsgdCode', lsgdCode)
          ..add('district', district)
          ..add('block', block))
        .toString();
  }
}

class GramaPanchayatDTOBuilder
    implements Builder<GramaPanchayatDTO, GramaPanchayatDTOBuilder> {
  _$GramaPanchayatDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _lsgdCode;
  String? get lsgdCode => _$this._lsgdCode;
  set lsgdCode(String? lsgdCode) => _$this._lsgdCode = lsgdCode;

  String? _district;
  String? get district => _$this._district;
  set district(String? district) => _$this._district = district;

  String? _block;
  String? get block => _$this._block;
  set block(String? block) => _$this._block = block;

  GramaPanchayatDTOBuilder() {
    GramaPanchayatDTO._defaults(this);
  }

  GramaPanchayatDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _lsgdCode = $v.lsgdCode;
      _district = $v.district;
      _block = $v.block;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GramaPanchayatDTO other) {
    _$v = other as _$GramaPanchayatDTO;
  }

  @override
  void update(void Function(GramaPanchayatDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GramaPanchayatDTO build() => _build();

  _$GramaPanchayatDTO _build() {
    final _$result = _$v ??
        _$GramaPanchayatDTO._(
          id: id,
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'GramaPanchayatDTO', 'name'),
          lsgdCode: BuiltValueNullFieldError.checkNotNull(
              lsgdCode, r'GramaPanchayatDTO', 'lsgdCode'),
          district: BuiltValueNullFieldError.checkNotNull(
              district, r'GramaPanchayatDTO', 'district'),
          block: block,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
