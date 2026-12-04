//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/ticket_dto.dart';
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ticket_vote_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TicketVoteDTO {
  /// Returns a new [TicketVoteDTO] instance.
  TicketVoteDTO({

     this.id,

    required  this.voteType,

    required  this.createdDate,

    required  this.ticket,

    required  this.user,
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


  final TicketVoteDTOVoteTypeEnum voteType;



  @JsonKey(
    
    name: r'createdDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdDate;



  @JsonKey(
    
    name: r'ticket',
    required: true,
    includeIfNull: false,
  )


  final TicketDTO ticket;



  @JsonKey(
    
    name: r'user',
    required: true,
    includeIfNull: false,
  )


  final UserDTO user;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TicketVoteDTO &&
      other.id == id &&
      other.voteType == voteType &&
      other.createdDate == createdDate &&
      other.ticket == ticket &&
      other.user == user;

    @override
    int get hashCode =>
        id.hashCode +
        voteType.hashCode +
        createdDate.hashCode +
        ticket.hashCode +
        user.hashCode;

  factory TicketVoteDTO.fromJson(Map<String, dynamic> json) => _$TicketVoteDTOFromJson(json);

  Map<String, dynamic> toJson() => _$TicketVoteDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum TicketVoteDTOVoteTypeEnum {
@JsonValue(r'UPVOTE')
UPVOTE(r'UPVOTE'),
@JsonValue(r'DOWNVOTE')
DOWNVOTE(r'DOWNVOTE');

const TicketVoteDTOVoteTypeEnum(this.value);

final String value;

@override
String toString() => value;
}


