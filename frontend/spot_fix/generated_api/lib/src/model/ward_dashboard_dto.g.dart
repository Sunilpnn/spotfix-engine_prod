// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_dashboard_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WardDashboardDTO extends WardDashboardDTO {
  @override
  final int? wardId;
  @override
  final int? wardNumber;
  @override
  final String? wardName;
  @override
  final int? totalTickets;
  @override
  final int? openTickets;
  @override
  final int? underReviewTickets;
  @override
  final int? approvedTickets;
  @override
  final int? assignedTickets;
  @override
  final int? inProgressTickets;
  @override
  final int? resolvedTickets;
  @override
  final int? rejectedTickets;
  @override
  final int? closedTickets;
  @override
  final double? resolutionRate;

  factory _$WardDashboardDTO(
          [void Function(WardDashboardDTOBuilder)? updates]) =>
      (WardDashboardDTOBuilder()..update(updates))._build();

  _$WardDashboardDTO._(
      {this.wardId,
      this.wardNumber,
      this.wardName,
      this.totalTickets,
      this.openTickets,
      this.underReviewTickets,
      this.approvedTickets,
      this.assignedTickets,
      this.inProgressTickets,
      this.resolvedTickets,
      this.rejectedTickets,
      this.closedTickets,
      this.resolutionRate})
      : super._();
  @override
  WardDashboardDTO rebuild(void Function(WardDashboardDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WardDashboardDTOBuilder toBuilder() =>
      WardDashboardDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WardDashboardDTO &&
        wardId == other.wardId &&
        wardNumber == other.wardNumber &&
        wardName == other.wardName &&
        totalTickets == other.totalTickets &&
        openTickets == other.openTickets &&
        underReviewTickets == other.underReviewTickets &&
        approvedTickets == other.approvedTickets &&
        assignedTickets == other.assignedTickets &&
        inProgressTickets == other.inProgressTickets &&
        resolvedTickets == other.resolvedTickets &&
        rejectedTickets == other.rejectedTickets &&
        closedTickets == other.closedTickets &&
        resolutionRate == other.resolutionRate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, wardId.hashCode);
    _$hash = $jc(_$hash, wardNumber.hashCode);
    _$hash = $jc(_$hash, wardName.hashCode);
    _$hash = $jc(_$hash, totalTickets.hashCode);
    _$hash = $jc(_$hash, openTickets.hashCode);
    _$hash = $jc(_$hash, underReviewTickets.hashCode);
    _$hash = $jc(_$hash, approvedTickets.hashCode);
    _$hash = $jc(_$hash, assignedTickets.hashCode);
    _$hash = $jc(_$hash, inProgressTickets.hashCode);
    _$hash = $jc(_$hash, resolvedTickets.hashCode);
    _$hash = $jc(_$hash, rejectedTickets.hashCode);
    _$hash = $jc(_$hash, closedTickets.hashCode);
    _$hash = $jc(_$hash, resolutionRate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WardDashboardDTO')
          ..add('wardId', wardId)
          ..add('wardNumber', wardNumber)
          ..add('wardName', wardName)
          ..add('totalTickets', totalTickets)
          ..add('openTickets', openTickets)
          ..add('underReviewTickets', underReviewTickets)
          ..add('approvedTickets', approvedTickets)
          ..add('assignedTickets', assignedTickets)
          ..add('inProgressTickets', inProgressTickets)
          ..add('resolvedTickets', resolvedTickets)
          ..add('rejectedTickets', rejectedTickets)
          ..add('closedTickets', closedTickets)
          ..add('resolutionRate', resolutionRate))
        .toString();
  }
}

class WardDashboardDTOBuilder
    implements Builder<WardDashboardDTO, WardDashboardDTOBuilder> {
  _$WardDashboardDTO? _$v;

  int? _wardId;
  int? get wardId => _$this._wardId;
  set wardId(int? wardId) => _$this._wardId = wardId;

  int? _wardNumber;
  int? get wardNumber => _$this._wardNumber;
  set wardNumber(int? wardNumber) => _$this._wardNumber = wardNumber;

  String? _wardName;
  String? get wardName => _$this._wardName;
  set wardName(String? wardName) => _$this._wardName = wardName;

  int? _totalTickets;
  int? get totalTickets => _$this._totalTickets;
  set totalTickets(int? totalTickets) => _$this._totalTickets = totalTickets;

  int? _openTickets;
  int? get openTickets => _$this._openTickets;
  set openTickets(int? openTickets) => _$this._openTickets = openTickets;

  int? _underReviewTickets;
  int? get underReviewTickets => _$this._underReviewTickets;
  set underReviewTickets(int? underReviewTickets) =>
      _$this._underReviewTickets = underReviewTickets;

  int? _approvedTickets;
  int? get approvedTickets => _$this._approvedTickets;
  set approvedTickets(int? approvedTickets) =>
      _$this._approvedTickets = approvedTickets;

  int? _assignedTickets;
  int? get assignedTickets => _$this._assignedTickets;
  set assignedTickets(int? assignedTickets) =>
      _$this._assignedTickets = assignedTickets;

  int? _inProgressTickets;
  int? get inProgressTickets => _$this._inProgressTickets;
  set inProgressTickets(int? inProgressTickets) =>
      _$this._inProgressTickets = inProgressTickets;

  int? _resolvedTickets;
  int? get resolvedTickets => _$this._resolvedTickets;
  set resolvedTickets(int? resolvedTickets) =>
      _$this._resolvedTickets = resolvedTickets;

  int? _rejectedTickets;
  int? get rejectedTickets => _$this._rejectedTickets;
  set rejectedTickets(int? rejectedTickets) =>
      _$this._rejectedTickets = rejectedTickets;

  int? _closedTickets;
  int? get closedTickets => _$this._closedTickets;
  set closedTickets(int? closedTickets) =>
      _$this._closedTickets = closedTickets;

  double? _resolutionRate;
  double? get resolutionRate => _$this._resolutionRate;
  set resolutionRate(double? resolutionRate) =>
      _$this._resolutionRate = resolutionRate;

  WardDashboardDTOBuilder() {
    WardDashboardDTO._defaults(this);
  }

  WardDashboardDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _wardId = $v.wardId;
      _wardNumber = $v.wardNumber;
      _wardName = $v.wardName;
      _totalTickets = $v.totalTickets;
      _openTickets = $v.openTickets;
      _underReviewTickets = $v.underReviewTickets;
      _approvedTickets = $v.approvedTickets;
      _assignedTickets = $v.assignedTickets;
      _inProgressTickets = $v.inProgressTickets;
      _resolvedTickets = $v.resolvedTickets;
      _rejectedTickets = $v.rejectedTickets;
      _closedTickets = $v.closedTickets;
      _resolutionRate = $v.resolutionRate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WardDashboardDTO other) {
    _$v = other as _$WardDashboardDTO;
  }

  @override
  void update(void Function(WardDashboardDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WardDashboardDTO build() => _build();

  _$WardDashboardDTO _build() {
    final _$result = _$v ??
        _$WardDashboardDTO._(
          wardId: wardId,
          wardNumber: wardNumber,
          wardName: wardName,
          totalTickets: totalTickets,
          openTickets: openTickets,
          underReviewTickets: underReviewTickets,
          approvedTickets: approvedTickets,
          assignedTickets: assignedTickets,
          inProgressTickets: inProgressTickets,
          resolvedTickets: resolvedTickets,
          rejectedTickets: rejectedTickets,
          closedTickets: closedTickets,
          resolutionRate: resolutionRate,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
