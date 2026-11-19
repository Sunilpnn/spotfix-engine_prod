//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'point_transaction_dto.g.dart';

/// PointTransactionDTO
///
/// Properties:
/// * [id] 
/// * [points] 
/// * [reason] 
/// * [earnedDate] 
/// * [referenceId] 
/// * [user] 
@BuiltValue()
abstract class PointTransactionDTO implements Built<PointTransactionDTO, PointTransactionDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'points')
  int get points;

  @BuiltValueField(wireName: r'reason')
  PointTransactionDTOReasonEnum get reason;
  // enum reasonEnum {  COMPLAINT_REGISTERED,  TASK_COMMITTED,  WORK_INVOLVED,  WORK_COMPLETED,  PROPOSAL_CREATED,  AUDIT_VERIFIED,  CIVIC_VOTE_CAST,  };

  @BuiltValueField(wireName: r'earnedDate')
  DateTime get earnedDate;

  @BuiltValueField(wireName: r'referenceId')
  int? get referenceId;

  @BuiltValueField(wireName: r'user')
  UserDTO get user;

  PointTransactionDTO._();

  factory PointTransactionDTO([void updates(PointTransactionDTOBuilder b)]) = _$PointTransactionDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PointTransactionDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PointTransactionDTO> get serializer => _$PointTransactionDTOSerializer();
}

class _$PointTransactionDTOSerializer implements PrimitiveSerializer<PointTransactionDTO> {
  @override
  final Iterable<Type> types = const [PointTransactionDTO, _$PointTransactionDTO];

  @override
  final String wireName = r'PointTransactionDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PointTransactionDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'points';
    yield serializers.serialize(
      object.points,
      specifiedType: const FullType(int),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(PointTransactionDTOReasonEnum),
    );
    yield r'earnedDate';
    yield serializers.serialize(
      object.earnedDate,
      specifiedType: const FullType(DateTime),
    );
    if (object.referenceId != null) {
      yield r'referenceId';
      yield serializers.serialize(
        object.referenceId,
        specifiedType: const FullType(int),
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
    PointTransactionDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PointTransactionDTOBuilder result,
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
        case r'points':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.points = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PointTransactionDTOReasonEnum),
          ) as PointTransactionDTOReasonEnum;
          result.reason = valueDes;
          break;
        case r'earnedDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.earnedDate = valueDes;
          break;
        case r'referenceId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.referenceId = valueDes;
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
  PointTransactionDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PointTransactionDTOBuilder();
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


class PointTransactionDTOReasonEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'COMPLAINT_REGISTERED')
  static const PointTransactionDTOReasonEnum COMPLAINT_REGISTERED = _$pointTransactionDTOReasonEnum_COMPLAINT_REGISTERED;
  @BuiltValueEnumConst(wireName: r'TASK_COMMITTED')
  static const PointTransactionDTOReasonEnum TASK_COMMITTED = _$pointTransactionDTOReasonEnum_TASK_COMMITTED;
  @BuiltValueEnumConst(wireName: r'WORK_INVOLVED')
  static const PointTransactionDTOReasonEnum WORK_INVOLVED = _$pointTransactionDTOReasonEnum_WORK_INVOLVED;
  @BuiltValueEnumConst(wireName: r'WORK_COMPLETED')
  static const PointTransactionDTOReasonEnum WORK_COMPLETED = _$pointTransactionDTOReasonEnum_WORK_COMPLETED;
  @BuiltValueEnumConst(wireName: r'PROPOSAL_CREATED')
  static const PointTransactionDTOReasonEnum PROPOSAL_CREATED = _$pointTransactionDTOReasonEnum_PROPOSAL_CREATED;
  @BuiltValueEnumConst(wireName: r'AUDIT_VERIFIED')
  static const PointTransactionDTOReasonEnum AUDIT_VERIFIED = _$pointTransactionDTOReasonEnum_AUDIT_VERIFIED;
  @BuiltValueEnumConst(wireName: r'CIVIC_VOTE_CAST')
  static const PointTransactionDTOReasonEnum CIVIC_VOTE_CAST = _$pointTransactionDTOReasonEnum_CIVIC_VOTE_CAST;

  static Serializer<PointTransactionDTOReasonEnum> get serializer => _$pointTransactionDTOReasonEnumSerializer;

  const PointTransactionDTOReasonEnum._(String name): super(name);

  static BuiltSet<PointTransactionDTOReasonEnum> get values => _$pointTransactionDTOReasonEnumValues;
  static PointTransactionDTOReasonEnum valueOf(String name) => _$pointTransactionDTOReasonEnumValueOf(name);
}

