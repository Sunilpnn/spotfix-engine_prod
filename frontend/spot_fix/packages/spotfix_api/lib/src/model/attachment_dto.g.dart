// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AttachmentDTOCWProxy {
  AttachmentDTO id(int? id);

  AttachmentDTO attachmentType(AttachmentDTOAttachmentTypeEnum attachmentType);

  AttachmentDTO fileName(String fileName);

  AttachmentDTO filePath(String filePath);

  AttachmentDTO fileType(String? fileType);

  AttachmentDTO fileSize(int? fileSize);

  AttachmentDTO checksum(String? checksum);

  AttachmentDTO uploadedDate(DateTime uploadedDate);

  AttachmentDTO file(String? file);

  AttachmentDTO fileContentType(String? fileContentType);

  AttachmentDTO transcript(String? transcript);

  AttachmentDTO durationSeconds(int? durationSeconds);

  AttachmentDTO language(String? language);

  AttachmentDTO deleted(bool deleted);

  AttachmentDTO updatedDate(DateTime? updatedDate);

  AttachmentDTO deletedDate(DateTime? deletedDate);

  AttachmentDTO ticket(TicketDTO? ticket);

  AttachmentDTO wardProposal(WardProposalDTO? wardProposal);

  AttachmentDTO milestoneAudit(MilestoneAuditDTO? milestoneAudit);

  AttachmentDTO uploadedBy(UserDTO uploadedBy);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AttachmentDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AttachmentDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  AttachmentDTO call({
    int? id,
    AttachmentDTOAttachmentTypeEnum attachmentType,
    String fileName,
    String filePath,
    String? fileType,
    int? fileSize,
    String? checksum,
    DateTime uploadedDate,
    String? file,
    String? fileContentType,
    String? transcript,
    int? durationSeconds,
    String? language,
    bool deleted,
    DateTime? updatedDate,
    DateTime? deletedDate,
    TicketDTO? ticket,
    WardProposalDTO? wardProposal,
    MilestoneAuditDTO? milestoneAudit,
    UserDTO uploadedBy,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAttachmentDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAttachmentDTO.copyWith.fieldName(...)`
class _$AttachmentDTOCWProxyImpl implements _$AttachmentDTOCWProxy {
  const _$AttachmentDTOCWProxyImpl(this._value);

  final AttachmentDTO _value;

  @override
  AttachmentDTO id(int? id) => this(id: id);

  @override
  AttachmentDTO attachmentType(
    AttachmentDTOAttachmentTypeEnum attachmentType,
  ) => this(attachmentType: attachmentType);

  @override
  AttachmentDTO fileName(String fileName) => this(fileName: fileName);

  @override
  AttachmentDTO filePath(String filePath) => this(filePath: filePath);

  @override
  AttachmentDTO fileType(String? fileType) => this(fileType: fileType);

  @override
  AttachmentDTO fileSize(int? fileSize) => this(fileSize: fileSize);

  @override
  AttachmentDTO checksum(String? checksum) => this(checksum: checksum);

  @override
  AttachmentDTO uploadedDate(DateTime uploadedDate) =>
      this(uploadedDate: uploadedDate);

  @override
  AttachmentDTO file(String? file) => this(file: file);

  @override
  AttachmentDTO fileContentType(String? fileContentType) =>
      this(fileContentType: fileContentType);

  @override
  AttachmentDTO transcript(String? transcript) => this(transcript: transcript);

  @override
  AttachmentDTO durationSeconds(int? durationSeconds) =>
      this(durationSeconds: durationSeconds);

  @override
  AttachmentDTO language(String? language) => this(language: language);

  @override
  AttachmentDTO deleted(bool deleted) => this(deleted: deleted);

  @override
  AttachmentDTO updatedDate(DateTime? updatedDate) =>
      this(updatedDate: updatedDate);

  @override
  AttachmentDTO deletedDate(DateTime? deletedDate) =>
      this(deletedDate: deletedDate);

  @override
  AttachmentDTO ticket(TicketDTO? ticket) => this(ticket: ticket);

  @override
  AttachmentDTO wardProposal(WardProposalDTO? wardProposal) =>
      this(wardProposal: wardProposal);

  @override
  AttachmentDTO milestoneAudit(MilestoneAuditDTO? milestoneAudit) =>
      this(milestoneAudit: milestoneAudit);

  @override
  AttachmentDTO uploadedBy(UserDTO uploadedBy) => this(uploadedBy: uploadedBy);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AttachmentDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AttachmentDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  AttachmentDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? attachmentType = const $CopyWithPlaceholder(),
    Object? fileName = const $CopyWithPlaceholder(),
    Object? filePath = const $CopyWithPlaceholder(),
    Object? fileType = const $CopyWithPlaceholder(),
    Object? fileSize = const $CopyWithPlaceholder(),
    Object? checksum = const $CopyWithPlaceholder(),
    Object? uploadedDate = const $CopyWithPlaceholder(),
    Object? file = const $CopyWithPlaceholder(),
    Object? fileContentType = const $CopyWithPlaceholder(),
    Object? transcript = const $CopyWithPlaceholder(),
    Object? durationSeconds = const $CopyWithPlaceholder(),
    Object? language = const $CopyWithPlaceholder(),
    Object? deleted = const $CopyWithPlaceholder(),
    Object? updatedDate = const $CopyWithPlaceholder(),
    Object? deletedDate = const $CopyWithPlaceholder(),
    Object? ticket = const $CopyWithPlaceholder(),
    Object? wardProposal = const $CopyWithPlaceholder(),
    Object? milestoneAudit = const $CopyWithPlaceholder(),
    Object? uploadedBy = const $CopyWithPlaceholder(),
  }) {
    return AttachmentDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      attachmentType: attachmentType == const $CopyWithPlaceholder()
          ? _value.attachmentType
          // ignore: cast_nullable_to_non_nullable
          : attachmentType as AttachmentDTOAttachmentTypeEnum,
      fileName: fileName == const $CopyWithPlaceholder()
          ? _value.fileName
          // ignore: cast_nullable_to_non_nullable
          : fileName as String,
      filePath: filePath == const $CopyWithPlaceholder()
          ? _value.filePath
          // ignore: cast_nullable_to_non_nullable
          : filePath as String,
      fileType: fileType == const $CopyWithPlaceholder()
          ? _value.fileType
          // ignore: cast_nullable_to_non_nullable
          : fileType as String?,
      fileSize: fileSize == const $CopyWithPlaceholder()
          ? _value.fileSize
          // ignore: cast_nullable_to_non_nullable
          : fileSize as int?,
      checksum: checksum == const $CopyWithPlaceholder()
          ? _value.checksum
          // ignore: cast_nullable_to_non_nullable
          : checksum as String?,
      uploadedDate: uploadedDate == const $CopyWithPlaceholder()
          ? _value.uploadedDate
          // ignore: cast_nullable_to_non_nullable
          : uploadedDate as DateTime,
      file: file == const $CopyWithPlaceholder()
          ? _value.file
          // ignore: cast_nullable_to_non_nullable
          : file as String?,
      fileContentType: fileContentType == const $CopyWithPlaceholder()
          ? _value.fileContentType
          // ignore: cast_nullable_to_non_nullable
          : fileContentType as String?,
      transcript: transcript == const $CopyWithPlaceholder()
          ? _value.transcript
          // ignore: cast_nullable_to_non_nullable
          : transcript as String?,
      durationSeconds: durationSeconds == const $CopyWithPlaceholder()
          ? _value.durationSeconds
          // ignore: cast_nullable_to_non_nullable
          : durationSeconds as int?,
      language: language == const $CopyWithPlaceholder()
          ? _value.language
          // ignore: cast_nullable_to_non_nullable
          : language as String?,
      deleted: deleted == const $CopyWithPlaceholder()
          ? _value.deleted
          // ignore: cast_nullable_to_non_nullable
          : deleted as bool,
      updatedDate: updatedDate == const $CopyWithPlaceholder()
          ? _value.updatedDate
          // ignore: cast_nullable_to_non_nullable
          : updatedDate as DateTime?,
      deletedDate: deletedDate == const $CopyWithPlaceholder()
          ? _value.deletedDate
          // ignore: cast_nullable_to_non_nullable
          : deletedDate as DateTime?,
      ticket: ticket == const $CopyWithPlaceholder()
          ? _value.ticket
          // ignore: cast_nullable_to_non_nullable
          : ticket as TicketDTO?,
      wardProposal: wardProposal == const $CopyWithPlaceholder()
          ? _value.wardProposal
          // ignore: cast_nullable_to_non_nullable
          : wardProposal as WardProposalDTO?,
      milestoneAudit: milestoneAudit == const $CopyWithPlaceholder()
          ? _value.milestoneAudit
          // ignore: cast_nullable_to_non_nullable
          : milestoneAudit as MilestoneAuditDTO?,
      uploadedBy: uploadedBy == const $CopyWithPlaceholder()
          ? _value.uploadedBy
          // ignore: cast_nullable_to_non_nullable
          : uploadedBy as UserDTO,
    );
  }
}

extension $AttachmentDTOCopyWith on AttachmentDTO {
  /// Returns a callable class that can be used as follows: `instanceOfAttachmentDTO.copyWith(...)` or like so:`instanceOfAttachmentDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AttachmentDTOCWProxy get copyWith => _$AttachmentDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttachmentDTO _$AttachmentDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AttachmentDTO', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'attachmentType',
          'fileName',
          'filePath',
          'uploadedDate',
          'deleted',
          'uploadedBy',
        ],
      );
      final val = AttachmentDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        attachmentType: $checkedConvert(
          'attachmentType',
          (v) => $enumDecode(_$AttachmentDTOAttachmentTypeEnumEnumMap, v),
        ),
        fileName: $checkedConvert('fileName', (v) => v as String),
        filePath: $checkedConvert('filePath', (v) => v as String),
        fileType: $checkedConvert('fileType', (v) => v as String?),
        fileSize: $checkedConvert('fileSize', (v) => (v as num?)?.toInt()),
        checksum: $checkedConvert('checksum', (v) => v as String?),
        uploadedDate: $checkedConvert(
          'uploadedDate',
          (v) => DateTime.parse(v as String),
        ),
        file: $checkedConvert('file', (v) => v as String?),
        fileContentType: $checkedConvert(
          'fileContentType',
          (v) => v as String?,
        ),
        transcript: $checkedConvert('transcript', (v) => v as String?),
        durationSeconds: $checkedConvert(
          'durationSeconds',
          (v) => (v as num?)?.toInt(),
        ),
        language: $checkedConvert('language', (v) => v as String?),
        deleted: $checkedConvert('deleted', (v) => v as bool),
        updatedDate: $checkedConvert(
          'updatedDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        deletedDate: $checkedConvert(
          'deletedDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        ticket: $checkedConvert(
          'ticket',
          (v) =>
              v == null ? null : TicketDTO.fromJson(v as Map<String, dynamic>),
        ),
        wardProposal: $checkedConvert(
          'wardProposal',
          (v) => v == null
              ? null
              : WardProposalDTO.fromJson(v as Map<String, dynamic>),
        ),
        milestoneAudit: $checkedConvert(
          'milestoneAudit',
          (v) => v == null
              ? null
              : MilestoneAuditDTO.fromJson(v as Map<String, dynamic>),
        ),
        uploadedBy: $checkedConvert(
          'uploadedBy',
          (v) => UserDTO.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AttachmentDTOToJson(AttachmentDTO instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'attachmentType':
          _$AttachmentDTOAttachmentTypeEnumEnumMap[instance.attachmentType]!,
      'fileName': instance.fileName,
      'filePath': instance.filePath,
      'fileType': ?instance.fileType,
      'fileSize': ?instance.fileSize,
      'checksum': ?instance.checksum,
      'uploadedDate': instance.uploadedDate.toIso8601String(),
      'file': ?instance.file,
      'fileContentType': ?instance.fileContentType,
      'transcript': ?instance.transcript,
      'durationSeconds': ?instance.durationSeconds,
      'language': ?instance.language,
      'deleted': instance.deleted,
      'updatedDate': ?instance.updatedDate?.toIso8601String(),
      'deletedDate': ?instance.deletedDate?.toIso8601String(),
      'ticket': ?instance.ticket?.toJson(),
      'wardProposal': ?instance.wardProposal?.toJson(),
      'milestoneAudit': ?instance.milestoneAudit?.toJson(),
      'uploadedBy': instance.uploadedBy.toJson(),
    };

const _$AttachmentDTOAttachmentTypeEnumEnumMap = {
  AttachmentDTOAttachmentTypeEnum.IMAGE: 'IMAGE',
  AttachmentDTOAttachmentTypeEnum.VIDEO: 'VIDEO',
  AttachmentDTOAttachmentTypeEnum.AUDIO: 'AUDIO',
  AttachmentDTOAttachmentTypeEnum.PDF: 'PDF',
  AttachmentDTOAttachmentTypeEnum.DOCUMENT: 'DOCUMENT',
  AttachmentDTOAttachmentTypeEnum.CONTRACTOR_UPDATE: 'CONTRACTOR_UPDATE',
  AttachmentDTOAttachmentTypeEnum.COMPLETION_REPORT: 'COMPLETION_REPORT',
  AttachmentDTOAttachmentTypeEnum.AUDIT_PROOF: 'AUDIT_PROOF',
};
