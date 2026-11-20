// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'point_transaction_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PointTransactionDTOReasonEnum
    _$pointTransactionDTOReasonEnum_COMPLAINT_REGISTERED =
    const PointTransactionDTOReasonEnum._('COMPLAINT_REGISTERED');
const PointTransactionDTOReasonEnum
    _$pointTransactionDTOReasonEnum_TASK_COMMITTED =
    const PointTransactionDTOReasonEnum._('TASK_COMMITTED');
const PointTransactionDTOReasonEnum
    _$pointTransactionDTOReasonEnum_WORK_INVOLVED =
    const PointTransactionDTOReasonEnum._('WORK_INVOLVED');
const PointTransactionDTOReasonEnum
    _$pointTransactionDTOReasonEnum_WORK_COMPLETED =
    const PointTransactionDTOReasonEnum._('WORK_COMPLETED');
const PointTransactionDTOReasonEnum
    _$pointTransactionDTOReasonEnum_PROPOSAL_CREATED =
    const PointTransactionDTOReasonEnum._('PROPOSAL_CREATED');
const PointTransactionDTOReasonEnum
    _$pointTransactionDTOReasonEnum_AUDIT_VERIFIED =
    const PointTransactionDTOReasonEnum._('AUDIT_VERIFIED');
const PointTransactionDTOReasonEnum
    _$pointTransactionDTOReasonEnum_CIVIC_VOTE_CAST =
    const PointTransactionDTOReasonEnum._('CIVIC_VOTE_CAST');

PointTransactionDTOReasonEnum _$pointTransactionDTOReasonEnumValueOf(
    String name) {
  switch (name) {
    case 'COMPLAINT_REGISTERED':
      return _$pointTransactionDTOReasonEnum_COMPLAINT_REGISTERED;
    case 'TASK_COMMITTED':
      return _$pointTransactionDTOReasonEnum_TASK_COMMITTED;
    case 'WORK_INVOLVED':
      return _$pointTransactionDTOReasonEnum_WORK_INVOLVED;
    case 'WORK_COMPLETED':
      return _$pointTransactionDTOReasonEnum_WORK_COMPLETED;
    case 'PROPOSAL_CREATED':
      return _$pointTransactionDTOReasonEnum_PROPOSAL_CREATED;
    case 'AUDIT_VERIFIED':
      return _$pointTransactionDTOReasonEnum_AUDIT_VERIFIED;
    case 'CIVIC_VOTE_CAST':
      return _$pointTransactionDTOReasonEnum_CIVIC_VOTE_CAST;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PointTransactionDTOReasonEnum>
    _$pointTransactionDTOReasonEnumValues = BuiltSet<
        PointTransactionDTOReasonEnum>(const <PointTransactionDTOReasonEnum>[
  _$pointTransactionDTOReasonEnum_COMPLAINT_REGISTERED,
  _$pointTransactionDTOReasonEnum_TASK_COMMITTED,
  _$pointTransactionDTOReasonEnum_WORK_INVOLVED,
  _$pointTransactionDTOReasonEnum_WORK_COMPLETED,
  _$pointTransactionDTOReasonEnum_PROPOSAL_CREATED,
  _$pointTransactionDTOReasonEnum_AUDIT_VERIFIED,
  _$pointTransactionDTOReasonEnum_CIVIC_VOTE_CAST,
]);

Serializer<PointTransactionDTOReasonEnum>
    _$pointTransactionDTOReasonEnumSerializer =
    _$PointTransactionDTOReasonEnumSerializer();

class _$PointTransactionDTOReasonEnumSerializer
    implements PrimitiveSerializer<PointTransactionDTOReasonEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'COMPLAINT_REGISTERED': 'COMPLAINT_REGISTERED',
    'TASK_COMMITTED': 'TASK_COMMITTED',
    'WORK_INVOLVED': 'WORK_INVOLVED',
    'WORK_COMPLETED': 'WORK_COMPLETED',
    'PROPOSAL_CREATED': 'PROPOSAL_CREATED',
    'AUDIT_VERIFIED': 'AUDIT_VERIFIED',
    'CIVIC_VOTE_CAST': 'CIVIC_VOTE_CAST',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'COMPLAINT_REGISTERED': 'COMPLAINT_REGISTERED',
    'TASK_COMMITTED': 'TASK_COMMITTED',
    'WORK_INVOLVED': 'WORK_INVOLVED',
    'WORK_COMPLETED': 'WORK_COMPLETED',
    'PROPOSAL_CREATED': 'PROPOSAL_CREATED',
    'AUDIT_VERIFIED': 'AUDIT_VERIFIED',
    'CIVIC_VOTE_CAST': 'CIVIC_VOTE_CAST',
  };

  @override
  final Iterable<Type> types = const <Type>[PointTransactionDTOReasonEnum];
  @override
  final String wireName = 'PointTransactionDTOReasonEnum';

  @override
  Object serialize(
          Serializers serializers, PointTransactionDTOReasonEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  PointTransactionDTOReasonEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      PointTransactionDTOReasonEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$PointTransactionDTO extends PointTransactionDTO {
  @override
  final int? id;
  @override
  final int points;
  @override
  final PointTransactionDTOReasonEnum reason;
  @override
  final DateTime earnedDate;
  @override
  final int? referenceId;
  @override
  final UserDTO user;

  factory _$PointTransactionDTO(
          [void Function(PointTransactionDTOBuilder)? updates]) =>
      (PointTransactionDTOBuilder()..update(updates))._build();

  _$PointTransactionDTO._(
      {this.id,
      required this.points,
      required this.reason,
      required this.earnedDate,
      this.referenceId,
      required this.user})
      : super._();
  @override
  PointTransactionDTO rebuild(
          void Function(PointTransactionDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PointTransactionDTOBuilder toBuilder() =>
      PointTransactionDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PointTransactionDTO &&
        id == other.id &&
        points == other.points &&
        reason == other.reason &&
        earnedDate == other.earnedDate &&
        referenceId == other.referenceId &&
        user == other.user;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, points.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, earnedDate.hashCode);
    _$hash = $jc(_$hash, referenceId.hashCode);
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PointTransactionDTO')
          ..add('id', id)
          ..add('points', points)
          ..add('reason', reason)
          ..add('earnedDate', earnedDate)
          ..add('referenceId', referenceId)
          ..add('user', user))
        .toString();
  }
}

class PointTransactionDTOBuilder
    implements Builder<PointTransactionDTO, PointTransactionDTOBuilder> {
  _$PointTransactionDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  int? _points;
  int? get points => _$this._points;
  set points(int? points) => _$this._points = points;

  PointTransactionDTOReasonEnum? _reason;
  PointTransactionDTOReasonEnum? get reason => _$this._reason;
  set reason(PointTransactionDTOReasonEnum? reason) => _$this._reason = reason;

  DateTime? _earnedDate;
  DateTime? get earnedDate => _$this._earnedDate;
  set earnedDate(DateTime? earnedDate) => _$this._earnedDate = earnedDate;

  int? _referenceId;
  int? get referenceId => _$this._referenceId;
  set referenceId(int? referenceId) => _$this._referenceId = referenceId;

  UserDTOBuilder? _user;
  UserDTOBuilder get user => _$this._user ??= UserDTOBuilder();
  set user(UserDTOBuilder? user) => _$this._user = user;

  PointTransactionDTOBuilder() {
    PointTransactionDTO._defaults(this);
  }

  PointTransactionDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _points = $v.points;
      _reason = $v.reason;
      _earnedDate = $v.earnedDate;
      _referenceId = $v.referenceId;
      _user = $v.user.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PointTransactionDTO other) {
    _$v = other as _$PointTransactionDTO;
  }

  @override
  void update(void Function(PointTransactionDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PointTransactionDTO build() => _build();

  _$PointTransactionDTO _build() {
    _$PointTransactionDTO _$result;
    try {
      _$result = _$v ??
          _$PointTransactionDTO._(
            id: id,
            points: BuiltValueNullFieldError.checkNotNull(
                points, r'PointTransactionDTO', 'points'),
            reason: BuiltValueNullFieldError.checkNotNull(
                reason, r'PointTransactionDTO', 'reason'),
            earnedDate: BuiltValueNullFieldError.checkNotNull(
                earnedDate, r'PointTransactionDTO', 'earnedDate'),
            referenceId: referenceId,
            user: user.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'user';
        user.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'PointTransactionDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
