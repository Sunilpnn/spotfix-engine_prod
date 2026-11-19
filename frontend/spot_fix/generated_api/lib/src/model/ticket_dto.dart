//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:openapi/src/model/location_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/model/department_dto.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:openapi/src/model/ward_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ticket_dto.g.dart';

/// TicketDTO
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [description] 
/// * [status] 
/// * [priority] 
/// * [visibility] 
/// * [category] 
/// * [createdDate] 
/// * [updatedDate] 
/// * [expectedResolutionDate] 
/// * [resolvedDate] 
/// * [aiSummary] 
/// * [aiDuplicate] 
/// * [duplicateScore] 
/// * [aiConfidence] 
/// * [deleted] 
/// * [deletedDate] 
/// * [reportedBy] 
/// * [location] 
/// * [ward] 
/// * [assignedDepartment] 
/// * [duplicateTicket] 
@BuiltValue()
abstract class TicketDTO implements Built<TicketDTO, TicketDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'status')
  TicketDTOStatusEnum get status;
  // enum statusEnum {  OPEN,  UNDER_REVIEW,  APPROVED,  ASSIGNED,  IN_PROGRESS,  RESOLVED,  REJECTED,  CLOSED,  };

  @BuiltValueField(wireName: r'priority')
  TicketDTOPriorityEnum get priority;
  // enum priorityEnum {  LOW,  MEDIUM,  HIGH,  URGENT,  };

  @BuiltValueField(wireName: r'visibility')
  TicketDTOVisibilityEnum get visibility;
  // enum visibilityEnum {  PUBLIC,  PRIVATE,  };

  @BuiltValueField(wireName: r'category')
  TicketDTOCategoryEnum get category;
  // enum categoryEnum {  ROAD_DAMAGE,  WATER_SUPPLY,  STREET_LIGHT,  DRAINAGE,  GARBAGE,  ELECTRICITY,  TREE,  HEALTH_AND_SANITATION,  PUBLIC_INFRASTRUCTURE,  OTHER,  };

  @BuiltValueField(wireName: r'createdDate')
  DateTime get createdDate;

  @BuiltValueField(wireName: r'updatedDate')
  DateTime? get updatedDate;

  @BuiltValueField(wireName: r'expectedResolutionDate')
  DateTime? get expectedResolutionDate;

  @BuiltValueField(wireName: r'resolvedDate')
  DateTime? get resolvedDate;

  @BuiltValueField(wireName: r'aiSummary')
  String? get aiSummary;

  @BuiltValueField(wireName: r'aiDuplicate')
  bool? get aiDuplicate;

  @BuiltValueField(wireName: r'duplicateScore')
  double? get duplicateScore;

  @BuiltValueField(wireName: r'aiConfidence')
  double? get aiConfidence;

  @BuiltValueField(wireName: r'deleted')
  bool get deleted;

  @BuiltValueField(wireName: r'deletedDate')
  DateTime? get deletedDate;

  @BuiltValueField(wireName: r'reportedBy')
  UserDTO get reportedBy;

  @BuiltValueField(wireName: r'location')
  LocationDTO get location;

  @BuiltValueField(wireName: r'ward')
  WardDTO get ward;

  @BuiltValueField(wireName: r'assignedDepartment')
  DepartmentDTO? get assignedDepartment;

  @BuiltValueField(wireName: r'duplicateTicket')
  TicketDTO? get duplicateTicket;

  TicketDTO._();

  factory TicketDTO([void updates(TicketDTOBuilder b)]) = _$TicketDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TicketDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TicketDTO> get serializer => _$TicketDTOSerializer();
}

class _$TicketDTOSerializer implements PrimitiveSerializer<TicketDTO> {
  @override
  final Iterable<Type> types = const [TicketDTO, _$TicketDTO];

  @override
  final String wireName = r'TicketDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TicketDTO object, {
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
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(TicketDTOStatusEnum),
    );
    yield r'priority';
    yield serializers.serialize(
      object.priority,
      specifiedType: const FullType(TicketDTOPriorityEnum),
    );
    yield r'visibility';
    yield serializers.serialize(
      object.visibility,
      specifiedType: const FullType(TicketDTOVisibilityEnum),
    );
    yield r'category';
    yield serializers.serialize(
      object.category,
      specifiedType: const FullType(TicketDTOCategoryEnum),
    );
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
    if (object.expectedResolutionDate != null) {
      yield r'expectedResolutionDate';
      yield serializers.serialize(
        object.expectedResolutionDate,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.resolvedDate != null) {
      yield r'resolvedDate';
      yield serializers.serialize(
        object.resolvedDate,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.aiSummary != null) {
      yield r'aiSummary';
      yield serializers.serialize(
        object.aiSummary,
        specifiedType: const FullType(String),
      );
    }
    if (object.aiDuplicate != null) {
      yield r'aiDuplicate';
      yield serializers.serialize(
        object.aiDuplicate,
        specifiedType: const FullType(bool),
      );
    }
    if (object.duplicateScore != null) {
      yield r'duplicateScore';
      yield serializers.serialize(
        object.duplicateScore,
        specifiedType: const FullType(double),
      );
    }
    if (object.aiConfidence != null) {
      yield r'aiConfidence';
      yield serializers.serialize(
        object.aiConfidence,
        specifiedType: const FullType(double),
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
    yield r'reportedBy';
    yield serializers.serialize(
      object.reportedBy,
      specifiedType: const FullType(UserDTO),
    );
    yield r'location';
    yield serializers.serialize(
      object.location,
      specifiedType: const FullType(LocationDTO),
    );
    yield r'ward';
    yield serializers.serialize(
      object.ward,
      specifiedType: const FullType(WardDTO),
    );
    if (object.assignedDepartment != null) {
      yield r'assignedDepartment';
      yield serializers.serialize(
        object.assignedDepartment,
        specifiedType: const FullType(DepartmentDTO),
      );
    }
    if (object.duplicateTicket != null) {
      yield r'duplicateTicket';
      yield serializers.serialize(
        object.duplicateTicket,
        specifiedType: const FullType(TicketDTO),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TicketDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TicketDTOBuilder result,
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
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TicketDTOStatusEnum),
          ) as TicketDTOStatusEnum;
          result.status = valueDes;
          break;
        case r'priority':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TicketDTOPriorityEnum),
          ) as TicketDTOPriorityEnum;
          result.priority = valueDes;
          break;
        case r'visibility':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TicketDTOVisibilityEnum),
          ) as TicketDTOVisibilityEnum;
          result.visibility = valueDes;
          break;
        case r'category':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TicketDTOCategoryEnum),
          ) as TicketDTOCategoryEnum;
          result.category = valueDes;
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
        case r'expectedResolutionDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.expectedResolutionDate = valueDes;
          break;
        case r'resolvedDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.resolvedDate = valueDes;
          break;
        case r'aiSummary':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.aiSummary = valueDes;
          break;
        case r'aiDuplicate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.aiDuplicate = valueDes;
          break;
        case r'duplicateScore':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.duplicateScore = valueDes;
          break;
        case r'aiConfidence':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.aiConfidence = valueDes;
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
        case r'reportedBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserDTO),
          ) as UserDTO;
          result.reportedBy.replace(valueDes);
          break;
        case r'location':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LocationDTO),
          ) as LocationDTO;
          result.location.replace(valueDes);
          break;
        case r'ward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WardDTO),
          ) as WardDTO;
          result.ward.replace(valueDes);
          break;
        case r'assignedDepartment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DepartmentDTO),
          ) as DepartmentDTO?;
          if (valueDes == null) continue;
          result.assignedDepartment.replace(valueDes);
          break;
        case r'duplicateTicket':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TicketDTO),
          ) as TicketDTO?;
          if (valueDes == null) continue;
          result.duplicateTicket.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TicketDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TicketDTOBuilder();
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


class TicketDTOStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'OPEN')
  static const TicketDTOStatusEnum OPEN = _$ticketDTOStatusEnum_OPEN;
  @BuiltValueEnumConst(wireName: r'UNDER_REVIEW')
  static const TicketDTOStatusEnum UNDER_REVIEW = _$ticketDTOStatusEnum_UNDER_REVIEW;
  @BuiltValueEnumConst(wireName: r'APPROVED')
  static const TicketDTOStatusEnum APPROVED = _$ticketDTOStatusEnum_APPROVED;
  @BuiltValueEnumConst(wireName: r'ASSIGNED')
  static const TicketDTOStatusEnum ASSIGNED = _$ticketDTOStatusEnum_ASSIGNED;
  @BuiltValueEnumConst(wireName: r'IN_PROGRESS')
  static const TicketDTOStatusEnum IN_PROGRESS = _$ticketDTOStatusEnum_IN_PROGRESS;
  @BuiltValueEnumConst(wireName: r'RESOLVED')
  static const TicketDTOStatusEnum RESOLVED = _$ticketDTOStatusEnum_RESOLVED;
  @BuiltValueEnumConst(wireName: r'REJECTED')
  static const TicketDTOStatusEnum REJECTED = _$ticketDTOStatusEnum_REJECTED;
  @BuiltValueEnumConst(wireName: r'CLOSED')
  static const TicketDTOStatusEnum CLOSED = _$ticketDTOStatusEnum_CLOSED;

  static Serializer<TicketDTOStatusEnum> get serializer => _$ticketDTOStatusEnumSerializer;

  const TicketDTOStatusEnum._(String name): super(name);

  static BuiltSet<TicketDTOStatusEnum> get values => _$ticketDTOStatusEnumValues;
  static TicketDTOStatusEnum valueOf(String name) => _$ticketDTOStatusEnumValueOf(name);
}

class TicketDTOPriorityEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'LOW')
  static const TicketDTOPriorityEnum LOW = _$ticketDTOPriorityEnum_LOW;
  @BuiltValueEnumConst(wireName: r'MEDIUM')
  static const TicketDTOPriorityEnum MEDIUM = _$ticketDTOPriorityEnum_MEDIUM;
  @BuiltValueEnumConst(wireName: r'HIGH')
  static const TicketDTOPriorityEnum HIGH = _$ticketDTOPriorityEnum_HIGH;
  @BuiltValueEnumConst(wireName: r'URGENT')
  static const TicketDTOPriorityEnum URGENT = _$ticketDTOPriorityEnum_URGENT;

  static Serializer<TicketDTOPriorityEnum> get serializer => _$ticketDTOPriorityEnumSerializer;

  const TicketDTOPriorityEnum._(String name): super(name);

  static BuiltSet<TicketDTOPriorityEnum> get values => _$ticketDTOPriorityEnumValues;
  static TicketDTOPriorityEnum valueOf(String name) => _$ticketDTOPriorityEnumValueOf(name);
}

class TicketDTOVisibilityEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'PUBLIC')
  static const TicketDTOVisibilityEnum PUBLIC = _$ticketDTOVisibilityEnum_PUBLIC;
  @BuiltValueEnumConst(wireName: r'PRIVATE')
  static const TicketDTOVisibilityEnum PRIVATE = _$ticketDTOVisibilityEnum_PRIVATE;

  static Serializer<TicketDTOVisibilityEnum> get serializer => _$ticketDTOVisibilityEnumSerializer;

  const TicketDTOVisibilityEnum._(String name): super(name);

  static BuiltSet<TicketDTOVisibilityEnum> get values => _$ticketDTOVisibilityEnumValues;
  static TicketDTOVisibilityEnum valueOf(String name) => _$ticketDTOVisibilityEnumValueOf(name);
}

class TicketDTOCategoryEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ROAD_DAMAGE')
  static const TicketDTOCategoryEnum ROAD_DAMAGE = _$ticketDTOCategoryEnum_ROAD_DAMAGE;
  @BuiltValueEnumConst(wireName: r'WATER_SUPPLY')
  static const TicketDTOCategoryEnum WATER_SUPPLY = _$ticketDTOCategoryEnum_WATER_SUPPLY;
  @BuiltValueEnumConst(wireName: r'STREET_LIGHT')
  static const TicketDTOCategoryEnum STREET_LIGHT = _$ticketDTOCategoryEnum_STREET_LIGHT;
  @BuiltValueEnumConst(wireName: r'DRAINAGE')
  static const TicketDTOCategoryEnum DRAINAGE = _$ticketDTOCategoryEnum_DRAINAGE;
  @BuiltValueEnumConst(wireName: r'GARBAGE')
  static const TicketDTOCategoryEnum GARBAGE = _$ticketDTOCategoryEnum_GARBAGE;
  @BuiltValueEnumConst(wireName: r'ELECTRICITY')
  static const TicketDTOCategoryEnum ELECTRICITY = _$ticketDTOCategoryEnum_ELECTRICITY;
  @BuiltValueEnumConst(wireName: r'TREE')
  static const TicketDTOCategoryEnum TREE = _$ticketDTOCategoryEnum_TREE;
  @BuiltValueEnumConst(wireName: r'HEALTH_AND_SANITATION')
  static const TicketDTOCategoryEnum HEALTH_AND_SANITATION = _$ticketDTOCategoryEnum_HEALTH_AND_SANITATION;
  @BuiltValueEnumConst(wireName: r'PUBLIC_INFRASTRUCTURE')
  static const TicketDTOCategoryEnum PUBLIC_INFRASTRUCTURE = _$ticketDTOCategoryEnum_PUBLIC_INFRASTRUCTURE;
  @BuiltValueEnumConst(wireName: r'OTHER')
  static const TicketDTOCategoryEnum OTHER = _$ticketDTOCategoryEnum_OTHER;

  static Serializer<TicketDTOCategoryEnum> get serializer => _$ticketDTOCategoryEnumSerializer;

  const TicketDTOCategoryEnum._(String name): super(name);

  static BuiltSet<TicketDTOCategoryEnum> get values => _$ticketDTOCategoryEnumValues;
  static TicketDTOCategoryEnum valueOf(String name) => _$ticketDTOCategoryEnumValueOf(name);
}

