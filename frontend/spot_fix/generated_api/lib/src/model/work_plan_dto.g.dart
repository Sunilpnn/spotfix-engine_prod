// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_plan_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const WorkPlanDTOStatusEnum _$workPlanDTOStatusEnum_PLANNED =
    const WorkPlanDTOStatusEnum._('PLANNED');
const WorkPlanDTOStatusEnum _$workPlanDTOStatusEnum_ASSIGNED =
    const WorkPlanDTOStatusEnum._('ASSIGNED');
const WorkPlanDTOStatusEnum _$workPlanDTOStatusEnum_ACTIVE =
    const WorkPlanDTOStatusEnum._('ACTIVE');
const WorkPlanDTOStatusEnum _$workPlanDTOStatusEnum_ON_HOLD =
    const WorkPlanDTOStatusEnum._('ON_HOLD');
const WorkPlanDTOStatusEnum _$workPlanDTOStatusEnum_DELAYED =
    const WorkPlanDTOStatusEnum._('DELAYED');
const WorkPlanDTOStatusEnum _$workPlanDTOStatusEnum_COMPLETED =
    const WorkPlanDTOStatusEnum._('COMPLETED');
const WorkPlanDTOStatusEnum _$workPlanDTOStatusEnum_CANCELLED =
    const WorkPlanDTOStatusEnum._('CANCELLED');

WorkPlanDTOStatusEnum _$workPlanDTOStatusEnumValueOf(String name) {
  switch (name) {
    case 'PLANNED':
      return _$workPlanDTOStatusEnum_PLANNED;
    case 'ASSIGNED':
      return _$workPlanDTOStatusEnum_ASSIGNED;
    case 'ACTIVE':
      return _$workPlanDTOStatusEnum_ACTIVE;
    case 'ON_HOLD':
      return _$workPlanDTOStatusEnum_ON_HOLD;
    case 'DELAYED':
      return _$workPlanDTOStatusEnum_DELAYED;
    case 'COMPLETED':
      return _$workPlanDTOStatusEnum_COMPLETED;
    case 'CANCELLED':
      return _$workPlanDTOStatusEnum_CANCELLED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<WorkPlanDTOStatusEnum> _$workPlanDTOStatusEnumValues =
    BuiltSet<WorkPlanDTOStatusEnum>(const <WorkPlanDTOStatusEnum>[
  _$workPlanDTOStatusEnum_PLANNED,
  _$workPlanDTOStatusEnum_ASSIGNED,
  _$workPlanDTOStatusEnum_ACTIVE,
  _$workPlanDTOStatusEnum_ON_HOLD,
  _$workPlanDTOStatusEnum_DELAYED,
  _$workPlanDTOStatusEnum_COMPLETED,
  _$workPlanDTOStatusEnum_CANCELLED,
]);

Serializer<WorkPlanDTOStatusEnum> _$workPlanDTOStatusEnumSerializer =
    _$WorkPlanDTOStatusEnumSerializer();

class _$WorkPlanDTOStatusEnumSerializer
    implements PrimitiveSerializer<WorkPlanDTOStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PLANNED': 'PLANNED',
    'ASSIGNED': 'ASSIGNED',
    'ACTIVE': 'ACTIVE',
    'ON_HOLD': 'ON_HOLD',
    'DELAYED': 'DELAYED',
    'COMPLETED': 'COMPLETED',
    'CANCELLED': 'CANCELLED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PLANNED': 'PLANNED',
    'ASSIGNED': 'ASSIGNED',
    'ACTIVE': 'ACTIVE',
    'ON_HOLD': 'ON_HOLD',
    'DELAYED': 'DELAYED',
    'COMPLETED': 'COMPLETED',
    'CANCELLED': 'CANCELLED',
  };

  @override
  final Iterable<Type> types = const <Type>[WorkPlanDTOStatusEnum];
  @override
  final String wireName = 'WorkPlanDTOStatusEnum';

  @override
  Object serialize(Serializers serializers, WorkPlanDTOStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  WorkPlanDTOStatusEnum deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      WorkPlanDTOStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$WorkPlanDTO extends WorkPlanDTO {
  @override
  final int? id;
  @override
  final String title;
  @override
  final num? estimatedCost;
  @override
  final DateTime? startedDate;
  @override
  final DateTime? expectedCompletionDate;
  @override
  final DateTime? actualCompletionDate;
  @override
  final int? completionPercentage;
  @override
  final WorkPlanDTOStatusEnum status;
  @override
  final String? remarks;
  @override
  final bool deleted;
  @override
  final DateTime? deletedDate;
  @override
  final TicketDTO? ticket;
  @override
  final WardProposalDTO? wardProposal;
  @override
  final DepartmentDTO department;
  @override
  final WardBudgetAllocationDTO? wardBudgetAllocation;

  factory _$WorkPlanDTO([void Function(WorkPlanDTOBuilder)? updates]) =>
      (WorkPlanDTOBuilder()..update(updates))._build();

  _$WorkPlanDTO._(
      {this.id,
      required this.title,
      this.estimatedCost,
      this.startedDate,
      this.expectedCompletionDate,
      this.actualCompletionDate,
      this.completionPercentage,
      required this.status,
      this.remarks,
      required this.deleted,
      this.deletedDate,
      this.ticket,
      this.wardProposal,
      required this.department,
      this.wardBudgetAllocation})
      : super._();
  @override
  WorkPlanDTO rebuild(void Function(WorkPlanDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WorkPlanDTOBuilder toBuilder() => WorkPlanDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WorkPlanDTO &&
        id == other.id &&
        title == other.title &&
        estimatedCost == other.estimatedCost &&
        startedDate == other.startedDate &&
        expectedCompletionDate == other.expectedCompletionDate &&
        actualCompletionDate == other.actualCompletionDate &&
        completionPercentage == other.completionPercentage &&
        status == other.status &&
        remarks == other.remarks &&
        deleted == other.deleted &&
        deletedDate == other.deletedDate &&
        ticket == other.ticket &&
        wardProposal == other.wardProposal &&
        department == other.department &&
        wardBudgetAllocation == other.wardBudgetAllocation;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, estimatedCost.hashCode);
    _$hash = $jc(_$hash, startedDate.hashCode);
    _$hash = $jc(_$hash, expectedCompletionDate.hashCode);
    _$hash = $jc(_$hash, actualCompletionDate.hashCode);
    _$hash = $jc(_$hash, completionPercentage.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, remarks.hashCode);
    _$hash = $jc(_$hash, deleted.hashCode);
    _$hash = $jc(_$hash, deletedDate.hashCode);
    _$hash = $jc(_$hash, ticket.hashCode);
    _$hash = $jc(_$hash, wardProposal.hashCode);
    _$hash = $jc(_$hash, department.hashCode);
    _$hash = $jc(_$hash, wardBudgetAllocation.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WorkPlanDTO')
          ..add('id', id)
          ..add('title', title)
          ..add('estimatedCost', estimatedCost)
          ..add('startedDate', startedDate)
          ..add('expectedCompletionDate', expectedCompletionDate)
          ..add('actualCompletionDate', actualCompletionDate)
          ..add('completionPercentage', completionPercentage)
          ..add('status', status)
          ..add('remarks', remarks)
          ..add('deleted', deleted)
          ..add('deletedDate', deletedDate)
          ..add('ticket', ticket)
          ..add('wardProposal', wardProposal)
          ..add('department', department)
          ..add('wardBudgetAllocation', wardBudgetAllocation))
        .toString();
  }
}

class WorkPlanDTOBuilder implements Builder<WorkPlanDTO, WorkPlanDTOBuilder> {
  _$WorkPlanDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  num? _estimatedCost;
  num? get estimatedCost => _$this._estimatedCost;
  set estimatedCost(num? estimatedCost) =>
      _$this._estimatedCost = estimatedCost;

  DateTime? _startedDate;
  DateTime? get startedDate => _$this._startedDate;
  set startedDate(DateTime? startedDate) => _$this._startedDate = startedDate;

  DateTime? _expectedCompletionDate;
  DateTime? get expectedCompletionDate => _$this._expectedCompletionDate;
  set expectedCompletionDate(DateTime? expectedCompletionDate) =>
      _$this._expectedCompletionDate = expectedCompletionDate;

  DateTime? _actualCompletionDate;
  DateTime? get actualCompletionDate => _$this._actualCompletionDate;
  set actualCompletionDate(DateTime? actualCompletionDate) =>
      _$this._actualCompletionDate = actualCompletionDate;

  int? _completionPercentage;
  int? get completionPercentage => _$this._completionPercentage;
  set completionPercentage(int? completionPercentage) =>
      _$this._completionPercentage = completionPercentage;

  WorkPlanDTOStatusEnum? _status;
  WorkPlanDTOStatusEnum? get status => _$this._status;
  set status(WorkPlanDTOStatusEnum? status) => _$this._status = status;

  String? _remarks;
  String? get remarks => _$this._remarks;
  set remarks(String? remarks) => _$this._remarks = remarks;

  bool? _deleted;
  bool? get deleted => _$this._deleted;
  set deleted(bool? deleted) => _$this._deleted = deleted;

  DateTime? _deletedDate;
  DateTime? get deletedDate => _$this._deletedDate;
  set deletedDate(DateTime? deletedDate) => _$this._deletedDate = deletedDate;

  TicketDTOBuilder? _ticket;
  TicketDTOBuilder get ticket => _$this._ticket ??= TicketDTOBuilder();
  set ticket(TicketDTOBuilder? ticket) => _$this._ticket = ticket;

  WardProposalDTOBuilder? _wardProposal;
  WardProposalDTOBuilder get wardProposal =>
      _$this._wardProposal ??= WardProposalDTOBuilder();
  set wardProposal(WardProposalDTOBuilder? wardProposal) =>
      _$this._wardProposal = wardProposal;

  DepartmentDTOBuilder? _department;
  DepartmentDTOBuilder get department =>
      _$this._department ??= DepartmentDTOBuilder();
  set department(DepartmentDTOBuilder? department) =>
      _$this._department = department;

  WardBudgetAllocationDTOBuilder? _wardBudgetAllocation;
  WardBudgetAllocationDTOBuilder get wardBudgetAllocation =>
      _$this._wardBudgetAllocation ??= WardBudgetAllocationDTOBuilder();
  set wardBudgetAllocation(
          WardBudgetAllocationDTOBuilder? wardBudgetAllocation) =>
      _$this._wardBudgetAllocation = wardBudgetAllocation;

  WorkPlanDTOBuilder() {
    WorkPlanDTO._defaults(this);
  }

  WorkPlanDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _title = $v.title;
      _estimatedCost = $v.estimatedCost;
      _startedDate = $v.startedDate;
      _expectedCompletionDate = $v.expectedCompletionDate;
      _actualCompletionDate = $v.actualCompletionDate;
      _completionPercentage = $v.completionPercentage;
      _status = $v.status;
      _remarks = $v.remarks;
      _deleted = $v.deleted;
      _deletedDate = $v.deletedDate;
      _ticket = $v.ticket?.toBuilder();
      _wardProposal = $v.wardProposal?.toBuilder();
      _department = $v.department.toBuilder();
      _wardBudgetAllocation = $v.wardBudgetAllocation?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WorkPlanDTO other) {
    _$v = other as _$WorkPlanDTO;
  }

  @override
  void update(void Function(WorkPlanDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WorkPlanDTO build() => _build();

  _$WorkPlanDTO _build() {
    _$WorkPlanDTO _$result;
    try {
      _$result = _$v ??
          _$WorkPlanDTO._(
            id: id,
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'WorkPlanDTO', 'title'),
            estimatedCost: estimatedCost,
            startedDate: startedDate,
            expectedCompletionDate: expectedCompletionDate,
            actualCompletionDate: actualCompletionDate,
            completionPercentage: completionPercentage,
            status: BuiltValueNullFieldError.checkNotNull(
                status, r'WorkPlanDTO', 'status'),
            remarks: remarks,
            deleted: BuiltValueNullFieldError.checkNotNull(
                deleted, r'WorkPlanDTO', 'deleted'),
            deletedDate: deletedDate,
            ticket: _ticket?.build(),
            wardProposal: _wardProposal?.build(),
            department: department.build(),
            wardBudgetAllocation: _wardBudgetAllocation?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'ticket';
        _ticket?.build();
        _$failedField = 'wardProposal';
        _wardProposal?.build();
        _$failedField = 'department';
        department.build();
        _$failedField = 'wardBudgetAllocation';
        _wardBudgetAllocation?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WorkPlanDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
