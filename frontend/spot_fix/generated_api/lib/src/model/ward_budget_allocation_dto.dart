//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/model/ward_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ward_budget_allocation_dto.g.dart';

/// WardBudgetAllocationDTO
///
/// Properties:
/// * [id] 
/// * [financialYear] 
/// * [schemeName] 
/// * [allocatedAmount] 
/// * [expendedAmount] 
/// * [fundSource] 
/// * [ward] 
@BuiltValue()
abstract class WardBudgetAllocationDTO implements Built<WardBudgetAllocationDTO, WardBudgetAllocationDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'financialYear')
  String get financialYear;

  @BuiltValueField(wireName: r'schemeName')
  String get schemeName;

  @BuiltValueField(wireName: r'allocatedAmount')
  num get allocatedAmount;

  @BuiltValueField(wireName: r'expendedAmount')
  num? get expendedAmount;

  @BuiltValueField(wireName: r'fundSource')
  WardBudgetAllocationDTOFundSourceEnum get fundSource;
  // enum fundSourceEnum {  PANCHAYAT_OWN_FUND,  STATE_PLAN_FUND,  CFC_GRANT,  WARD_DEVELOPMENT_FUND,  CSR_OR_PUBLIC_CONTRIBUTION,  };

  @BuiltValueField(wireName: r'ward')
  WardDTO get ward;

  WardBudgetAllocationDTO._();

  factory WardBudgetAllocationDTO([void updates(WardBudgetAllocationDTOBuilder b)]) = _$WardBudgetAllocationDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WardBudgetAllocationDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WardBudgetAllocationDTO> get serializer => _$WardBudgetAllocationDTOSerializer();
}

class _$WardBudgetAllocationDTOSerializer implements PrimitiveSerializer<WardBudgetAllocationDTO> {
  @override
  final Iterable<Type> types = const [WardBudgetAllocationDTO, _$WardBudgetAllocationDTO];

  @override
  final String wireName = r'WardBudgetAllocationDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WardBudgetAllocationDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'financialYear';
    yield serializers.serialize(
      object.financialYear,
      specifiedType: const FullType(String),
    );
    yield r'schemeName';
    yield serializers.serialize(
      object.schemeName,
      specifiedType: const FullType(String),
    );
    yield r'allocatedAmount';
    yield serializers.serialize(
      object.allocatedAmount,
      specifiedType: const FullType(num),
    );
    if (object.expendedAmount != null) {
      yield r'expendedAmount';
      yield serializers.serialize(
        object.expendedAmount,
        specifiedType: const FullType(num),
      );
    }
    yield r'fundSource';
    yield serializers.serialize(
      object.fundSource,
      specifiedType: const FullType(WardBudgetAllocationDTOFundSourceEnum),
    );
    yield r'ward';
    yield serializers.serialize(
      object.ward,
      specifiedType: const FullType(WardDTO),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WardBudgetAllocationDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WardBudgetAllocationDTOBuilder result,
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
        case r'financialYear':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.financialYear = valueDes;
          break;
        case r'schemeName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.schemeName = valueDes;
          break;
        case r'allocatedAmount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.allocatedAmount = valueDes;
          break;
        case r'expendedAmount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.expendedAmount = valueDes;
          break;
        case r'fundSource':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WardBudgetAllocationDTOFundSourceEnum),
          ) as WardBudgetAllocationDTOFundSourceEnum;
          result.fundSource = valueDes;
          break;
        case r'ward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WardDTO),
          ) as WardDTO;
          result.ward.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WardBudgetAllocationDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WardBudgetAllocationDTOBuilder();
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


class WardBudgetAllocationDTOFundSourceEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'PANCHAYAT_OWN_FUND')
  static const WardBudgetAllocationDTOFundSourceEnum PANCHAYAT_OWN_FUND = _$wardBudgetAllocationDTOFundSourceEnum_PANCHAYAT_OWN_FUND;
  @BuiltValueEnumConst(wireName: r'STATE_PLAN_FUND')
  static const WardBudgetAllocationDTOFundSourceEnum STATE_PLAN_FUND = _$wardBudgetAllocationDTOFundSourceEnum_STATE_PLAN_FUND;
  @BuiltValueEnumConst(wireName: r'CFC_GRANT')
  static const WardBudgetAllocationDTOFundSourceEnum CFC_GRANT = _$wardBudgetAllocationDTOFundSourceEnum_CFC_GRANT;
  @BuiltValueEnumConst(wireName: r'WARD_DEVELOPMENT_FUND')
  static const WardBudgetAllocationDTOFundSourceEnum WARD_DEVELOPMENT_FUND = _$wardBudgetAllocationDTOFundSourceEnum_WARD_DEVELOPMENT_FUND;
  @BuiltValueEnumConst(wireName: r'CSR_OR_PUBLIC_CONTRIBUTION')
  static const WardBudgetAllocationDTOFundSourceEnum CSR_OR_PUBLIC_CONTRIBUTION = _$wardBudgetAllocationDTOFundSourceEnum_CSR_OR_PUBLIC_CONTRIBUTION;

  static Serializer<WardBudgetAllocationDTOFundSourceEnum> get serializer => _$wardBudgetAllocationDTOFundSourceEnumSerializer;

  const WardBudgetAllocationDTOFundSourceEnum._(String name): super(name);

  static BuiltSet<WardBudgetAllocationDTOFundSourceEnum> get values => _$wardBudgetAllocationDTOFundSourceEnumValues;
  static WardBudgetAllocationDTOFundSourceEnum valueOf(String name) => _$wardBudgetAllocationDTOFundSourceEnumValueOf(name);
}

