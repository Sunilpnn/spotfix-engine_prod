//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:openapi/src/model/ward_budget_allocation_dto.dart';
import 'package:openapi/src/model/ward_proposal_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/model/department_dto.dart';
import 'package:openapi/src/model/ticket_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'work_plan_dto.g.dart';

/// WorkPlanDTO
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [estimatedCost] 
/// * [startedDate] 
/// * [expectedCompletionDate] 
/// * [actualCompletionDate] 
/// * [completionPercentage] 
/// * [status] 
/// * [remarks] 
/// * [deleted] 
/// * [deletedDate] 
/// * [ticket] 
/// * [wardProposal] 
/// * [department] 
/// * [wardBudgetAllocation] 
@BuiltValue()
abstract class WorkPlanDTO implements Built<WorkPlanDTO, WorkPlanDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'estimatedCost')
  num? get estimatedCost;

  @BuiltValueField(wireName: r'startedDate')
  DateTime? get startedDate;

  @BuiltValueField(wireName: r'expectedCompletionDate')
  DateTime? get expectedCompletionDate;

  @BuiltValueField(wireName: r'actualCompletionDate')
  DateTime? get actualCompletionDate;

  @BuiltValueField(wireName: r'completionPercentage')
  int? get completionPercentage;

  @BuiltValueField(wireName: r'status')
  WorkPlanDTOStatusEnum get status;
  // enum statusEnum {  PLANNED,  ASSIGNED,  ACTIVE,  ON_HOLD,  DELAYED,  COMPLETED,  CANCELLED,  };

  @BuiltValueField(wireName: r'remarks')
  String? get remarks;

  @BuiltValueField(wireName: r'deleted')
  bool get deleted;

  @BuiltValueField(wireName: r'deletedDate')
  DateTime? get deletedDate;

  @BuiltValueField(wireName: r'ticket')
  TicketDTO? get ticket;

  @BuiltValueField(wireName: r'wardProposal')
  WardProposalDTO? get wardProposal;

  @BuiltValueField(wireName: r'department')
  DepartmentDTO get department;

  @BuiltValueField(wireName: r'wardBudgetAllocation')
  WardBudgetAllocationDTO? get wardBudgetAllocation;

  WorkPlanDTO._();

  factory WorkPlanDTO([void updates(WorkPlanDTOBuilder b)]) = _$WorkPlanDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WorkPlanDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WorkPlanDTO> get serializer => _$WorkPlanDTOSerializer();
}

class _$WorkPlanDTOSerializer implements PrimitiveSerializer<WorkPlanDTO> {
  @override
  final Iterable<Type> types = const [WorkPlanDTO, _$WorkPlanDTO];

  @override
  final String wireName = r'WorkPlanDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WorkPlanDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.estimatedCost != null) {
      yield r'estimatedCost';
      yield serializers.serialize(
        object.estimatedCost,
        specifiedType: const FullType(num),
      );
    }
    if (object.startedDate != null) {
      yield r'startedDate';
      yield serializers.serialize(
        object.startedDate,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.expectedCompletionDate != null) {
      yield r'expectedCompletionDate';
      yield serializers.serialize(
        object.expectedCompletionDate,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.actualCompletionDate != null) {
      yield r'actualCompletionDate';
      yield serializers.serialize(
        object.actualCompletionDate,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.completionPercentage != null) {
      yield r'completionPercentage';
      yield serializers.serialize(
        object.completionPercentage,
        specifiedType: const FullType(int),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(WorkPlanDTOStatusEnum),
    );
    if (object.remarks != null) {
      yield r'remarks';
      yield serializers.serialize(
        object.remarks,
        specifiedType: const FullType(String),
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
    yield r'department';
    yield serializers.serialize(
      object.department,
      specifiedType: const FullType(DepartmentDTO),
    );
    if (object.wardBudgetAllocation != null) {
      yield r'wardBudgetAllocation';
      yield serializers.serialize(
        object.wardBudgetAllocation,
        specifiedType: const FullType(WardBudgetAllocationDTO),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    WorkPlanDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WorkPlanDTOBuilder result,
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
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'estimatedCost':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.estimatedCost = valueDes;
          break;
        case r'startedDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.startedDate = valueDes;
          break;
        case r'expectedCompletionDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.expectedCompletionDate = valueDes;
          break;
        case r'actualCompletionDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.actualCompletionDate = valueDes;
          break;
        case r'completionPercentage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.completionPercentage = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WorkPlanDTOStatusEnum),
          ) as WorkPlanDTOStatusEnum;
          result.status = valueDes;
          break;
        case r'remarks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.remarks = valueDes;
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
        case r'department':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DepartmentDTO),
          ) as DepartmentDTO;
          result.department.replace(valueDes);
          break;
        case r'wardBudgetAllocation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(WardBudgetAllocationDTO),
          ) as WardBudgetAllocationDTO?;
          if (valueDes == null) continue;
          result.wardBudgetAllocation.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WorkPlanDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WorkPlanDTOBuilder();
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


class WorkPlanDTOStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'PLANNED')
  static const WorkPlanDTOStatusEnum PLANNED = _$workPlanDTOStatusEnum_PLANNED;
  @BuiltValueEnumConst(wireName: r'ASSIGNED')
  static const WorkPlanDTOStatusEnum ASSIGNED = _$workPlanDTOStatusEnum_ASSIGNED;
  @BuiltValueEnumConst(wireName: r'ACTIVE')
  static const WorkPlanDTOStatusEnum ACTIVE = _$workPlanDTOStatusEnum_ACTIVE;
  @BuiltValueEnumConst(wireName: r'ON_HOLD')
  static const WorkPlanDTOStatusEnum ON_HOLD = _$workPlanDTOStatusEnum_ON_HOLD;
  @BuiltValueEnumConst(wireName: r'DELAYED')
  static const WorkPlanDTOStatusEnum DELAYED = _$workPlanDTOStatusEnum_DELAYED;
  @BuiltValueEnumConst(wireName: r'COMPLETED')
  static const WorkPlanDTOStatusEnum COMPLETED = _$workPlanDTOStatusEnum_COMPLETED;
  @BuiltValueEnumConst(wireName: r'CANCELLED')
  static const WorkPlanDTOStatusEnum CANCELLED = _$workPlanDTOStatusEnum_CANCELLED;

  static Serializer<WorkPlanDTOStatusEnum> get serializer => _$workPlanDTOStatusEnumSerializer;

  const WorkPlanDTOStatusEnum._(String name): super(name);

  static BuiltSet<WorkPlanDTOStatusEnum> get values => _$workPlanDTOStatusEnumValues;
  static WorkPlanDTOStatusEnum valueOf(String name) => _$workPlanDTOStatusEnumValueOf(name);
}

