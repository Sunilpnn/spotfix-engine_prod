//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/model/ticket_dto.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ticket_status_history_dto.g.dart';

/// TicketStatusHistoryDTO
///
/// Properties:
/// * [id] 
/// * [oldStatus] 
/// * [newStatus] 
/// * [changedDate] 
/// * [ticket] 
/// * [changedBy] 
@BuiltValue()
abstract class TicketStatusHistoryDTO implements Built<TicketStatusHistoryDTO, TicketStatusHistoryDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'oldStatus')
  TicketStatusHistoryDTOOldStatusEnum get oldStatus;
  // enum oldStatusEnum {  OPEN,  UNDER_REVIEW,  APPROVED,  ASSIGNED,  IN_PROGRESS,  RESOLVED,  REJECTED,  CLOSED,  };

  @BuiltValueField(wireName: r'newStatus')
  TicketStatusHistoryDTONewStatusEnum get newStatus;
  // enum newStatusEnum {  OPEN,  UNDER_REVIEW,  APPROVED,  ASSIGNED,  IN_PROGRESS,  RESOLVED,  REJECTED,  CLOSED,  };

  @BuiltValueField(wireName: r'changedDate')
  DateTime get changedDate;

  @BuiltValueField(wireName: r'ticket')
  TicketDTO get ticket;

  @BuiltValueField(wireName: r'changedBy')
  UserDTO get changedBy;

  TicketStatusHistoryDTO._();

  factory TicketStatusHistoryDTO([void updates(TicketStatusHistoryDTOBuilder b)]) = _$TicketStatusHistoryDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TicketStatusHistoryDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TicketStatusHistoryDTO> get serializer => _$TicketStatusHistoryDTOSerializer();
}

class _$TicketStatusHistoryDTOSerializer implements PrimitiveSerializer<TicketStatusHistoryDTO> {
  @override
  final Iterable<Type> types = const [TicketStatusHistoryDTO, _$TicketStatusHistoryDTO];

  @override
  final String wireName = r'TicketStatusHistoryDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TicketStatusHistoryDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'oldStatus';
    yield serializers.serialize(
      object.oldStatus,
      specifiedType: const FullType(TicketStatusHistoryDTOOldStatusEnum),
    );
    yield r'newStatus';
    yield serializers.serialize(
      object.newStatus,
      specifiedType: const FullType(TicketStatusHistoryDTONewStatusEnum),
    );
    yield r'changedDate';
    yield serializers.serialize(
      object.changedDate,
      specifiedType: const FullType(DateTime),
    );
    yield r'ticket';
    yield serializers.serialize(
      object.ticket,
      specifiedType: const FullType(TicketDTO),
    );
    yield r'changedBy';
    yield serializers.serialize(
      object.changedBy,
      specifiedType: const FullType(UserDTO),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TicketStatusHistoryDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TicketStatusHistoryDTOBuilder result,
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
        case r'oldStatus':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TicketStatusHistoryDTOOldStatusEnum),
          ) as TicketStatusHistoryDTOOldStatusEnum;
          result.oldStatus = valueDes;
          break;
        case r'newStatus':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TicketStatusHistoryDTONewStatusEnum),
          ) as TicketStatusHistoryDTONewStatusEnum;
          result.newStatus = valueDes;
          break;
        case r'changedDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.changedDate = valueDes;
          break;
        case r'ticket':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TicketDTO),
          ) as TicketDTO;
          result.ticket.replace(valueDes);
          break;
        case r'changedBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserDTO),
          ) as UserDTO;
          result.changedBy.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TicketStatusHistoryDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TicketStatusHistoryDTOBuilder();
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


class TicketStatusHistoryDTOOldStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'OPEN')
  static const TicketStatusHistoryDTOOldStatusEnum OPEN = _$ticketStatusHistoryDTOOldStatusEnum_OPEN;
  @BuiltValueEnumConst(wireName: r'UNDER_REVIEW')
  static const TicketStatusHistoryDTOOldStatusEnum UNDER_REVIEW = _$ticketStatusHistoryDTOOldStatusEnum_UNDER_REVIEW;
  @BuiltValueEnumConst(wireName: r'APPROVED')
  static const TicketStatusHistoryDTOOldStatusEnum APPROVED = _$ticketStatusHistoryDTOOldStatusEnum_APPROVED;
  @BuiltValueEnumConst(wireName: r'ASSIGNED')
  static const TicketStatusHistoryDTOOldStatusEnum ASSIGNED = _$ticketStatusHistoryDTOOldStatusEnum_ASSIGNED;
  @BuiltValueEnumConst(wireName: r'IN_PROGRESS')
  static const TicketStatusHistoryDTOOldStatusEnum IN_PROGRESS = _$ticketStatusHistoryDTOOldStatusEnum_IN_PROGRESS;
  @BuiltValueEnumConst(wireName: r'RESOLVED')
  static const TicketStatusHistoryDTOOldStatusEnum RESOLVED = _$ticketStatusHistoryDTOOldStatusEnum_RESOLVED;
  @BuiltValueEnumConst(wireName: r'REJECTED')
  static const TicketStatusHistoryDTOOldStatusEnum REJECTED = _$ticketStatusHistoryDTOOldStatusEnum_REJECTED;
  @BuiltValueEnumConst(wireName: r'CLOSED')
  static const TicketStatusHistoryDTOOldStatusEnum CLOSED = _$ticketStatusHistoryDTOOldStatusEnum_CLOSED;

  static Serializer<TicketStatusHistoryDTOOldStatusEnum> get serializer => _$ticketStatusHistoryDTOOldStatusEnumSerializer;

  const TicketStatusHistoryDTOOldStatusEnum._(String name): super(name);

  static BuiltSet<TicketStatusHistoryDTOOldStatusEnum> get values => _$ticketStatusHistoryDTOOldStatusEnumValues;
  static TicketStatusHistoryDTOOldStatusEnum valueOf(String name) => _$ticketStatusHistoryDTOOldStatusEnumValueOf(name);
}

class TicketStatusHistoryDTONewStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'OPEN')
  static const TicketStatusHistoryDTONewStatusEnum OPEN = _$ticketStatusHistoryDTONewStatusEnum_OPEN;
  @BuiltValueEnumConst(wireName: r'UNDER_REVIEW')
  static const TicketStatusHistoryDTONewStatusEnum UNDER_REVIEW = _$ticketStatusHistoryDTONewStatusEnum_UNDER_REVIEW;
  @BuiltValueEnumConst(wireName: r'APPROVED')
  static const TicketStatusHistoryDTONewStatusEnum APPROVED = _$ticketStatusHistoryDTONewStatusEnum_APPROVED;
  @BuiltValueEnumConst(wireName: r'ASSIGNED')
  static const TicketStatusHistoryDTONewStatusEnum ASSIGNED = _$ticketStatusHistoryDTONewStatusEnum_ASSIGNED;
  @BuiltValueEnumConst(wireName: r'IN_PROGRESS')
  static const TicketStatusHistoryDTONewStatusEnum IN_PROGRESS = _$ticketStatusHistoryDTONewStatusEnum_IN_PROGRESS;
  @BuiltValueEnumConst(wireName: r'RESOLVED')
  static const TicketStatusHistoryDTONewStatusEnum RESOLVED = _$ticketStatusHistoryDTONewStatusEnum_RESOLVED;
  @BuiltValueEnumConst(wireName: r'REJECTED')
  static const TicketStatusHistoryDTONewStatusEnum REJECTED = _$ticketStatusHistoryDTONewStatusEnum_REJECTED;
  @BuiltValueEnumConst(wireName: r'CLOSED')
  static const TicketStatusHistoryDTONewStatusEnum CLOSED = _$ticketStatusHistoryDTONewStatusEnum_CLOSED;

  static Serializer<TicketStatusHistoryDTONewStatusEnum> get serializer => _$ticketStatusHistoryDTONewStatusEnumSerializer;

  const TicketStatusHistoryDTONewStatusEnum._(String name): super(name);

  static BuiltSet<TicketStatusHistoryDTONewStatusEnum> get values => _$ticketStatusHistoryDTONewStatusEnumValues;
  static TicketStatusHistoryDTONewStatusEnum valueOf(String name) => _$ticketStatusHistoryDTONewStatusEnumValueOf(name);
}

