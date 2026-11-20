// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AttachmentDTOAttachmentTypeEnum _$attachmentDTOAttachmentTypeEnum_IMAGE =
    const AttachmentDTOAttachmentTypeEnum._('IMAGE');
const AttachmentDTOAttachmentTypeEnum _$attachmentDTOAttachmentTypeEnum_VIDEO =
    const AttachmentDTOAttachmentTypeEnum._('VIDEO');
const AttachmentDTOAttachmentTypeEnum _$attachmentDTOAttachmentTypeEnum_AUDIO =
    const AttachmentDTOAttachmentTypeEnum._('AUDIO');
const AttachmentDTOAttachmentTypeEnum _$attachmentDTOAttachmentTypeEnum_PDF =
    const AttachmentDTOAttachmentTypeEnum._('PDF');
const AttachmentDTOAttachmentTypeEnum
    _$attachmentDTOAttachmentTypeEnum_DOCUMENT =
    const AttachmentDTOAttachmentTypeEnum._('DOCUMENT');
const AttachmentDTOAttachmentTypeEnum
    _$attachmentDTOAttachmentTypeEnum_CONTRACTOR_UPDATE =
    const AttachmentDTOAttachmentTypeEnum._('CONTRACTOR_UPDATE');
const AttachmentDTOAttachmentTypeEnum
    _$attachmentDTOAttachmentTypeEnum_COMPLETION_REPORT =
    const AttachmentDTOAttachmentTypeEnum._('COMPLETION_REPORT');
const AttachmentDTOAttachmentTypeEnum
    _$attachmentDTOAttachmentTypeEnum_AUDIT_PROOF =
    const AttachmentDTOAttachmentTypeEnum._('AUDIT_PROOF');

AttachmentDTOAttachmentTypeEnum _$attachmentDTOAttachmentTypeEnumValueOf(
    String name) {
  switch (name) {
    case 'IMAGE':
      return _$attachmentDTOAttachmentTypeEnum_IMAGE;
    case 'VIDEO':
      return _$attachmentDTOAttachmentTypeEnum_VIDEO;
    case 'AUDIO':
      return _$attachmentDTOAttachmentTypeEnum_AUDIO;
    case 'PDF':
      return _$attachmentDTOAttachmentTypeEnum_PDF;
    case 'DOCUMENT':
      return _$attachmentDTOAttachmentTypeEnum_DOCUMENT;
    case 'CONTRACTOR_UPDATE':
      return _$attachmentDTOAttachmentTypeEnum_CONTRACTOR_UPDATE;
    case 'COMPLETION_REPORT':
      return _$attachmentDTOAttachmentTypeEnum_COMPLETION_REPORT;
    case 'AUDIT_PROOF':
      return _$attachmentDTOAttachmentTypeEnum_AUDIT_PROOF;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AttachmentDTOAttachmentTypeEnum>
    _$attachmentDTOAttachmentTypeEnumValues = BuiltSet<
        AttachmentDTOAttachmentTypeEnum>(const <AttachmentDTOAttachmentTypeEnum>[
  _$attachmentDTOAttachmentTypeEnum_IMAGE,
  _$attachmentDTOAttachmentTypeEnum_VIDEO,
  _$attachmentDTOAttachmentTypeEnum_AUDIO,
  _$attachmentDTOAttachmentTypeEnum_PDF,
  _$attachmentDTOAttachmentTypeEnum_DOCUMENT,
  _$attachmentDTOAttachmentTypeEnum_CONTRACTOR_UPDATE,
  _$attachmentDTOAttachmentTypeEnum_COMPLETION_REPORT,
  _$attachmentDTOAttachmentTypeEnum_AUDIT_PROOF,
]);

Serializer<AttachmentDTOAttachmentTypeEnum>
    _$attachmentDTOAttachmentTypeEnumSerializer =
    _$AttachmentDTOAttachmentTypeEnumSerializer();

class _$AttachmentDTOAttachmentTypeEnumSerializer
    implements PrimitiveSerializer<AttachmentDTOAttachmentTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'IMAGE': 'IMAGE',
    'VIDEO': 'VIDEO',
    'AUDIO': 'AUDIO',
    'PDF': 'PDF',
    'DOCUMENT': 'DOCUMENT',
    'CONTRACTOR_UPDATE': 'CONTRACTOR_UPDATE',
    'COMPLETION_REPORT': 'COMPLETION_REPORT',
    'AUDIT_PROOF': 'AUDIT_PROOF',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'IMAGE': 'IMAGE',
    'VIDEO': 'VIDEO',
    'AUDIO': 'AUDIO',
    'PDF': 'PDF',
    'DOCUMENT': 'DOCUMENT',
    'CONTRACTOR_UPDATE': 'CONTRACTOR_UPDATE',
    'COMPLETION_REPORT': 'COMPLETION_REPORT',
    'AUDIT_PROOF': 'AUDIT_PROOF',
  };

  @override
  final Iterable<Type> types = const <Type>[AttachmentDTOAttachmentTypeEnum];
  @override
  final String wireName = 'AttachmentDTOAttachmentTypeEnum';

  @override
  Object serialize(
          Serializers serializers, AttachmentDTOAttachmentTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AttachmentDTOAttachmentTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AttachmentDTOAttachmentTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AttachmentDTO extends AttachmentDTO {
  @override
  final int? id;
  @override
  final AttachmentDTOAttachmentTypeEnum attachmentType;
  @override
  final String fileName;
  @override
  final String filePath;
  @override
  final String? fileType;
  @override
  final int? fileSize;
  @override
  final String? checksum;
  @override
  final DateTime uploadedDate;
  @override
  final String? file;
  @override
  final String? fileContentType;
  @override
  final String? transcript;
  @override
  final int? durationSeconds;
  @override
  final String? language;
  @override
  final bool deleted;
  @override
  final DateTime? updatedDate;
  @override
  final DateTime? deletedDate;
  @override
  final TicketDTO? ticket;
  @override
  final WardProposalDTO? wardProposal;
  @override
  final MilestoneAuditDTO? milestoneAudit;
  @override
  final UserDTO uploadedBy;

  factory _$AttachmentDTO([void Function(AttachmentDTOBuilder)? updates]) =>
      (AttachmentDTOBuilder()..update(updates))._build();

  _$AttachmentDTO._(
      {this.id,
      required this.attachmentType,
      required this.fileName,
      required this.filePath,
      this.fileType,
      this.fileSize,
      this.checksum,
      required this.uploadedDate,
      this.file,
      this.fileContentType,
      this.transcript,
      this.durationSeconds,
      this.language,
      required this.deleted,
      this.updatedDate,
      this.deletedDate,
      this.ticket,
      this.wardProposal,
      this.milestoneAudit,
      required this.uploadedBy})
      : super._();
  @override
  AttachmentDTO rebuild(void Function(AttachmentDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AttachmentDTOBuilder toBuilder() => AttachmentDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AttachmentDTO &&
        id == other.id &&
        attachmentType == other.attachmentType &&
        fileName == other.fileName &&
        filePath == other.filePath &&
        fileType == other.fileType &&
        fileSize == other.fileSize &&
        checksum == other.checksum &&
        uploadedDate == other.uploadedDate &&
        file == other.file &&
        fileContentType == other.fileContentType &&
        transcript == other.transcript &&
        durationSeconds == other.durationSeconds &&
        language == other.language &&
        deleted == other.deleted &&
        updatedDate == other.updatedDate &&
        deletedDate == other.deletedDate &&
        ticket == other.ticket &&
        wardProposal == other.wardProposal &&
        milestoneAudit == other.milestoneAudit &&
        uploadedBy == other.uploadedBy;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, attachmentType.hashCode);
    _$hash = $jc(_$hash, fileName.hashCode);
    _$hash = $jc(_$hash, filePath.hashCode);
    _$hash = $jc(_$hash, fileType.hashCode);
    _$hash = $jc(_$hash, fileSize.hashCode);
    _$hash = $jc(_$hash, checksum.hashCode);
    _$hash = $jc(_$hash, uploadedDate.hashCode);
    _$hash = $jc(_$hash, file.hashCode);
    _$hash = $jc(_$hash, fileContentType.hashCode);
    _$hash = $jc(_$hash, transcript.hashCode);
    _$hash = $jc(_$hash, durationSeconds.hashCode);
    _$hash = $jc(_$hash, language.hashCode);
    _$hash = $jc(_$hash, deleted.hashCode);
    _$hash = $jc(_$hash, updatedDate.hashCode);
    _$hash = $jc(_$hash, deletedDate.hashCode);
    _$hash = $jc(_$hash, ticket.hashCode);
    _$hash = $jc(_$hash, wardProposal.hashCode);
    _$hash = $jc(_$hash, milestoneAudit.hashCode);
    _$hash = $jc(_$hash, uploadedBy.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AttachmentDTO')
          ..add('id', id)
          ..add('attachmentType', attachmentType)
          ..add('fileName', fileName)
          ..add('filePath', filePath)
          ..add('fileType', fileType)
          ..add('fileSize', fileSize)
          ..add('checksum', checksum)
          ..add('uploadedDate', uploadedDate)
          ..add('file', file)
          ..add('fileContentType', fileContentType)
          ..add('transcript', transcript)
          ..add('durationSeconds', durationSeconds)
          ..add('language', language)
          ..add('deleted', deleted)
          ..add('updatedDate', updatedDate)
          ..add('deletedDate', deletedDate)
          ..add('ticket', ticket)
          ..add('wardProposal', wardProposal)
          ..add('milestoneAudit', milestoneAudit)
          ..add('uploadedBy', uploadedBy))
        .toString();
  }
}

class AttachmentDTOBuilder
    implements Builder<AttachmentDTO, AttachmentDTOBuilder> {
  _$AttachmentDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  AttachmentDTOAttachmentTypeEnum? _attachmentType;
  AttachmentDTOAttachmentTypeEnum? get attachmentType => _$this._attachmentType;
  set attachmentType(AttachmentDTOAttachmentTypeEnum? attachmentType) =>
      _$this._attachmentType = attachmentType;

  String? _fileName;
  String? get fileName => _$this._fileName;
  set fileName(String? fileName) => _$this._fileName = fileName;

  String? _filePath;
  String? get filePath => _$this._filePath;
  set filePath(String? filePath) => _$this._filePath = filePath;

  String? _fileType;
  String? get fileType => _$this._fileType;
  set fileType(String? fileType) => _$this._fileType = fileType;

  int? _fileSize;
  int? get fileSize => _$this._fileSize;
  set fileSize(int? fileSize) => _$this._fileSize = fileSize;

  String? _checksum;
  String? get checksum => _$this._checksum;
  set checksum(String? checksum) => _$this._checksum = checksum;

  DateTime? _uploadedDate;
  DateTime? get uploadedDate => _$this._uploadedDate;
  set uploadedDate(DateTime? uploadedDate) =>
      _$this._uploadedDate = uploadedDate;

  String? _file;
  String? get file => _$this._file;
  set file(String? file) => _$this._file = file;

  String? _fileContentType;
  String? get fileContentType => _$this._fileContentType;
  set fileContentType(String? fileContentType) =>
      _$this._fileContentType = fileContentType;

  String? _transcript;
  String? get transcript => _$this._transcript;
  set transcript(String? transcript) => _$this._transcript = transcript;

  int? _durationSeconds;
  int? get durationSeconds => _$this._durationSeconds;
  set durationSeconds(int? durationSeconds) =>
      _$this._durationSeconds = durationSeconds;

  String? _language;
  String? get language => _$this._language;
  set language(String? language) => _$this._language = language;

  bool? _deleted;
  bool? get deleted => _$this._deleted;
  set deleted(bool? deleted) => _$this._deleted = deleted;

  DateTime? _updatedDate;
  DateTime? get updatedDate => _$this._updatedDate;
  set updatedDate(DateTime? updatedDate) => _$this._updatedDate = updatedDate;

  DateTime? _deletedDate;
  DateTime? get deletedDate => _$this._deletedDate;
  set deletedDate(DateTime? deletedDate) => _$this._deletedDate = deletedDate;

  TicketDTOBuilder? _ticket;
  TicketDTOBuilder get ticket => _$this._ticket ??= TicketDTOBuilder();
  set ticket(TicketDTOBuilder? ticket) => _$this._ticket = ticket;

  WardProposalDTOBuilder? _wardProposal;
  WardProposalDTOBuilder get wardProposal =>
      _$this._wardProposal ??= WardProposalDTOBuilder();
  set wardProposal(WardProposalDTOBuilder? wardProposal) =>
      _$this._wardProposal = wardProposal;

  MilestoneAuditDTOBuilder? _milestoneAudit;
  MilestoneAuditDTOBuilder get milestoneAudit =>
      _$this._milestoneAudit ??= MilestoneAuditDTOBuilder();
  set milestoneAudit(MilestoneAuditDTOBuilder? milestoneAudit) =>
      _$this._milestoneAudit = milestoneAudit;

  UserDTOBuilder? _uploadedBy;
  UserDTOBuilder get uploadedBy => _$this._uploadedBy ??= UserDTOBuilder();
  set uploadedBy(UserDTOBuilder? uploadedBy) => _$this._uploadedBy = uploadedBy;

  AttachmentDTOBuilder() {
    AttachmentDTO._defaults(this);
  }

  AttachmentDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _attachmentType = $v.attachmentType;
      _fileName = $v.fileName;
      _filePath = $v.filePath;
      _fileType = $v.fileType;
      _fileSize = $v.fileSize;
      _checksum = $v.checksum;
      _uploadedDate = $v.uploadedDate;
      _file = $v.file;
      _fileContentType = $v.fileContentType;
      _transcript = $v.transcript;
      _durationSeconds = $v.durationSeconds;
      _language = $v.language;
      _deleted = $v.deleted;
      _updatedDate = $v.updatedDate;
      _deletedDate = $v.deletedDate;
      _ticket = $v.ticket?.toBuilder();
      _wardProposal = $v.wardProposal?.toBuilder();
      _milestoneAudit = $v.milestoneAudit?.toBuilder();
      _uploadedBy = $v.uploadedBy.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AttachmentDTO other) {
    _$v = other as _$AttachmentDTO;
  }

  @override
  void update(void Function(AttachmentDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AttachmentDTO build() => _build();

  _$AttachmentDTO _build() {
    _$AttachmentDTO _$result;
    try {
      _$result = _$v ??
          _$AttachmentDTO._(
            id: id,
            attachmentType: BuiltValueNullFieldError.checkNotNull(
                attachmentType, r'AttachmentDTO', 'attachmentType'),
            fileName: BuiltValueNullFieldError.checkNotNull(
                fileName, r'AttachmentDTO', 'fileName'),
            filePath: BuiltValueNullFieldError.checkNotNull(
                filePath, r'AttachmentDTO', 'filePath'),
            fileType: fileType,
            fileSize: fileSize,
            checksum: checksum,
            uploadedDate: BuiltValueNullFieldError.checkNotNull(
                uploadedDate, r'AttachmentDTO', 'uploadedDate'),
            file: file,
            fileContentType: fileContentType,
            transcript: transcript,
            durationSeconds: durationSeconds,
            language: language,
            deleted: BuiltValueNullFieldError.checkNotNull(
                deleted, r'AttachmentDTO', 'deleted'),
            updatedDate: updatedDate,
            deletedDate: deletedDate,
            ticket: _ticket?.build(),
            wardProposal: _wardProposal?.build(),
            milestoneAudit: _milestoneAudit?.build(),
            uploadedBy: uploadedBy.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'ticket';
        _ticket?.build();
        _$failedField = 'wardProposal';
        _wardProposal?.build();
        _$failedField = 'milestoneAudit';
        _milestoneAudit?.build();
        _$failedField = 'uploadedBy';
        uploadedBy.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AttachmentDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
