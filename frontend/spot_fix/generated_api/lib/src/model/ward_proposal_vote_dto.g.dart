// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_proposal_vote_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const WardProposalVoteDTOVoteTypeEnum _$wardProposalVoteDTOVoteTypeEnum_UPVOTE =
    const WardProposalVoteDTOVoteTypeEnum._('UPVOTE');
const WardProposalVoteDTOVoteTypeEnum
    _$wardProposalVoteDTOVoteTypeEnum_DOWNVOTE =
    const WardProposalVoteDTOVoteTypeEnum._('DOWNVOTE');

WardProposalVoteDTOVoteTypeEnum _$wardProposalVoteDTOVoteTypeEnumValueOf(
    String name) {
  switch (name) {
    case 'UPVOTE':
      return _$wardProposalVoteDTOVoteTypeEnum_UPVOTE;
    case 'DOWNVOTE':
      return _$wardProposalVoteDTOVoteTypeEnum_DOWNVOTE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<WardProposalVoteDTOVoteTypeEnum>
    _$wardProposalVoteDTOVoteTypeEnumValues = BuiltSet<
        WardProposalVoteDTOVoteTypeEnum>(const <WardProposalVoteDTOVoteTypeEnum>[
  _$wardProposalVoteDTOVoteTypeEnum_UPVOTE,
  _$wardProposalVoteDTOVoteTypeEnum_DOWNVOTE,
]);

Serializer<WardProposalVoteDTOVoteTypeEnum>
    _$wardProposalVoteDTOVoteTypeEnumSerializer =
    _$WardProposalVoteDTOVoteTypeEnumSerializer();

class _$WardProposalVoteDTOVoteTypeEnumSerializer
    implements PrimitiveSerializer<WardProposalVoteDTOVoteTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'UPVOTE': 'UPVOTE',
    'DOWNVOTE': 'DOWNVOTE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'UPVOTE': 'UPVOTE',
    'DOWNVOTE': 'DOWNVOTE',
  };

  @override
  final Iterable<Type> types = const <Type>[WardProposalVoteDTOVoteTypeEnum];
  @override
  final String wireName = 'WardProposalVoteDTOVoteTypeEnum';

  @override
  Object serialize(
          Serializers serializers, WardProposalVoteDTOVoteTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  WardProposalVoteDTOVoteTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      WardProposalVoteDTOVoteTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$WardProposalVoteDTO extends WardProposalVoteDTO {
  @override
  final int? id;
  @override
  final WardProposalVoteDTOVoteTypeEnum voteType;
  @override
  final int voteWeight;
  @override
  final DateTime votedDate;
  @override
  final WardProposalDTO proposal;
  @override
  final UserDTO voter;

  factory _$WardProposalVoteDTO(
          [void Function(WardProposalVoteDTOBuilder)? updates]) =>
      (WardProposalVoteDTOBuilder()..update(updates))._build();

  _$WardProposalVoteDTO._(
      {this.id,
      required this.voteType,
      required this.voteWeight,
      required this.votedDate,
      required this.proposal,
      required this.voter})
      : super._();
  @override
  WardProposalVoteDTO rebuild(
          void Function(WardProposalVoteDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WardProposalVoteDTOBuilder toBuilder() =>
      WardProposalVoteDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WardProposalVoteDTO &&
        id == other.id &&
        voteType == other.voteType &&
        voteWeight == other.voteWeight &&
        votedDate == other.votedDate &&
        proposal == other.proposal &&
        voter == other.voter;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, voteType.hashCode);
    _$hash = $jc(_$hash, voteWeight.hashCode);
    _$hash = $jc(_$hash, votedDate.hashCode);
    _$hash = $jc(_$hash, proposal.hashCode);
    _$hash = $jc(_$hash, voter.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WardProposalVoteDTO')
          ..add('id', id)
          ..add('voteType', voteType)
          ..add('voteWeight', voteWeight)
          ..add('votedDate', votedDate)
          ..add('proposal', proposal)
          ..add('voter', voter))
        .toString();
  }
}

class WardProposalVoteDTOBuilder
    implements Builder<WardProposalVoteDTO, WardProposalVoteDTOBuilder> {
  _$WardProposalVoteDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  WardProposalVoteDTOVoteTypeEnum? _voteType;
  WardProposalVoteDTOVoteTypeEnum? get voteType => _$this._voteType;
  set voteType(WardProposalVoteDTOVoteTypeEnum? voteType) =>
      _$this._voteType = voteType;

  int? _voteWeight;
  int? get voteWeight => _$this._voteWeight;
  set voteWeight(int? voteWeight) => _$this._voteWeight = voteWeight;

  DateTime? _votedDate;
  DateTime? get votedDate => _$this._votedDate;
  set votedDate(DateTime? votedDate) => _$this._votedDate = votedDate;

  WardProposalDTOBuilder? _proposal;
  WardProposalDTOBuilder get proposal =>
      _$this._proposal ??= WardProposalDTOBuilder();
  set proposal(WardProposalDTOBuilder? proposal) => _$this._proposal = proposal;

  UserDTOBuilder? _voter;
  UserDTOBuilder get voter => _$this._voter ??= UserDTOBuilder();
  set voter(UserDTOBuilder? voter) => _$this._voter = voter;

  WardProposalVoteDTOBuilder() {
    WardProposalVoteDTO._defaults(this);
  }

  WardProposalVoteDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _voteType = $v.voteType;
      _voteWeight = $v.voteWeight;
      _votedDate = $v.votedDate;
      _proposal = $v.proposal.toBuilder();
      _voter = $v.voter.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WardProposalVoteDTO other) {
    _$v = other as _$WardProposalVoteDTO;
  }

  @override
  void update(void Function(WardProposalVoteDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WardProposalVoteDTO build() => _build();

  _$WardProposalVoteDTO _build() {
    _$WardProposalVoteDTO _$result;
    try {
      _$result = _$v ??
          _$WardProposalVoteDTO._(
            id: id,
            voteType: BuiltValueNullFieldError.checkNotNull(
                voteType, r'WardProposalVoteDTO', 'voteType'),
            voteWeight: BuiltValueNullFieldError.checkNotNull(
                voteWeight, r'WardProposalVoteDTO', 'voteWeight'),
            votedDate: BuiltValueNullFieldError.checkNotNull(
                votedDate, r'WardProposalVoteDTO', 'votedDate'),
            proposal: proposal.build(),
            voter: voter.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'proposal';
        proposal.build();
        _$failedField = 'voter';
        voter.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WardProposalVoteDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
