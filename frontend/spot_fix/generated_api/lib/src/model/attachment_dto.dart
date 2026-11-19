//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:openapi/src/model/ward_proposal_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/model/ticket_dto.dart';
import 'package:openapi/src/model/milestone_audit_dto.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'attachment_dto.g.dart';

/// AttachmentDTO
///
/// Properties:
/// * [id] 
/// * [attachmentType] 
/// * [fileName] 
/// * [filePath] 
/// * [fileType] 
/// * [fileSize] 
/// * [checksum] 
/// * [uploadedDate] 
/// * [file] 
/// * [fileContentType] 
/// * [transcript] 
/// * [durationSeconds] 
/// * [language] 
/// * [deleted] 
/// * [updatedDate] 
/// * [deletedDate] 
/// * [ticket] 
/// * [wardProposal] 
/// * [milestoneAudit] 
/// * [uploadedBy] 
@BuiltValue()
abstract class AttachmentDTO implements Built<AttachmentDTO, AttachmentDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'attachmentType')
  AttachmentDTOAttachmentTypeEnum get attachmentType;
  // enum attachmentTypeEnum {  IMAGE,  VIDEO,  AUDIO,  PDF,  DOCUMENT,  CONTRACTOR_UPDATE,  COMPLETION_REPORT,  AUDIT_PROOF,  };

  @BuiltValueField(wireName: r'fileName')
  String get fileName;

  @BuiltValueField(wireName: r'filePath')
  String get filePath;

  @BuiltValueField(wireName: r'fileType')
  String? get fileType;

  @BuiltValueField(wireName: r'fileSize')
  int? get fileSize;

  @BuiltValueField(wireName: r'checksum')
  String? get checksum;

  @BuiltValueField(wireName: r'uploadedDate')
  DateTime get uploadedDate;

  @BuiltValueField(wireName: r'file')
  String? get file;

  @BuiltValueField(wireName: r'fileContentType')
  String? get fileContentType;

  @BuiltValueField(wireName: r'transcript')
  String? get transcript;

  @BuiltValueField(wireName: r'durationSeconds')
  int? get durationSeconds;

  @BuiltValueField(wireName: r'language')
  String? get language;

  @BuiltValueField(wireName: r'deleted')
  bool get deleted;

  @BuiltValueField(wireName: r'updatedDate')
  DateTime? get updatedDate;

  @BuiltValueField(wireName: r'deletedDate')
  DateTime? get deletedDate;

  @BuiltValueField(wireName: r'ticket')
  TicketDTO? get ticket;

  @BuiltValueField(wireName: r'wardProposal')
  WardProposalDTO? get wardProposal;

  @BuiltValueField(wireName: r'milestoneAudit')
  MilestoneAuditDTO? get milestoneAudit;

  @BuiltValueField(wireName: r'uploadedBy')
  UserDTO get uploadedBy;

  AttachmentDTO._();

  factory AttachmentDTO([void updates(AttachmentDTOBuilder b)]) = _$AttachmentDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AttachmentDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AttachmentDTO> get serializer => _$AttachmentDTOSerializer();
}

class _$AttachmentDTOSerializer implements PrimitiveSerializer<AttachmentDTO> {
  @override
  final Iterable<Type> types = const [AttachmentDTO, _$AttachmentDTO];

  @override
  final String wireName = r'AttachmentDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AttachmentDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'attachmentType';
    yield serializers.serialize(
      object.attachmentType,
      specifiedType: const FullType(AttachmentDTOAttachmentTypeEnum),
    );
    yield r'fileName';
    yield serializers.serialize(
      object.fileName,
      specifiedType: const FullType(String),
    );
    yield r'filePath';
    yield serializers.serialize(
      object.filePath,
      specifiedType: const FullType(String),
    );
    if (object.fileType != null) {
      yield r'fileType';
      yield serializers.serialize(
        object.fileType,
        specifiedType: const FullType(String),
      );
    }
    if (object.fileSize != null) {
      yield r'fileSize';
      yield serializers.serialize(
        object.fileSize,
        specifiedType: const FullType(int),
      );
    }
    if (object.checksum != null) {
      yield r'checksum';
      yield serializers.serialize(
        object.checksum,
        specifiedType: const FullType(String),
      );
    }
    yield r'uploadedDate';
    yield serializers.serialize(
      object.uploadedDate,
      specifiedType: const FullType(DateTime),
    );
    if (object.file != null) {
      yield r'file';
      yield serializers.serialize(
        object.file,
        specifiedType: const FullType(String),
      );
    }
    if (object.fileContentType != null) {
      yield r'fileContentType';
      yield serializers.serialize(
        object.fileContentType,
        specifiedType: const FullType(String),
      );
    }
    if (object.transcript != null) {
      yield r'transcript';
      yield serializers.serialize(
        object.transcript,
        specifiedType: const FullType(String),
      );
    }
    if (object.durationSeconds != null) {
      yield r'durationSeconds';
      yield serializers.serialize(
        object.durationSeconds,
        specifiedType: const FullType(int),
      );
    }
    if (object.language != null) {
      yield r'language';
      yield serializers.serialize(
        object.language,
        specifiedType: const FullType(String),
      );
    }
    yield r'deleted';
    yield serializers.serialize(
      object.deleted,
      specifiedType: const FullType(bool),
    );
    if (object.updatedDate != null) {
      yield r'updatedDate';
      yield serializers.serialize(
        object.updatedDate,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.deletedDate != null) {
      yield r'deletedDate';
      yield serializers.serialize(
        object.deletedDate,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.ticket != null) {
      yield r'ticket';
      yield serializers.serialize(
        object.ticket,
        specifiedType: const FullType(TicketDTO),
      );
    }
    if (object.wardProposal != null) {
      yield r'wardProposal';
      yield serializers.serialize(
        object.wardProposal,
        specifiedType: const FullType(WardProposalDTO),
      );
    }
    if (object.milestoneAudit != null) {
      yield r'milestoneAudit';
      yield serializers.serialize(
        object.milestoneAudit,
        specifiedType: const FullType(MilestoneAuditDTO),
      );
    }
    yield r'uploadedBy';
    yield serializers.serialize(
      object.uploadedBy,
      specifiedType: const FullType(UserDTO),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AttachmentDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AttachmentDTOBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'attachmentType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AttachmentDTOAttachmentTypeEnum),
          ) as AttachmentDTOAttachmentTypeEnum;
          result.attachmentType = valueDes;
          break;
        case r'fileName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.fileName = valueDes;
          break;
        case r'filePath':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.filePath = valueDes;
          break;
        case r'fileType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.fileType = valueDes;
          break;
        case r'fileSize':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.fileSize = valueDes;
          break;
        case r'checksum':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.checksum = valueDes;
          break;
        case r'uploadedDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.uploadedDate = valueDes;
          break;
        case r'file':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.file = valueDes;
          break;
        case r'fileContentType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.fileContentType = valueDes;
          break;
        case r'transcript':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.transcript = valueDes;
          break;
        case r'durationSeconds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.durationSeconds = valueDes;
          break;
        case r'language':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.language = valueDes;
          break;
        case r'deleted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.deleted = valueDes;
          break;
        case r'updatedDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.updatedDate = valueDes;
          break;
        case r'deletedDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.deletedDate = valueDes;
          break;
        case r'ticket':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TicketDTO),
          ) as TicketDTO?;
          if (valueDes == null) continue;
          result.ticket.replace(valueDes);
          break;
        case r'wardProposal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(WardProposalDTO),
          ) as WardProposalDTO?;
          if (valueDes == null) continue;
          result.wardProposal.replace(valueDes);
          break;
        case r'milestoneAudit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(MilestoneAuditDTO),
          ) as MilestoneAuditDTO?;
          if (valueDes == null) continue;
          result.milestoneAudit.replace(valueDes);
          break;
        case r'uploadedBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserDTO),
          ) as UserDTO;
          result.uploadedBy.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AttachmentDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AttachmentDTOBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}


class AttachmentDTOAttachmentTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'IMAGE')
  static const AttachmentDTOAttachmentTypeEnum IMAGE = _$attachmentDTOAttachmentTypeEnum_IMAGE;
  @BuiltValueEnumConst(wireName: r'VIDEO')
  static const AttachmentDTOAttachmentTypeEnum VIDEO = _$attachmentDTOAttachmentTypeEnum_VIDEO;
  @BuiltValueEnumConst(wireName: r'AUDIO')
  static const AttachmentDTOAttachmentTypeEnum AUDIO = _$attachmentDTOAttachmentTypeEnum_AUDIO;
  @BuiltValueEnumConst(wireName: r'PDF')
  static const AttachmentDTOAttachmentTypeEnum PDF = _$attachmentDTOAttachmentTypeEnum_PDF;
  @BuiltValueEnumConst(wireName: r'DOCUMENT')
  static const AttachmentDTOAttachmentTypeEnum DOCUMENT = _$attachmentDTOAttachmentTypeEnum_DOCUMENT;
  @BuiltValueEnumConst(wireName: r'CONTRACTOR_UPDATE')
  static const AttachmentDTOAttachmentTypeEnum CONTRACTOR_UPDATE = _$attachmentDTOAttachmentTypeEnum_CONTRACTOR_UPDATE;
  @BuiltValueEnumConst(wireName: r'COMPLETION_REPORT')
  static const AttachmentDTOAttachmentTypeEnum COMPLETION_REPORT = _$attachmentDTOAttachmentTypeEnum_COMPLETION_REPORT;
  @BuiltValueEnumConst(wireName: r'AUDIT_PROOF')
  static const AttachmentDTOAttachmentTypeEnum AUDIT_PROOF = _$attachmentDTOAttachmentTypeEnum_AUDIT_PROOF;

  static Serializer<AttachmentDTOAttachmentTypeEnum> get serializer => _$attachmentDTOAttachmentTypeEnumSerializer;

  const AttachmentDTOAttachmentTypeEnum._(String name): super(name);

  static BuiltSet<AttachmentDTOAttachmentTypeEnum> get values => _$attachmentDTOAttachmentTypeEnumValues;
  static AttachmentDTOAttachmentTypeEnum valueOf(String name) => _$attachmentDTOAttachmentTypeEnumValueOf(name);
}

