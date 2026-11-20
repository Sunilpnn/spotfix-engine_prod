// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_vote_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TicketVoteDTOVoteTypeEnum _$ticketVoteDTOVoteTypeEnum_UPVOTE =
    const TicketVoteDTOVoteTypeEnum._('UPVOTE');
const TicketVoteDTOVoteTypeEnum _$ticketVoteDTOVoteTypeEnum_DOWNVOTE =
    const TicketVoteDTOVoteTypeEnum._('DOWNVOTE');

TicketVoteDTOVoteTypeEnum _$ticketVoteDTOVoteTypeEnumValueOf(String name) {
  switch (name) {
    case 'UPVOTE':
      return _$ticketVoteDTOVoteTypeEnum_UPVOTE;
    case 'DOWNVOTE':
      return _$ticketVoteDTOVoteTypeEnum_DOWNVOTE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TicketVoteDTOVoteTypeEnum> _$ticketVoteDTOVoteTypeEnumValues =
    BuiltSet<TicketVoteDTOVoteTypeEnum>(const <TicketVoteDTOVoteTypeEnum>[
  _$ticketVoteDTOVoteTypeEnum_UPVOTE,
  _$ticketVoteDTOVoteTypeEnum_DOWNVOTE,
]);

Serializer<TicketVoteDTOVoteTypeEnum> _$ticketVoteDTOVoteTypeEnumSerializer =
    _$TicketVoteDTOVoteTypeEnumSerializer();

class _$TicketVoteDTOVoteTypeEnumSerializer
    implements PrimitiveSerializer<TicketVoteDTOVoteTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'UPVOTE': 'UPVOTE',
    'DOWNVOTE': 'DOWNVOTE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'UPVOTE': 'UPVOTE',
    'DOWNVOTE': 'DOWNVOTE',
  };

  @override
  final Iterable<Type> types = const <Type>[TicketVoteDTOVoteTypeEnum];
  @override
  final String wireName = 'TicketVoteDTOVoteTypeEnum';

  @override
  Object serialize(Serializers serializers, TicketVoteDTOVoteTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TicketVoteDTOVoteTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TicketVoteDTOVoteTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$TicketVoteDTO extends TicketVoteDTO {
  @override
  final int? id;
  @override
  final TicketVoteDTOVoteTypeEnum voteType;
  @override
  final DateTime createdDate;
  @override
  final TicketDTO ticket;
  @override
  final UserDTO user;

  factory _$TicketVoteDTO([void Function(TicketVoteDTOBuilder)? updates]) =>
      (TicketVoteDTOBuilder()..update(updates))._build();

  _$TicketVoteDTO._(
      {this.id,
      required this.voteType,
      required this.createdDate,
      required this.ticket,
      required this.user})
      : super._();
  @override
  TicketVoteDTO rebuild(void Function(TicketVoteDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TicketVoteDTOBuilder toBuilder() => TicketVoteDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TicketVoteDTO &&
        id == other.id &&
        voteType == other.voteType &&
        createdDate == other.createdDate &&
        ticket == other.ticket &&
        user == other.user;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, voteType.hashCode);
    _$hash = $jc(_$hash, createdDate.hashCode);
    _$hash = $jc(_$hash, ticket.hashCode);
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TicketVoteDTO')
          ..add('id', id)
          ..add('voteType', voteType)
          ..add('createdDate', createdDate)
          ..add('ticket', ticket)
          ..add('user', user))
        .toString();
  }
}

class TicketVoteDTOBuilder
    implements Builder<TicketVoteDTO, TicketVoteDTOBuilder> {
  _$TicketVoteDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  TicketVoteDTOVoteTypeEnum? _voteType;
  TicketVoteDTOVoteTypeEnum? get voteType => _$this._voteType;
  set voteType(TicketVoteDTOVoteTypeEnum? voteType) =>
      _$this._voteType = voteType;

  DateTime? _createdDate;
  DateTime? get createdDate => _$this._createdDate;
  set createdDate(DateTime? createdDate) => _$this._createdDate = createdDate;

  TicketDTOBuilder? _ticket;
  TicketDTOBuilder get ticket => _$this._ticket ??= TicketDTOBuilder();
  set ticket(TicketDTOBuilder? ticket) => _$this._ticket = ticket;

  UserDTOBuilder? _user;
  UserDTOBuilder get user => _$this._user ??= UserDTOBuilder();
  set user(UserDTOBuilder? user) => _$this._user = user;

  TicketVoteDTOBuilder() {
    TicketVoteDTO._defaults(this);
  }

  TicketVoteDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _voteType = $v.voteType;
      _createdDate = $v.createdDate;
      _ticket = $v.ticket.toBuilder();
      _user = $v.user.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TicketVoteDTO other) {
    _$v = other as _$TicketVoteDTO;
  }

  @override
  void update(void Function(TicketVoteDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TicketVoteDTO build() => _build();

  _$TicketVoteDTO _build() {
    _$TicketVoteDTO _$result;
    try {
      _$result = _$v ??
          _$TicketVoteDTO._(
            id: id,
            voteType: BuiltValueNullFieldError.checkNotNull(
                voteType, r'TicketVoteDTO', 'voteType'),
            createdDate: BuiltValueNullFieldError.checkNotNull(
                createdDate, r'TicketVoteDTO', 'createdDate'),
            ticket: ticket.build(),
            user: user.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'ticket';
        ticket.build();
        _$failedField = 'user';
        user.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TicketVoteDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
