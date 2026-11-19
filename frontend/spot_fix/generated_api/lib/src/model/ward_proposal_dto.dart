//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:openapi/src/model/ward_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ward_proposal_dto.g.dart';

/// WardProposalDTO
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [description] 
/// * [category] 
/// * [estimatedCost] 
/// * [status] 
/// * [wardSabhaEligible] 
/// * [supportCount] 
/// * [createdDate] 
/// * [deadline] 
/// * [ward] 
/// * [proposer] 
@BuiltValue()
abstract class WardProposalDTO implements Built<WardProposalDTO, WardProposalDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'category')
  WardProposalDTOCategoryEnum get category;
  // enum categoryEnum {  ROAD_DAMAGE,  WATER_SUPPLY,  STREET_LIGHT,  DRAINAGE,  GARBAGE,  ELECTRICITY,  TREE,  HEALTH_AND_SANITATION,  PUBLIC_INFRASTRUCTURE,  OTHER,  };

  @BuiltValueField(wireName: r'estimatedCost')
  num? get estimatedCost;

  @BuiltValueField(wireName: r'status')
  WardProposalDTOStatusEnum get status;
  // enum statusEnum {  DRAFT,  GATHERING_SUPPORT,  SUBMITTED_TO_WARD_SABHA,  AGENDA_APPROVED,  SANCTIONED,  REJECTED,  COMPLETED,  };

  @BuiltValueField(wireName: r'wardSabhaEligible')
  bool get wardSabhaEligible;

  @BuiltValueField(wireName: r'supportCount')
  int get supportCount;

  @BuiltValueField(wireName: r'createdDate')
  DateTime get createdDate;

  @BuiltValueField(wireName: r'deadline')
  DateTime? get deadline;

  @BuiltValueField(wireName: r'ward')
  WardDTO get ward;

  @BuiltValueField(wireName: r'proposer')
  UserDTO get proposer;

  WardProposalDTO._();

  factory WardProposalDTO([void updates(WardProposalDTOBuilder b)]) = _$WardProposalDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WardProposalDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WardProposalDTO> get serializer => _$WardProposalDTOSerializer();
}

class _$WardProposalDTOSerializer implements PrimitiveSerializer<WardProposalDTO> {
  @override
  final Iterable<Type> types = const [WardProposalDTO, _$WardProposalDTO];

  @override
  final String wireName = r'WardProposalDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WardProposalDTO object, {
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
    yield r'category';
    yield serializers.serialize(
      object.category,
      specifiedType: const FullType(WardProposalDTOCategoryEnum),
    );
    if (object.estimatedCost != null) {
      yield r'estimatedCost';
      yield serializers.serialize(
        object.estimatedCost,
        specifiedType: const FullType(num),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(WardProposalDTOStatusEnum),
    );
    yield r'wardSabhaEligible';
    yield serializers.serialize(
      object.wardSabhaEligible,
      specifiedType: const FullType(bool),
    );
    yield r'supportCount';
    yield serializers.serialize(
      object.supportCount,
      specifiedType: const FullType(int),
    );
    yield r'createdDate';
    yield serializers.serialize(
      object.createdDate,
      specifiedType: const FullType(DateTime),
    );
    if (object.deadline != null) {
      yield r'deadline';
      yield serializers.serialize(
        object.deadline,
        specifiedType: const FullType(DateTime),
      );
    }
    yield r'ward';
    yield serializers.serialize(
      object.ward,
      specifiedType: const FullType(WardDTO),
    );
    yield r'proposer';
    yield serializers.serialize(
      object.proposer,
      specifiedType: const FullType(UserDTO),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WardProposalDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WardProposalDTOBuilder result,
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
        case r'category':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WardProposalDTOCategoryEnum),
          ) as WardProposalDTOCategoryEnum;
          result.category = valueDes;
          break;
        case r'estimatedCost':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.estimatedCost = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WardProposalDTOStatusEnum),
          ) as WardProposalDTOStatusEnum;
          result.status = valueDes;
          break;
        case r'wardSabhaEligible':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.wardSabhaEligible = valueDes;
          break;
        case r'supportCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.supportCount = valueDes;
          break;
        case r'createdDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdDate = valueDes;
          break;
        case r'deadline':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.deadline = valueDes;
          break;
        case r'ward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WardDTO),
          ) as WardDTO;
          result.ward.replace(valueDes);
          break;
        case r'proposer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserDTO),
          ) as UserDTO;
          result.proposer.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WardProposalDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WardProposalDTOBuilder();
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


class WardProposalDTOCategoryEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ROAD_DAMAGE')
  static const WardProposalDTOCategoryEnum ROAD_DAMAGE = _$wardProposalDTOCategoryEnum_ROAD_DAMAGE;
  @BuiltValueEnumConst(wireName: r'WATER_SUPPLY')
  static const WardProposalDTOCategoryEnum WATER_SUPPLY = _$wardProposalDTOCategoryEnum_WATER_SUPPLY;
  @BuiltValueEnumConst(wireName: r'STREET_LIGHT')
  static const WardProposalDTOCategoryEnum STREET_LIGHT = _$wardProposalDTOCategoryEnum_STREET_LIGHT;
  @BuiltValueEnumConst(wireName: r'DRAINAGE')
  static const WardProposalDTOCategoryEnum DRAINAGE = _$wardProposalDTOCategoryEnum_DRAINAGE;
  @BuiltValueEnumConst(wireName: r'GARBAGE')
  static const WardProposalDTOCategoryEnum GARBAGE = _$wardProposalDTOCategoryEnum_GARBAGE;
  @BuiltValueEnumConst(wireName: r'ELECTRICITY')
  static const WardProposalDTOCategoryEnum ELECTRICITY = _$wardProposalDTOCategoryEnum_ELECTRICITY;
  @BuiltValueEnumConst(wireName: r'TREE')
  static const WardProposalDTOCategoryEnum TREE = _$wardProposalDTOCategoryEnum_TREE;
  @BuiltValueEnumConst(wireName: r'HEALTH_AND_SANITATION')
  static const WardProposalDTOCategoryEnum HEALTH_AND_SANITATION = _$wardProposalDTOCategoryEnum_HEALTH_AND_SANITATION;
  @BuiltValueEnumConst(wireName: r'PUBLIC_INFRASTRUCTURE')
  static const WardProposalDTOCategoryEnum PUBLIC_INFRASTRUCTURE = _$wardProposalDTOCategoryEnum_PUBLIC_INFRASTRUCTURE;
  @BuiltValueEnumConst(wireName: r'OTHER')
  static const WardProposalDTOCategoryEnum OTHER = _$wardProposalDTOCategoryEnum_OTHER;

  static Serializer<WardProposalDTOCategoryEnum> get serializer => _$wardProposalDTOCategoryEnumSerializer;

  const WardProposalDTOCategoryEnum._(String name): super(name);

  static BuiltSet<WardProposalDTOCategoryEnum> get values => _$wardProposalDTOCategoryEnumValues;
  static WardProposalDTOCategoryEnum valueOf(String name) => _$wardProposalDTOCategoryEnumValueOf(name);
}

class WardProposalDTOStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'DRAFT')
  static const WardProposalDTOStatusEnum DRAFT = _$wardProposalDTOStatusEnum_DRAFT;
  @BuiltValueEnumConst(wireName: r'GATHERING_SUPPORT')
  static const WardProposalDTOStatusEnum GATHERING_SUPPORT = _$wardProposalDTOStatusEnum_GATHERING_SUPPORT;
  @BuiltValueEnumConst(wireName: r'SUBMITTED_TO_WARD_SABHA')
  static const WardProposalDTOStatusEnum SUBMITTED_TO_WARD_SABHA = _$wardProposalDTOStatusEnum_SUBMITTED_TO_WARD_SABHA;
  @BuiltValueEnumConst(wireName: r'AGENDA_APPROVED')
  static const WardProposalDTOStatusEnum AGENDA_APPROVED = _$wardProposalDTOStatusEnum_AGENDA_APPROVED;
  @BuiltValueEnumConst(wireName: r'SANCTIONED')
  static const WardProposalDTOStatusEnum SANCTIONED = _$wardProposalDTOStatusEnum_SANCTIONED;
  @BuiltValueEnumConst(wireName: r'REJECTED')
  static const WardProposalDTOStatusEnum REJECTED = _$wardProposalDTOStatusEnum_REJECTED;
  @BuiltValueEnumConst(wireName: r'COMPLETED')
  static const WardProposalDTOStatusEnum COMPLETED = _$wardProposalDTOStatusEnum_COMPLETED;

  static Serializer<WardProposalDTOStatusEnum> get serializer => _$wardProposalDTOStatusEnumSerializer;

  const WardProposalDTOStatusEnum._(String name): super(name);

  static BuiltSet<WardProposalDTOStatusEnum> get values => _$wardProposalDTOStatusEnumValues;
  static WardProposalDTOStatusEnum valueOf(String name) => _$wardProposalDTOStatusEnumValueOf(name);
}

