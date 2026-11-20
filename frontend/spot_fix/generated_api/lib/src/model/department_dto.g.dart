// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'department_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DepartmentDTO extends DepartmentDTO {
  @override
  final int? id;
  @override
  final String name;
  @override
  final String? description;
  @override
  final String? contactEmail;
  @override
  final String? contactPhone;
  @override
  final bool active;

  factory _$DepartmentDTO([void Function(DepartmentDTOBuilder)? updates]) =>
      (DepartmentDTOBuilder()..update(updates))._build();

  _$DepartmentDTO._(
      {this.id,
      required this.name,
      this.description,
      this.contactEmail,
      this.contactPhone,
      required this.active})
      : super._();
  @override
  DepartmentDTO rebuild(void Function(DepartmentDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DepartmentDTOBuilder toBuilder() => DepartmentDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DepartmentDTO &&
        id == other.id &&
        name == other.name &&
        description == other.description &&
        contactEmail == other.contactEmail &&
        contactPhone == other.contactPhone &&
        active == other.active;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, contactEmail.hashCode);
    _$hash = $jc(_$hash, contactPhone.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DepartmentDTO')
          ..add('id', id)
          ..add('name', name)
          ..add('description', description)
          ..add('contactEmail', contactEmail)
          ..add('contactPhone', contactPhone)
          ..add('active', active))
        .toString();
  }
}

class DepartmentDTOBuilder
    implements Builder<DepartmentDTO, DepartmentDTOBuilder> {
  _$DepartmentDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _contactEmail;
  String? get contactEmail => _$this._contactEmail;
  set contactEmail(String? contactEmail) => _$this._contactEmail = contactEmail;

  String? _contactPhone;
  String? get contactPhone => _$this._contactPhone;
  set contactPhone(String? contactPhone) => _$this._contactPhone = contactPhone;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  DepartmentDTOBuilder() {
    DepartmentDTO._defaults(this);
  }

  DepartmentDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _description = $v.description;
      _contactEmail = $v.contactEmail;
      _contactPhone = $v.contactPhone;
      _active = $v.active;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DepartmentDTO other) {
    _$v = other as _$DepartmentDTO;
  }

  @override
  void update(void Function(DepartmentDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DepartmentDTO build() => _build();

  _$DepartmentDTO _build() {
    final _$result = _$v ??
        _$DepartmentDTO._(
          id: id,
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'DepartmentDTO', 'name'),
          description: description,
          contactEmail: contactEmail,
          contactPhone: contactPhone,
          active: BuiltValueNullFieldError.checkNotNull(
              active, r'DepartmentDTO', 'active'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
