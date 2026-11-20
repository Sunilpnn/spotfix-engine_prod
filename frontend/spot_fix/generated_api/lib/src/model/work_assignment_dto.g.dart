// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_assignment_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WorkAssignmentDTO extends WorkAssignmentDTO {
  @override
  final int? id;
  @override
  final DateTime assignedDate;
  @override
  final String? roleDescription;
  @override
  final WorkPlanDTO workPlan;
  @override
  final UserDTO member;

  factory _$WorkAssignmentDTO(
          [void Function(WorkAssignmentDTOBuilder)? updates]) =>
      (WorkAssignmentDTOBuilder()..update(updates))._build();

  _$WorkAssignmentDTO._(
      {this.id,
      required this.assignedDate,
      this.roleDescription,
      required this.workPlan,
      required this.member})
      : super._();
  @override
  WorkAssignmentDTO rebuild(void Function(WorkAssignmentDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WorkAssignmentDTOBuilder toBuilder() =>
      WorkAssignmentDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WorkAssignmentDTO &&
        id == other.id &&
        assignedDate == other.assignedDate &&
        roleDescription == other.roleDescription &&
        workPlan == other.workPlan &&
        member == other.member;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, assignedDate.hashCode);
    _$hash = $jc(_$hash, roleDescription.hashCode);
    _$hash = $jc(_$hash, workPlan.hashCode);
    _$hash = $jc(_$hash, member.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WorkAssignmentDTO')
          ..add('id', id)
          ..add('assignedDate', assignedDate)
          ..add('roleDescription', roleDescription)
          ..add('workPlan', workPlan)
          ..add('member', member))
        .toString();
  }
}

class WorkAssignmentDTOBuilder
    implements Builder<WorkAssignmentDTO, WorkAssignmentDTOBuilder> {
  _$WorkAssignmentDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  DateTime? _assignedDate;
  DateTime? get assignedDate => _$this._assignedDate;
  set assignedDate(DateTime? assignedDate) =>
      _$this._assignedDate = assignedDate;

  String? _roleDescription;
  String? get roleDescription => _$this._roleDescription;
  set roleDescription(String? roleDescription) =>
      _$this._roleDescription = roleDescription;

  WorkPlanDTOBuilder? _workPlan;
  WorkPlanDTOBuilder get workPlan => _$this._workPlan ??= WorkPlanDTOBuilder();
  set workPlan(WorkPlanDTOBuilder? workPlan) => _$this._workPlan = workPlan;

  UserDTOBuilder? _member;
  UserDTOBuilder get member => _$this._member ??= UserDTOBuilder();
  set member(UserDTOBuilder? member) => _$this._member = member;

  WorkAssignmentDTOBuilder() {
    WorkAssignmentDTO._defaults(this);
  }

  WorkAssignmentDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _assignedDate = $v.assignedDate;
      _roleDescription = $v.roleDescription;
      _workPlan = $v.workPlan.toBuilder();
      _member = $v.member.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WorkAssignmentDTO other) {
    _$v = other as _$WorkAssignmentDTO;
  }

  @override
  void update(void Function(WorkAssignmentDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WorkAssignmentDTO build() => _build();

  _$WorkAssignmentDTO _build() {
    _$WorkAssignmentDTO _$result;
    try {
      _$result = _$v ??
          _$WorkAssignmentDTO._(
            id: id,
            assignedDate: BuiltValueNullFieldError.checkNotNull(
                assignedDate, r'WorkAssignmentDTO', 'assignedDate'),
            roleDescription: roleDescription,
            workPlan: workPlan.build(),
            member: member.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'workPlan';
        workPlan.build();
        _$failedField = 'member';
        member.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WorkAssignmentDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
