// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_proposal_vote_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WardProposalVoteDTOCWProxy {
  WardProposalVoteDTO id(int? id);

  WardProposalVoteDTO voteType(WardProposalVoteDTOVoteTypeEnum voteType);

  WardProposalVoteDTO voteWeight(int voteWeight);

  WardProposalVoteDTO votedDate(DateTime votedDate);

  WardProposalVoteDTO proposal(WardProposalDTO proposal);

  WardProposalVoteDTO voter(UserDTO voter);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WardProposalVoteDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WardProposalVoteDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WardProposalVoteDTO call({
    int? id,
    WardProposalVoteDTOVoteTypeEnum voteType,
    int voteWeight,
    DateTime votedDate,
    WardProposalDTO proposal,
    UserDTO voter,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfWardProposalVoteDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfWardProposalVoteDTO.copyWith.fieldName(...)`
class _$WardProposalVoteDTOCWProxyImpl implements _$WardProposalVoteDTOCWProxy {
  const _$WardProposalVoteDTOCWProxyImpl(this._value);

  final WardProposalVoteDTO _value;

  @override
  WardProposalVoteDTO id(int? id) => this(id: id);

  @override
  WardProposalVoteDTO voteType(WardProposalVoteDTOVoteTypeEnum voteType) =>
      this(voteType: voteType);

  @override
  WardProposalVoteDTO voteWeight(int voteWeight) =>
      this(voteWeight: voteWeight);

  @override
  WardProposalVoteDTO votedDate(DateTime votedDate) =>
      this(votedDate: votedDate);

  @override
  WardProposalVoteDTO proposal(WardProposalDTO proposal) =>
      this(proposal: proposal);

  @override
  WardProposalVoteDTO voter(UserDTO voter) => this(voter: voter);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WardProposalVoteDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WardProposalVoteDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WardProposalVoteDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? voteType = const $CopyWithPlaceholder(),
    Object? voteWeight = const $CopyWithPlaceholder(),
    Object? votedDate = const $CopyWithPlaceholder(),
    Object? proposal = const $CopyWithPlaceholder(),
    Object? voter = const $CopyWithPlaceholder(),
  }) {
    return WardProposalVoteDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      voteType: voteType == const $CopyWithPlaceholder()
          ? _value.voteType
          // ignore: cast_nullable_to_non_nullable
          : voteType as WardProposalVoteDTOVoteTypeEnum,
      voteWeight: voteWeight == const $CopyWithPlaceholder()
          ? _value.voteWeight
          // ignore: cast_nullable_to_non_nullable
          : voteWeight as int,
      votedDate: votedDate == const $CopyWithPlaceholder()
          ? _value.votedDate
          // ignore: cast_nullable_to_non_nullable
          : votedDate as DateTime,
      proposal: proposal == const $CopyWithPlaceholder()
          ? _value.proposal
          // ignore: cast_nullable_to_non_nullable
          : proposal as WardProposalDTO,
      voter: voter == const $CopyWithPlaceholder()
          ? _value.voter
          // ignore: cast_nullable_to_non_nullable
          : voter as UserDTO,
    );
  }
}

extension $WardProposalVoteDTOCopyWith on WardProposalVoteDTO {
  /// Returns a callable class that can be used as follows: `instanceOfWardProposalVoteDTO.copyWith(...)` or like so:`instanceOfWardProposalVoteDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WardProposalVoteDTOCWProxy get copyWith =>
      _$WardProposalVoteDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WardProposalVoteDTO _$WardProposalVoteDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('WardProposalVoteDTO', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'voteType',
          'voteWeight',
          'votedDate',
          'proposal',
          'voter',
        ],
      );
      final val = WardProposalVoteDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        voteType: $checkedConvert(
          'voteType',
          (v) => $enumDecode(_$WardProposalVoteDTOVoteTypeEnumEnumMap, v),
        ),
        voteWeight: $checkedConvert('voteWeight', (v) => (v as num).toInt()),
        votedDate: $checkedConvert(
          'votedDate',
          (v) => DateTime.parse(v as String),
        ),
        proposal: $checkedConvert(
          'proposal',
          (v) => WardProposalDTO.fromJson(v as Map<String, dynamic>),
        ),
        voter: $checkedConvert(
          'voter',
          (v) => UserDTO.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$WardProposalVoteDTOToJson(
  WardProposalVoteDTO instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'voteType': _$WardProposalVoteDTOVoteTypeEnumEnumMap[instance.voteType]!,
  'voteWeight': instance.voteWeight,
  'votedDate': instance.votedDate.toIso8601String(),
  'proposal': instance.proposal.toJson(),
  'voter': instance.voter.toJson(),
};

const _$WardProposalVoteDTOVoteTypeEnumEnumMap = {
  WardProposalVoteDTOVoteTypeEnum.UPVOTE: 'UPVOTE',
  WardProposalVoteDTOVoteTypeEnum.DOWNVOTE: 'DOWNVOTE',
};
