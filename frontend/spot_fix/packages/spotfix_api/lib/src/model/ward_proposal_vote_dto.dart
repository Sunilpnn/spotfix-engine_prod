//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/ward_proposal_dto.dart';
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ward_proposal_vote_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WardProposalVoteDTO {
  /// Returns a new [WardProposalVoteDTO] instance.
  WardProposalVoteDTO({

     this.id,

    required  this.voteType,

    required  this.voteWeight,

    required  this.votedDate,

    required  this.proposal,

    required  this.voter,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'voteType',
    required: true,
    includeIfNull: false,
  )


  final WardProposalVoteDTOVoteTypeEnum voteType;



          // minimum: 1
  @JsonKey(
    
    name: r'voteWeight',
    required: true,
    includeIfNull: false,
  )


  final int voteWeight;



  @JsonKey(
    
    name: r'votedDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime votedDate;



  @JsonKey(
    
    name: r'proposal',
    required: true,
    includeIfNull: false,
  )


  final WardProposalDTO proposal;



  @JsonKey(
    
    name: r'voter',
    required: true,
    includeIfNull: false,
  )


  final UserDTO voter;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WardProposalVoteDTO &&
      other.id == id &&
      other.voteType == voteType &&
      other.voteWeight == voteWeight &&
      other.votedDate == votedDate &&
      other.proposal == proposal &&
      other.voter == voter;

    @override
    int get hashCode =>
        id.hashCode +
        voteType.hashCode +
        voteWeight.hashCode +
        votedDate.hashCode +
        proposal.hashCode +
        voter.hashCode;

  factory WardProposalVoteDTO.fromJson(Map<String, dynamic> json) => _$WardProposalVoteDTOFromJson(json);

  Map<String, dynamic> toJson() => _$WardProposalVoteDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum WardProposalVoteDTOVoteTypeEnum {
@JsonValue(r'UPVOTE')
UPVOTE(r'UPVOTE'),
@JsonValue(r'DOWNVOTE')
DOWNVOTE(r'DOWNVOTE');

const WardProposalVoteDTOVoteTypeEnum(this.value);

final String value;

@override
String toString() => value;
}


