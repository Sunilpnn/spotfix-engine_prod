//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:openapi/src/model/work_plan_dto.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'work_assignment_dto.g.dart';

/// WorkAssignmentDTO
///
/// Properties:
/// * [id] 
/// * [assignedDate] 
/// * [roleDescription] 
/// * [workPlan] 
/// * [member] 
@BuiltValue()
abstract class WorkAssignmentDTO implements Built<WorkAssignmentDTO, WorkAssignmentDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'assignedDate')
  DateTime get assignedDate;

  @BuiltValueField(wireName: r'roleDescription')
  String? get roleDescription;

  @BuiltValueField(wireName: r'workPlan')
  WorkPlanDTO get workPlan;

  @BuiltValueField(wireName: r'member')
  UserDTO get member;

  WorkAssignmentDTO._();

  factory WorkAssignmentDTO([void updates(WorkAssignmentDTOBuilder b)]) = _$WorkAssignmentDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WorkAssignmentDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WorkAssignmentDTO> get serializer => _$WorkAssignmentDTOSerializer();
}

class _$WorkAssignmentDTOSerializer implements PrimitiveSerializer<WorkAssignmentDTO> {
  @override
  final Iterable<Type> types = const [WorkAssignmentDTO, _$WorkAssignmentDTO];

  @override
  final String wireName = r'WorkAssignmentDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WorkAssignmentDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'assignedDate';
    yield serializers.serialize(
      object.assignedDate,
      specifiedType: const FullType(DateTime),
    );
    if (object.roleDescription != null) {
      yield r'roleDescription';
      yield serializers.serialize(
        object.roleDescription,
        specifiedType: const FullType(String),
      );
    }
    yield r'workPlan';
    yield serializers.serialize(
      object.workPlan,
      specifiedType: const FullType(WorkPlanDTO),
    );
    yield r'member';
    yield serializers.serialize(
      object.member,
      specifiedType: const FullType(UserDTO),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WorkAssignmentDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WorkAssignmentDTOBuilder result,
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
        case r'assignedDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.assignedDate = valueDes;
          break;
        case r'roleDescription':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.roleDescription = valueDes;
          break;
        case r'workPlan':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WorkPlanDTO),
          ) as WorkPlanDTO;
          result.workPlan.replace(valueDes);
          break;
        case r'member':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserDTO),
          ) as UserDTO;
          result.member.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WorkAssignmentDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WorkAssignmentDTOBuilder();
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


