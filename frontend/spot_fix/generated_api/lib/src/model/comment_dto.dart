//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:openapi/src/model/ward_proposal_dto.dart';
import 'package:openapi/src/model/ticket_dto.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'comment_dto.g.dart';

/// CommentDTO
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [content] 
/// * [createdDate] 
/// * [updatedDate] 
/// * [deleted] 
/// * [deletedDate] 
/// * [ticket] 
/// * [wardProposal] 
/// * [user] 
@BuiltValue()
abstract class CommentDTO implements Built<CommentDTO, CommentDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'title')
  String? get title;

  @BuiltValueField(wireName: r'content')
  String? get content;

  @BuiltValueField(wireName: r'createdDate')
  DateTime get createdDate;

  @BuiltValueField(wireName: r'updatedDate')
  DateTime? get updatedDate;

  @BuiltValueField(wireName: r'deleted')
  bool get deleted;

  @BuiltValueField(wireName: r'deletedDate')
  DateTime? get deletedDate;

  @BuiltValueField(wireName: r'ticket')
  TicketDTO? get ticket;

  @BuiltValueField(wireName: r'wardProposal')
  WardProposalDTO? get wardProposal;

  @BuiltValueField(wireName: r'user')
  UserDTO get user;

  CommentDTO._();

  factory CommentDTO([void updates(CommentDTOBuilder b)]) = _$CommentDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CommentDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CommentDTO> get serializer => _$CommentDTOSerializer();
}

class _$CommentDTOSerializer implements PrimitiveSerializer<CommentDTO> {
  @override
  final Iterable<Type> types = const [CommentDTO, _$CommentDTO];

  @override
  final String wireName = r'CommentDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CommentDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    if (object.content != null) {
      yield r'content';
      yield serializers.serialize(
        object.content,
        specifiedType: const FullType(String),
      );
    }
    yield r'createdDate';
    yield serializers.serialize(
      object.createdDate,
      specifiedType: const FullType(DateTime),
    );
    if (object.updatedDate != null) {
      yield r'updatedDate';
      yield serializers.serialize(
        object.updatedDate,
        specifiedType: const FullType(DateTime),
      );
    }
    yield r'deleted';
    yield serializers.serialize(
      object.deleted,
      specifiedType: const FullType(bool),
    );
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
    yield r'user';
    yield serializers.serialize(
      object.user,
      specifiedType: const FullType(UserDTO),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CommentDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CommentDTOBuilder result,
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
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'content':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.content = valueDes;
          break;
        case r'createdDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdDate = valueDes;
          break;
        case r'updatedDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.updatedDate = valueDes;
          break;
        case r'deleted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.deleted = valueDes;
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
        case r'user':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserDTO),
          ) as UserDTO;
          result.user.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CommentDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CommentDTOBuilder();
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


