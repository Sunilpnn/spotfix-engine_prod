//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/ticket_dto.dart';
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ticket_status_history_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TicketStatusHistoryDTO {
  /// Returns a new [TicketStatusHistoryDTO] instance.
  TicketStatusHistoryDTO({

     this.id,

    required  this.oldStatus,

    required  this.newStatus,

    required  this.changedDate,

    required  this.ticket,

    required  this.changedBy,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'oldStatus',
    required: true,
    includeIfNull: false,
  )


  final TicketStatusHistoryDTOOldStatusEnum oldStatus;



  @JsonKey(
    
    name: r'newStatus',
    required: true,
    includeIfNull: false,
  )


  final TicketStatusHistoryDTONewStatusEnum newStatus;



  @JsonKey(
    
    name: r'changedDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime changedDate;



  @JsonKey(
    
    name: r'ticket',
    required: true,
    includeIfNull: false,
  )


  final TicketDTO ticket;



  @JsonKey(
    
    name: r'changedBy',
    required: true,
    includeIfNull: false,
  )


  final UserDTO changedBy;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TicketStatusHistoryDTO &&
      other.id == id &&
      other.oldStatus == oldStatus &&
      other.newStatus == newStatus &&
      other.changedDate == changedDate &&
      other.ticket == ticket &&
      other.changedBy == changedBy;

    @override
    int get hashCode =>
        id.hashCode +
        oldStatus.hashCode +
        newStatus.hashCode +
        changedDate.hashCode +
        ticket.hashCode +
        changedBy.hashCode;

  factory TicketStatusHistoryDTO.fromJson(Map<String, dynamic> json) => _$TicketStatusHistoryDTOFromJson(json);

  Map<String, dynamic> toJson() => _$TicketStatusHistoryDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum TicketStatusHistoryDTOOldStatusEnum {
@JsonValue(r'OPEN')
OPEN(r'OPEN'),
@JsonValue(r'UNDER_REVIEW')
UNDER_REVIEW(r'UNDER_REVIEW'),
@JsonValue(r'APPROVED')
APPROVED(r'APPROVED'),
@JsonValue(r'ASSIGNED')
ASSIGNED(r'ASSIGNED'),
@JsonValue(r'IN_PROGRESS')
IN_PROGRESS(r'IN_PROGRESS'),
@JsonValue(r'RESOLVED')
RESOLVED(r'RESOLVED'),
@JsonValue(r'REJECTED')
REJECTED(r'REJECTED'),
@JsonValue(r'CLOSED')
CLOSED(r'CLOSED');

const TicketStatusHistoryDTOOldStatusEnum(this.value);

final String value;

@override
String toString() => value;
}



enum TicketStatusHistoryDTONewStatusEnum {
@JsonValue(r'OPEN')
OPEN(r'OPEN'),
@JsonValue(r'UNDER_REVIEW')
UNDER_REVIEW(r'UNDER_REVIEW'),
@JsonValue(r'APPROVED')
APPROVED(r'APPROVED'),
@JsonValue(r'ASSIGNED')
ASSIGNED(r'ASSIGNED'),
@JsonValue(r'IN_PROGRESS')
IN_PROGRESS(r'IN_PROGRESS'),
@JsonValue(r'RESOLVED')
RESOLVED(r'RESOLVED'),
@JsonValue(r'REJECTED')
REJECTED(r'REJECTED'),
@JsonValue(r'CLOSED')
CLOSED(r'CLOSED');

const TicketStatusHistoryDTONewStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


