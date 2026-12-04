//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/ticket_dto.dart';
import 'package:spotfix_api/src/model/ward_proposal_dto.dart';
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'comment_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CommentDTO {
  /// Returns a new [CommentDTO] instance.
  CommentDTO({

     this.id,

     this.title,

     this.content,

    required  this.createdDate,

     this.updatedDate,

    required  this.deleted,

     this.deletedDate,

     this.ticket,

     this.wardProposal,

    required  this.user,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'content',
    required: false,
    includeIfNull: false,
  )


  final String? content;



  @JsonKey(
    
    name: r'createdDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdDate;



  @JsonKey(
    
    name: r'updatedDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? updatedDate;



  @JsonKey(
    
    name: r'deleted',
    required: true,
    includeIfNull: false,
  )


  final bool deleted;



  @JsonKey(
    
    name: r'deletedDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? deletedDate;



  @JsonKey(
    
    name: r'ticket',
    required: false,
    includeIfNull: false,
  )


  final TicketDTO? ticket;



  @JsonKey(
    
    name: r'wardProposal',
    required: false,
    includeIfNull: false,
  )


  final WardProposalDTO? wardProposal;



  @JsonKey(
    
    name: r'user',
    required: true,
    includeIfNull: false,
  )


  final UserDTO user;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CommentDTO &&
      other.id == id &&
      other.title == title &&
      other.content == content &&
      other.createdDate == createdDate &&
      other.updatedDate == updatedDate &&
      other.deleted == deleted &&
      other.deletedDate == deletedDate &&
      other.ticket == ticket &&
      other.wardProposal == wardProposal &&
      other.user == user;

    @override
    int get hashCode =>
        id.hashCode +
        title.hashCode +
        content.hashCode +
        createdDate.hashCode +
        updatedDate.hashCode +
        deleted.hashCode +
        deletedDate.hashCode +
        ticket.hashCode +
        wardProposal.hashCode +
        user.hashCode;

  factory CommentDTO.fromJson(Map<String, dynamic> json) => _$CommentDTOFromJson(json);

  Map<String, dynamic> toJson() => _$CommentDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

