//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:openapi/src/model/ward_proposal_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ward_proposal_vote_dto.g.dart';

/// WardProposalVoteDTO
///
/// Properties:
/// * [id] 
/// * [voteType] 
/// * [voteWeight] 
/// * [votedDate] 
/// * [proposal] 
/// * [voter] 
@BuiltValue()
abstract class WardProposalVoteDTO implements Built<WardProposalVoteDTO, WardProposalVoteDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'voteType')
  WardProposalVoteDTOVoteTypeEnum get voteType;
  // enum voteTypeEnum {  UPVOTE,  DOWNVOTE,  };

  @BuiltValueField(wireName: r'voteWeight')
  int get voteWeight;

  @BuiltValueField(wireName: r'votedDate')
  DateTime get votedDate;

  @BuiltValueField(wireName: r'proposal')
  WardProposalDTO get proposal;

  @BuiltValueField(wireName: r'voter')
  UserDTO get voter;

  WardProposalVoteDTO._();

  factory WardProposalVoteDTO([void updates(WardProposalVoteDTOBuilder b)]) = _$WardProposalVoteDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WardProposalVoteDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WardProposalVoteDTO> get serializer => _$WardProposalVoteDTOSerializer();
}

class _$WardProposalVoteDTOSerializer implements PrimitiveSerializer<WardProposalVoteDTO> {
  @override
  final Iterable<Type> types = const [WardProposalVoteDTO, _$WardProposalVoteDTO];

  @override
  final String wireName = r'WardProposalVoteDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WardProposalVoteDTO object, {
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
      specifiedType: const FullType(WardProposalVoteDTOVoteTypeEnum),
    );
    yield r'voteWeight';
    yield serializers.serialize(
      object.voteWeight,
      specifiedType: const FullType(int),
    );
    yield r'votedDate';
    yield serializers.serialize(
      object.votedDate,
      specifiedType: const FullType(DateTime),
    );
    yield r'proposal';
    yield serializers.serialize(
      object.proposal,
      specifiedType: const FullType(WardProposalDTO),
    );
    yield r'voter';
    yield serializers.serialize(
      object.voter,
      specifiedType: const FullType(UserDTO),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WardProposalVoteDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WardProposalVoteDTOBuilder result,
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
            specifiedType: const FullType(WardProposalVoteDTOVoteTypeEnum),
          ) as WardProposalVoteDTOVoteTypeEnum;
          result.voteType = valueDes;
          break;
        case r'voteWeight':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.voteWeight = valueDes;
          break;
        case r'votedDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.votedDate = valueDes;
          break;
        case r'proposal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WardProposalDTO),
          ) as WardProposalDTO;
          result.proposal.replace(valueDes);
          break;
        case r'voter':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserDTO),
          ) as UserDTO;
          result.voter.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WardProposalVoteDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WardProposalVoteDTOBuilder();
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


class WardProposalVoteDTOVoteTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'UPVOTE')
  static const WardProposalVoteDTOVoteTypeEnum UPVOTE = _$wardProposalVoteDTOVoteTypeEnum_UPVOTE;
  @BuiltValueEnumConst(wireName: r'DOWNVOTE')
  static const WardProposalVoteDTOVoteTypeEnum DOWNVOTE = _$wardProposalVoteDTOVoteTypeEnum_DOWNVOTE;

  static Serializer<WardProposalVoteDTOVoteTypeEnum> get serializer => _$wardProposalVoteDTOVoteTypeEnumSerializer;

  const WardProposalVoteDTOVoteTypeEnum._(String name): super(name);

  static BuiltSet<WardProposalVoteDTOVoteTypeEnum> get values => _$wardProposalVoteDTOVoteTypeEnumValues;
  static WardProposalVoteDTOVoteTypeEnum valueOf(String name) => _$wardProposalVoteDTOVoteTypeEnumValueOf(name);
}

