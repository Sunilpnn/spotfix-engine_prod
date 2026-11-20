// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'milestone_audit_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MilestoneAuditDTO extends MilestoneAuditDTO {
  @override
  final int? id;
  @override
  final String verifiedMilestone;
  @override
  final bool isSatisfactory;
  @override
  final DateTime auditDate;
  @override
  final String? remarks;
  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  final WorkPlanDTO workPlan;
  @override
  final UserDTO auditor;

  factory _$MilestoneAuditDTO(
          [void Function(MilestoneAuditDTOBuilder)? updates]) =>
      (MilestoneAuditDTOBuilder()..update(updates))._build();

  _$MilestoneAuditDTO._(
      {this.id,
      required this.verifiedMilestone,
      required this.isSatisfactory,
      required this.auditDate,
      this.remarks,
      this.latitude,
      this.longitude,
      required this.workPlan,
      required this.auditor})
      : super._();
  @override
  MilestoneAuditDTO rebuild(void Function(MilestoneAuditDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MilestoneAuditDTOBuilder toBuilder() =>
      MilestoneAuditDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MilestoneAuditDTO &&
        id == other.id &&
        verifiedMilestone == other.verifiedMilestone &&
        isSatisfactory == other.isSatisfactory &&
        auditDate == other.auditDate &&
        remarks == other.remarks &&
        latitude == other.latitude &&
        longitude == other.longitude &&
        workPlan == other.workPlan &&
        auditor == other.auditor;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, verifiedMilestone.hashCode);
    _$hash = $jc(_$hash, isSatisfactory.hashCode);
    _$hash = $jc(_$hash, auditDate.hashCode);
    _$hash = $jc(_$hash, remarks.hashCode);
    _$hash = $jc(_$hash, latitude.hashCode);
    _$hash = $jc(_$hash, longitude.hashCode);
    _$hash = $jc(_$hash, workPlan.hashCode);
    _$hash = $jc(_$hash, auditor.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MilestoneAuditDTO')
          ..add('id', id)
          ..add('verifiedMilestone', verifiedMilestone)
          ..add('isSatisfactory', isSatisfactory)
          ..add('auditDate', auditDate)
          ..add('remarks', remarks)
          ..add('latitude', latitude)
          ..add('longitude', longitude)
          ..add('workPlan', workPlan)
          ..add('auditor', auditor))
        .toString();
  }
}

class MilestoneAuditDTOBuilder
    implements Builder<MilestoneAuditDTO, MilestoneAuditDTOBuilder> {
  _$MilestoneAuditDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _verifiedMilestone;
  String? get verifiedMilestone => _$this._verifiedMilestone;
  set verifiedMilestone(String? verifiedMilestone) =>
      _$this._verifiedMilestone = verifiedMilestone;

  bool? _isSatisfactory;
  bool? get isSatisfactory => _$this._isSatisfactory;
  set isSatisfactory(bool? isSatisfactory) =>
      _$this._isSatisfactory = isSatisfactory;

  DateTime? _auditDate;
  DateTime? get auditDate => _$this._auditDate;
  set auditDate(DateTime? auditDate) => _$this._auditDate = auditDate;

  String? _remarks;
  String? get remarks => _$this._remarks;
  set remarks(String? remarks) => _$this._remarks = remarks;

  double? _latitude;
  double? get latitude => _$this._latitude;
  set latitude(double? latitude) => _$this._latitude = latitude;

  double? _longitude;
  double? get longitude => _$this._longitude;
  set longitude(double? longitude) => _$this._longitude = longitude;

  WorkPlanDTOBuilder? _workPlan;
  WorkPlanDTOBuilder get workPlan => _$this._workPlan ??= WorkPlanDTOBuilder();
  set workPlan(WorkPlanDTOBuilder? workPlan) => _$this._workPlan = workPlan;

  UserDTOBuilder? _auditor;
  UserDTOBuilder get auditor => _$this._auditor ??= UserDTOBuilder();
  set auditor(UserDTOBuilder? auditor) => _$this._auditor = auditor;

  MilestoneAuditDTOBuilder() {
    MilestoneAuditDTO._defaults(this);
  }

  MilestoneAuditDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _verifiedMilestone = $v.verifiedMilestone;
      _isSatisfactory = $v.isSatisfactory;
      _auditDate = $v.auditDate;
      _remarks = $v.remarks;
      _latitude = $v.latitude;
      _longitude = $v.longitude;
      _workPlan = $v.workPlan.toBuilder();
      _auditor = $v.auditor.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MilestoneAuditDTO other) {
    _$v = other as _$MilestoneAuditDTO;
  }

  @override
  void update(void Function(MilestoneAuditDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MilestoneAuditDTO build() => _build();

  _$MilestoneAuditDTO _build() {
    _$MilestoneAuditDTO _$result;
    try {
      _$result = _$v ??
          _$MilestoneAuditDTO._(
            id: id,
            verifiedMilestone: BuiltValueNullFieldError.checkNotNull(
                verifiedMilestone, r'MilestoneAuditDTO', 'verifiedMilestone'),
            isSatisfactory: BuiltValueNullFieldError.checkNotNull(
                isSatisfactory, r'MilestoneAuditDTO', 'isSatisfactory'),
            auditDate: BuiltValueNullFieldError.checkNotNull(
                auditDate, r'MilestoneAuditDTO', 'auditDate'),
            remarks: remarks,
            latitude: latitude,
            longitude: longitude,
            workPlan: workPlan.build(),
            auditor: auditor.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'workPlan';
        workPlan.build();
        _$failedField = 'auditor';
        auditor.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'MilestoneAuditDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
