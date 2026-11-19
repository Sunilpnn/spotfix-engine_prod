//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:openapi/src/model/work_plan_dto.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'milestone_audit_dto.g.dart';

/// MilestoneAuditDTO
///
/// Properties:
/// * [id] 
/// * [verifiedMilestone] 
/// * [isSatisfactory] 
/// * [auditDate] 
/// * [remarks] 
/// * [latitude] 
/// * [longitude] 
/// * [workPlan] 
/// * [auditor] 
@BuiltValue()
abstract class MilestoneAuditDTO implements Built<MilestoneAuditDTO, MilestoneAuditDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'verifiedMilestone')
  String get verifiedMilestone;

  @BuiltValueField(wireName: r'isSatisfactory')
  bool get isSatisfactory;

  @BuiltValueField(wireName: r'auditDate')
  DateTime get auditDate;

  @BuiltValueField(wireName: r'remarks')
  String? get remarks;

  @BuiltValueField(wireName: r'latitude')
  double? get latitude;

  @BuiltValueField(wireName: r'longitude')
  double? get longitude;

  @BuiltValueField(wireName: r'workPlan')
  WorkPlanDTO get workPlan;

  @BuiltValueField(wireName: r'auditor')
  UserDTO get auditor;

  MilestoneAuditDTO._();

  factory MilestoneAuditDTO([void updates(MilestoneAuditDTOBuilder b)]) = _$MilestoneAuditDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MilestoneAuditDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MilestoneAuditDTO> get serializer => _$MilestoneAuditDTOSerializer();
}

class _$MilestoneAuditDTOSerializer implements PrimitiveSerializer<MilestoneAuditDTO> {
  @override
  final Iterable<Type> types = const [MilestoneAuditDTO, _$MilestoneAuditDTO];

  @override
  final String wireName = r'MilestoneAuditDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MilestoneAuditDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'verifiedMilestone';
    yield serializers.serialize(
      object.verifiedMilestone,
      specifiedType: const FullType(String),
    );
    yield r'isSatisfactory';
    yield serializers.serialize(
      object.isSatisfactory,
      specifiedType: const FullType(bool),
    );
    yield r'auditDate';
    yield serializers.serialize(
      object.auditDate,
      specifiedType: const FullType(DateTime),
    );
    if (object.remarks != null) {
      yield r'remarks';
      yield serializers.serialize(
        object.remarks,
        specifiedType: const FullType(String),
      );
    }
    if (object.latitude != null) {
      yield r'latitude';
      yield serializers.serialize(
        object.latitude,
        specifiedType: const FullType(double),
      );
    }
    if (object.longitude != null) {
      yield r'longitude';
      yield serializers.serialize(
        object.longitude,
        specifiedType: const FullType(double),
      );
    }
    yield r'workPlan';
    yield serializers.serialize(
      object.workPlan,
      specifiedType: const FullType(WorkPlanDTO),
    );
    yield r'auditor';
    yield serializers.serialize(
      object.auditor,
      specifiedType: const FullType(UserDTO),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MilestoneAuditDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MilestoneAuditDTOBuilder result,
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
        case r'verifiedMilestone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.verifiedMilestone = valueDes;
          break;
        case r'isSatisfactory':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isSatisfactory = valueDes;
          break;
        case r'auditDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.auditDate = valueDes;
          break;
        case r'remarks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.remarks = valueDes;
          break;
        case r'latitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.latitude = valueDes;
          break;
        case r'longitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.longitude = valueDes;
          break;
        case r'workPlan':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WorkPlanDTO),
          ) as WorkPlanDTO;
          result.workPlan.replace(valueDes);
          break;
        case r'auditor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserDTO),
          ) as UserDTO;
          result.auditor.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MilestoneAuditDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MilestoneAuditDTOBuilder();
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


