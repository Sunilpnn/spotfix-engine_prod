//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:openapi/src/model/ward_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'proxy_delegation_dto.g.dart';

/// ProxyDelegationDTO
///
/// Properties:
/// * [id] 
/// * [scope] 
/// * [category] 
/// * [delegatedDate] 
/// * [expiryDate] 
/// * [active] 
/// * [ward] 
/// * [delegator] 
/// * [delegatee] 
@BuiltValue()
abstract class ProxyDelegationDTO implements Built<ProxyDelegationDTO, ProxyDelegationDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'scope')
  ProxyDelegationDTOScopeEnum get scope;
  // enum scopeEnum {  ALL,  CATEGORY_SPECIFIC,  };

  @BuiltValueField(wireName: r'category')
  ProxyDelegationDTOCategoryEnum? get category;
  // enum categoryEnum {  ROAD_DAMAGE,  WATER_SUPPLY,  STREET_LIGHT,  DRAINAGE,  GARBAGE,  ELECTRICITY,  TREE,  HEALTH_AND_SANITATION,  PUBLIC_INFRASTRUCTURE,  OTHER,  };

  @BuiltValueField(wireName: r'delegatedDate')
  DateTime get delegatedDate;

  @BuiltValueField(wireName: r'expiryDate')
  DateTime? get expiryDate;

  @BuiltValueField(wireName: r'active')
  bool get active;

  @BuiltValueField(wireName: r'ward')
  WardDTO get ward;

  @BuiltValueField(wireName: r'delegator')
  UserDTO get delegator;

  @BuiltValueField(wireName: r'delegatee')
  UserDTO get delegatee;

  ProxyDelegationDTO._();

  factory ProxyDelegationDTO([void updates(ProxyDelegationDTOBuilder b)]) = _$ProxyDelegationDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProxyDelegationDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProxyDelegationDTO> get serializer => _$ProxyDelegationDTOSerializer();
}

class _$ProxyDelegationDTOSerializer implements PrimitiveSerializer<ProxyDelegationDTO> {
  @override
  final Iterable<Type> types = const [ProxyDelegationDTO, _$ProxyDelegationDTO];

  @override
  final String wireName = r'ProxyDelegationDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProxyDelegationDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'scope';
    yield serializers.serialize(
      object.scope,
      specifiedType: const FullType(ProxyDelegationDTOScopeEnum),
    );
    if (object.category != null) {
      yield r'category';
      yield serializers.serialize(
        object.category,
        specifiedType: const FullType(ProxyDelegationDTOCategoryEnum),
      );
    }
    yield r'delegatedDate';
    yield serializers.serialize(
      object.delegatedDate,
      specifiedType: const FullType(DateTime),
    );
    if (object.expiryDate != null) {
      yield r'expiryDate';
      yield serializers.serialize(
        object.expiryDate,
        specifiedType: const FullType(DateTime),
      );
    }
    yield r'active';
    yield serializers.serialize(
      object.active,
      specifiedType: const FullType(bool),
    );
    yield r'ward';
    yield serializers.serialize(
      object.ward,
      specifiedType: const FullType(WardDTO),
    );
    yield r'delegator';
    yield serializers.serialize(
      object.delegator,
      specifiedType: const FullType(UserDTO),
    );
    yield r'delegatee';
    yield serializers.serialize(
      object.delegatee,
      specifiedType: const FullType(UserDTO),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ProxyDelegationDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProxyDelegationDTOBuilder result,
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
        case r'scope':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProxyDelegationDTOScopeEnum),
          ) as ProxyDelegationDTOScopeEnum;
          result.scope = valueDes;
          break;
        case r'category':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ProxyDelegationDTOCategoryEnum),
          ) as ProxyDelegationDTOCategoryEnum?;
          if (valueDes == null) continue;
          result.category = valueDes;
          break;
        case r'delegatedDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.delegatedDate = valueDes;
          break;
        case r'expiryDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.expiryDate = valueDes;
          break;
        case r'active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.active = valueDes;
          break;
        case r'ward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WardDTO),
          ) as WardDTO;
          result.ward.replace(valueDes);
          break;
        case r'delegator':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserDTO),
          ) as UserDTO;
          result.delegator.replace(valueDes);
          break;
        case r'delegatee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserDTO),
          ) as UserDTO;
          result.delegatee.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProxyDelegationDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProxyDelegationDTOBuilder();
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


class ProxyDelegationDTOScopeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ALL')
  static const ProxyDelegationDTOScopeEnum ALL = _$proxyDelegationDTOScopeEnum_ALL;
  @BuiltValueEnumConst(wireName: r'CATEGORY_SPECIFIC')
  static const ProxyDelegationDTOScopeEnum CATEGORY_SPECIFIC = _$proxyDelegationDTOScopeEnum_CATEGORY_SPECIFIC;

  static Serializer<ProxyDelegationDTOScopeEnum> get serializer => _$proxyDelegationDTOScopeEnumSerializer;

  const ProxyDelegationDTOScopeEnum._(String name): super(name);

  static BuiltSet<ProxyDelegationDTOScopeEnum> get values => _$proxyDelegationDTOScopeEnumValues;
  static ProxyDelegationDTOScopeEnum valueOf(String name) => _$proxyDelegationDTOScopeEnumValueOf(name);
}

class ProxyDelegationDTOCategoryEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ROAD_DAMAGE')
  static const ProxyDelegationDTOCategoryEnum ROAD_DAMAGE = _$proxyDelegationDTOCategoryEnum_ROAD_DAMAGE;
  @BuiltValueEnumConst(wireName: r'WATER_SUPPLY')
  static const ProxyDelegationDTOCategoryEnum WATER_SUPPLY = _$proxyDelegationDTOCategoryEnum_WATER_SUPPLY;
  @BuiltValueEnumConst(wireName: r'STREET_LIGHT')
  static const ProxyDelegationDTOCategoryEnum STREET_LIGHT = _$proxyDelegationDTOCategoryEnum_STREET_LIGHT;
  @BuiltValueEnumConst(wireName: r'DRAINAGE')
  static const ProxyDelegationDTOCategoryEnum DRAINAGE = _$proxyDelegationDTOCategoryEnum_DRAINAGE;
  @BuiltValueEnumConst(wireName: r'GARBAGE')
  static const ProxyDelegationDTOCategoryEnum GARBAGE = _$proxyDelegationDTOCategoryEnum_GARBAGE;
  @BuiltValueEnumConst(wireName: r'ELECTRICITY')
  static const ProxyDelegationDTOCategoryEnum ELECTRICITY = _$proxyDelegationDTOCategoryEnum_ELECTRICITY;
  @BuiltValueEnumConst(wireName: r'TREE')
  static const ProxyDelegationDTOCategoryEnum TREE = _$proxyDelegationDTOCategoryEnum_TREE;
  @BuiltValueEnumConst(wireName: r'HEALTH_AND_SANITATION')
  static const ProxyDelegationDTOCategoryEnum HEALTH_AND_SANITATION = _$proxyDelegationDTOCategoryEnum_HEALTH_AND_SANITATION;
  @BuiltValueEnumConst(wireName: r'PUBLIC_INFRASTRUCTURE')
  static const ProxyDelegationDTOCategoryEnum PUBLIC_INFRASTRUCTURE = _$proxyDelegationDTOCategoryEnum_PUBLIC_INFRASTRUCTURE;
  @BuiltValueEnumConst(wireName: r'OTHER')
  static const ProxyDelegationDTOCategoryEnum OTHER = _$proxyDelegationDTOCategoryEnum_OTHER;

  static Serializer<ProxyDelegationDTOCategoryEnum> get serializer => _$proxyDelegationDTOCategoryEnumSerializer;

  const ProxyDelegationDTOCategoryEnum._(String name): super(name);

  static BuiltSet<ProxyDelegationDTOCategoryEnum> get values => _$proxyDelegationDTOCategoryEnumValues;
  static ProxyDelegationDTOCategoryEnum valueOf(String name) => _$proxyDelegationDTOCategoryEnumValueOf(name);
}

