//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/model/ticket_dto.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ticket_vote_dto.g.dart';

/// TicketVoteDTO
///
/// Properties:
/// * [id] 
/// * [voteType] 
/// * [createdDate] 
/// * [ticket] 
/// * [user] 
@BuiltValue()
abstract class TicketVoteDTO implements Built<TicketVoteDTO, TicketVoteDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'voteType')
  TicketVoteDTOVoteTypeEnum get voteType;
  // enum voteTypeEnum {  UPVOTE,  DOWNVOTE,  };

  @BuiltValueField(wireName: r'createdDate')
  DateTime get createdDate;

  @BuiltValueField(wireName: r'ticket')
  TicketDTO get ticket;

  @BuiltValueField(wireName: r'user')
  UserDTO get user;

  TicketVoteDTO._();

  factory TicketVoteDTO([void updates(TicketVoteDTOBuilder b)]) = _$TicketVoteDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TicketVoteDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TicketVoteDTO> get serializer => _$TicketVoteDTOSerializer();
}

class _$TicketVoteDTOSerializer implements PrimitiveSerializer<TicketVoteDTO> {
  @override
  final Iterable<Type> types = const [TicketVoteDTO, _$TicketVoteDTO];

  @override
  final String wireName = r'TicketVoteDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TicketVoteDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'voteType';
    yield serializers.serialize(
      object.voteType,
      specifiedType: const FullType(TicketVoteDTOVoteTypeEnum),
    );
    yield r'createdDate';
    yield serializers.serialize(
      object.createdDate,
      specifiedType: const FullType(DateTime),
    );
    yield r'ticket';
    yield serializers.serialize(
      object.ticket,
      specifiedType: const FullType(TicketDTO),
    );
    yield r'user';
    yield serializers.serialize(
      object.user,
      specifiedType: const FullType(UserDTO),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TicketVoteDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TicketVoteDTOBuilder result,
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
        case r'voteType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TicketVoteDTOVoteTypeEnum),
          ) as TicketVoteDTOVoteTypeEnum;
          result.voteType = valueDes;
          break;
        case r'createdDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdDate = valueDes;
          break;
        case r'ticket':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TicketDTO),
          ) as TicketDTO;
          result.ticket.replace(valueDes);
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
  TicketVoteDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TicketVoteDTOBuilder();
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


class TicketVoteDTOVoteTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'UPVOTE')
  static const TicketVoteDTOVoteTypeEnum UPVOTE = _$ticketVoteDTOVoteTypeEnum_UPVOTE;
  @BuiltValueEnumConst(wireName: r'DOWNVOTE')
  static const TicketVoteDTOVoteTypeEnum DOWNVOTE = _$ticketVoteDTOVoteTypeEnum_DOWNVOTE;

  static Serializer<TicketVoteDTOVoteTypeEnum> get serializer => _$ticketVoteDTOVoteTypeEnumSerializer;

  const TicketVoteDTOVoteTypeEnum._(String name): super(name);

  static BuiltSet<TicketVoteDTOVoteTypeEnum> get values => _$ticketVoteDTOVoteTypeEnumValues;
  static TicketVoteDTOVoteTypeEnum valueOf(String name) => _$ticketVoteDTOVoteTypeEnumValueOf(name);
}

