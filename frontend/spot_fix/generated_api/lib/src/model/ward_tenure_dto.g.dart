// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_tenure_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WardTenureDTO extends WardTenureDTO {
  @override
  final int? id;
  @override
  final Date startDate;
  @override
  final Date? endDate;
  @override
  final int electionYear;
  @override
  final bool active;
  @override
  final WardDTO ward;
  @override
  final UserDTO member;

  factory _$WardTenureDTO([void Function(WardTenureDTOBuilder)? updates]) =>
      (WardTenureDTOBuilder()..update(updates))._build();

  _$WardTenureDTO._(
      {this.id,
      required this.startDate,
      this.endDate,
      required this.electionYear,
      required this.active,
      required this.ward,
      required this.member})
      : super._();
  @override
  WardTenureDTO rebuild(void Function(WardTenureDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WardTenureDTOBuilder toBuilder() => WardTenureDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WardTenureDTO &&
        id == other.id &&
        startDate == other.startDate &&
        endDate == other.endDate &&
        electionYear == other.electionYear &&
        active == other.active &&
        ward == other.ward &&
        member == other.member;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, startDate.hashCode);
    _$hash = $jc(_$hash, endDate.hashCode);
    _$hash = $jc(_$hash, electionYear.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, ward.hashCode);
    _$hash = $jc(_$hash, member.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WardTenureDTO')
          ..add('id', id)
          ..add('startDate', startDate)
          ..add('endDate', endDate)
          ..add('electionYear', electionYear)
          ..add('active', active)
          ..add('ward', ward)
          ..add('member', member))
        .toString();
  }
}

class WardTenureDTOBuilder
    implements Builder<WardTenureDTO, WardTenureDTOBuilder> {
  _$WardTenureDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  Date? _startDate;
  Date? get startDate => _$this._startDate;
  set startDate(Date? startDate) => _$this._startDate = startDate;

  Date? _endDate;
  Date? get endDate => _$this._endDate;
  set endDate(Date? endDate) => _$this._endDate = endDate;

  int? _electionYear;
  int? get electionYear => _$this._electionYear;
  set electionYear(int? electionYear) => _$this._electionYear = electionYear;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  WardDTOBuilder? _ward;
  WardDTOBuilder get ward => _$this._ward ??= WardDTOBuilder();
  set ward(WardDTOBuilder? ward) => _$this._ward = ward;

  UserDTOBuilder? _member;
  UserDTOBuilder get member => _$this._member ??= UserDTOBuilder();
  set member(UserDTOBuilder? member) => _$this._member = member;

  WardTenureDTOBuilder() {
    WardTenureDTO._defaults(this);
  }

  WardTenureDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _startDate = $v.startDate;
      _endDate = $v.endDate;
      _electionYear = $v.electionYear;
      _active = $v.active;
      _ward = $v.ward.toBuilder();
      _member = $v.member.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WardTenureDTO other) {
    _$v = other as _$WardTenureDTO;
  }

  @override
  void update(void Function(WardTenureDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WardTenureDTO build() => _build();

  _$WardTenureDTO _build() {
    _$WardTenureDTO _$result;
    try {
      _$result = _$v ??
          _$WardTenureDTO._(
            id: id,
            startDate: BuiltValueNullFieldError.checkNotNull(
                startDate, r'WardTenureDTO', 'startDate'),
            endDate: endDate,
            electionYear: BuiltValueNullFieldError.checkNotNull(
                electionYear, r'WardTenureDTO', 'electionYear'),
            active: BuiltValueNullFieldError.checkNotNull(
                active, r'WardTenureDTO', 'active'),
            ward: ward.build(),
            member: member.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'ward';
        ward.build();
        _$failedField = 'member';
        member.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WardTenureDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
