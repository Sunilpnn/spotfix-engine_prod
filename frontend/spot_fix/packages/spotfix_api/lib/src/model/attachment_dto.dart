//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/ticket_dto.dart';
import 'package:spotfix_api/src/model/ward_proposal_dto.dart';
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:spotfix_api/src/model/milestone_audit_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'attachment_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AttachmentDTO {
  /// Returns a new [AttachmentDTO] instance.
  AttachmentDTO({

     this.id,

    required  this.attachmentType,

    required  this.fileName,

    required  this.filePath,

     this.fileType,

     this.fileSize,

     this.checksum,

    required  this.uploadedDate,

     this.file,

     this.fileContentType,

     this.transcript,

     this.durationSeconds,

     this.language,

    required  this.deleted,

     this.updatedDate,

     this.deletedDate,

     this.ticket,

     this.wardProposal,

     this.milestoneAudit,

    required  this.uploadedBy,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'attachmentType',
    required: true,
    includeIfNull: false,
  )


  final AttachmentDTOAttachmentTypeEnum attachmentType;



  @JsonKey(
    
    name: r'fileName',
    required: true,
    includeIfNull: false,
  )


  final String fileName;



  @JsonKey(
    
    name: r'filePath',
    required: true,
    includeIfNull: false,
  )


  final String filePath;



  @JsonKey(
    
    name: r'fileType',
    required: false,
    includeIfNull: false,
  )


  final String? fileType;



          // minimum: 0
  @JsonKey(
    
    name: r'fileSize',
    required: false,
    includeIfNull: false,
  )


  final int? fileSize;



  @JsonKey(
    
    name: r'checksum',
    required: false,
    includeIfNull: false,
  )


  final String? checksum;



  @JsonKey(
    
    name: r'uploadedDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime uploadedDate;



  @JsonKey(
    
    name: r'file',
    required: false,
    includeIfNull: false,
  )


  final String? file;



  @JsonKey(
    
    name: r'fileContentType',
    required: false,
    includeIfNull: false,
  )


  final String? fileContentType;



  @JsonKey(
    
    name: r'transcript',
    required: false,
    includeIfNull: false,
  )


  final String? transcript;



          // minimum: 0
  @JsonKey(
    
    name: r'durationSeconds',
    required: false,
    includeIfNull: false,
  )


  final int? durationSeconds;



  @JsonKey(
    
    name: r'language',
    required: false,
    includeIfNull: false,
  )


  final String? language;



  @JsonKey(
    
    name: r'deleted',
    required: true,
    includeIfNull: false,
  )


  final bool deleted;



  @JsonKey(
    
    name: r'updatedDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? updatedDate;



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
    
    name: r'milestoneAudit',
    required: false,
    includeIfNull: false,
  )


  final MilestoneAuditDTO? milestoneAudit;



  @JsonKey(
    
    name: r'uploadedBy',
    required: true,
    includeIfNull: false,
  )


  final UserDTO uploadedBy;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AttachmentDTO &&
      other.id == id &&
      other.attachmentType == attachmentType &&
      other.fileName == fileName &&
      other.filePath == filePath &&
      other.fileType == fileType &&
      other.fileSize == fileSize &&
      other.checksum == checksum &&
      other.uploadedDate == uploadedDate &&
      other.file == file &&
      other.fileContentType == fileContentType &&
      other.transcript == transcript &&
      other.durationSeconds == durationSeconds &&
      other.language == language &&
      other.deleted == deleted &&
      other.updatedDate == updatedDate &&
      other.deletedDate == deletedDate &&
      other.ticket == ticket &&
      other.wardProposal == wardProposal &&
      other.milestoneAudit == milestoneAudit &&
      other.uploadedBy == uploadedBy;

    @override
    int get hashCode =>
        id.hashCode +
        attachmentType.hashCode +
        fileName.hashCode +
        filePath.hashCode +
        fileType.hashCode +
        fileSize.hashCode +
        checksum.hashCode +
        uploadedDate.hashCode +
        file.hashCode +
        fileContentType.hashCode +
        transcript.hashCode +
        durationSeconds.hashCode +
        language.hashCode +
        deleted.hashCode +
        updatedDate.hashCode +
        deletedDate.hashCode +
        ticket.hashCode +
        wardProposal.hashCode +
        milestoneAudit.hashCode +
        uploadedBy.hashCode;

  factory AttachmentDTO.fromJson(Map<String, dynamic> json) => _$AttachmentDTOFromJson(json);

  Map<String, dynamic> toJson() => _$AttachmentDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum AttachmentDTOAttachmentTypeEnum {
@JsonValue(r'IMAGE')
IMAGE(r'IMAGE'),
@JsonValue(r'VIDEO')
VIDEO(r'VIDEO'),
@JsonValue(r'AUDIO')
AUDIO(r'AUDIO'),
@JsonValue(r'PDF')
PDF(r'PDF'),
@JsonValue(r'DOCUMENT')
DOCUMENT(r'DOCUMENT'),
@JsonValue(r'CONTRACTOR_UPDATE')
CONTRACTOR_UPDATE(r'CONTRACTOR_UPDATE'),
@JsonValue(r'COMPLETION_REPORT')
COMPLETION_REPORT(r'COMPLETION_REPORT'),
@JsonValue(r'AUDIT_PROOF')
AUDIT_PROOF(r'AUDIT_PROOF');

const AttachmentDTOAttachmentTypeEnum(this.value);

final String value;

@override
String toString() => value;
}


