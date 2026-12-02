//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'point_transaction_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PointTransactionDTO {
  /// Returns a new [PointTransactionDTO] instance.
  PointTransactionDTO({

     this.id,

    required  this.points,

    required  this.reason,

    required  this.earnedDate,

     this.referenceId,

    required  this.user,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'points',
    required: true,
    includeIfNull: false,
  )


  final int points;



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final PointTransactionDTOReasonEnum reason;



  @JsonKey(
    
    name: r'earnedDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime earnedDate;



  @JsonKey(
    
    name: r'referenceId',
    required: false,
    includeIfNull: false,
  )


  final int? referenceId;



  @JsonKey(
    
    name: r'user',
    required: true,
    includeIfNull: false,
  )


  final UserDTO user;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PointTransactionDTO &&
      other.id == id &&
      other.points == points &&
      other.reason == reason &&
      other.earnedDate == earnedDate &&
      other.referenceId == referenceId &&
      other.user == user;

    @override
    int get hashCode =>
        id.hashCode +
        points.hashCode +
        reason.hashCode +
        earnedDate.hashCode +
        referenceId.hashCode +
        user.hashCode;

  factory PointTransactionDTO.fromJson(Map<String, dynamic> json) => _$PointTransactionDTOFromJson(json);

  Map<String, dynamic> toJson() => _$PointTransactionDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum PointTransactionDTOReasonEnum {
@JsonValue(r'COMPLAINT_REGISTERED')
COMPLAINT_REGISTERED(r'COMPLAINT_REGISTERED'),
@JsonValue(r'TASK_COMMITTED')
TASK_COMMITTED(r'TASK_COMMITTED'),
@JsonValue(r'WORK_INVOLVED')
WORK_INVOLVED(r'WORK_INVOLVED'),
@JsonValue(r'WORK_COMPLETED')
WORK_COMPLETED(r'WORK_COMPLETED'),
@JsonValue(r'PROPOSAL_CREATED')
PROPOSAL_CREATED(r'PROPOSAL_CREATED'),
@JsonValue(r'AUDIT_VERIFIED')
AUDIT_VERIFIED(r'AUDIT_VERIFIED'),
@JsonValue(r'CIVIC_VOTE_CAST')
CIVIC_VOTE_CAST(r'CIVIC_VOTE_CAST');

const PointTransactionDTOReasonEnum(this.value);

final String value;

@override
String toString() => value;
}


