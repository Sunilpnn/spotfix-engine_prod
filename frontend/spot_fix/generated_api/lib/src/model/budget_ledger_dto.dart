//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/model/work_plan_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'budget_ledger_dto.g.dart';

/// BudgetLedgerDTO
///
/// Properties:
/// * [id] 
/// * [fundSource] 
/// * [sanctionOrderNumber] 
/// * [allocatedAmount] 
/// * [disbursedAmount] 
/// * [transactionDate] 
/// * [contractorName] 
/// * [contractorPanOrGstin] 
/// * [invoiceUrl] 
/// * [workPlan] 
@BuiltValue()
abstract class BudgetLedgerDTO implements Built<BudgetLedgerDTO, BudgetLedgerDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'fundSource')
  BudgetLedgerDTOFundSourceEnum get fundSource;
  // enum fundSourceEnum {  PANCHAYAT_OWN_FUND,  STATE_PLAN_FUND,  CFC_GRANT,  WARD_DEVELOPMENT_FUND,  CSR_OR_PUBLIC_CONTRIBUTION,  };

  @BuiltValueField(wireName: r'sanctionOrderNumber')
  String get sanctionOrderNumber;

  @BuiltValueField(wireName: r'allocatedAmount')
  num get allocatedAmount;

  @BuiltValueField(wireName: r'disbursedAmount')
  num? get disbursedAmount;

  @BuiltValueField(wireName: r'transactionDate')
  DateTime get transactionDate;

  @BuiltValueField(wireName: r'contractorName')
  String? get contractorName;

  @BuiltValueField(wireName: r'contractorPanOrGstin')
  String? get contractorPanOrGstin;

  @BuiltValueField(wireName: r'invoiceUrl')
  String? get invoiceUrl;

  @BuiltValueField(wireName: r'workPlan')
  WorkPlanDTO get workPlan;

  BudgetLedgerDTO._();

  factory BudgetLedgerDTO([void updates(BudgetLedgerDTOBuilder b)]) = _$BudgetLedgerDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BudgetLedgerDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BudgetLedgerDTO> get serializer => _$BudgetLedgerDTOSerializer();
}

class _$BudgetLedgerDTOSerializer implements PrimitiveSerializer<BudgetLedgerDTO> {
  @override
  final Iterable<Type> types = const [BudgetLedgerDTO, _$BudgetLedgerDTO];

  @override
  final String wireName = r'BudgetLedgerDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BudgetLedgerDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'fundSource';
    yield serializers.serialize(
      object.fundSource,
      specifiedType: const FullType(BudgetLedgerDTOFundSourceEnum),
    );
    yield r'sanctionOrderNumber';
    yield serializers.serialize(
      object.sanctionOrderNumber,
      specifiedType: const FullType(String),
    );
    yield r'allocatedAmount';
    yield serializers.serialize(
      object.allocatedAmount,
      specifiedType: const FullType(num),
    );
    if (object.disbursedAmount != null) {
      yield r'disbursedAmount';
      yield serializers.serialize(
        object.disbursedAmount,
        specifiedType: const FullType(num),
      );
    }
    yield r'transactionDate';
    yield serializers.serialize(
      object.transactionDate,
      specifiedType: const FullType(DateTime),
    );
    if (object.contractorName != null) {
      yield r'contractorName';
      yield serializers.serialize(
        object.contractorName,
        specifiedType: const FullType(String),
      );
    }
    if (object.contractorPanOrGstin != null) {
      yield r'contractorPanOrGstin';
      yield serializers.serialize(
        object.contractorPanOrGstin,
        specifiedType: const FullType(String),
      );
    }
    if (object.invoiceUrl != null) {
      yield r'invoiceUrl';
      yield serializers.serialize(
        object.invoiceUrl,
        specifiedType: const FullType(String),
      );
    }
    yield r'workPlan';
    yield serializers.serialize(
      object.workPlan,
      specifiedType: const FullType(WorkPlanDTO),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BudgetLedgerDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BudgetLedgerDTOBuilder result,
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
        case r'fundSource':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BudgetLedgerDTOFundSourceEnum),
          ) as BudgetLedgerDTOFundSourceEnum;
          result.fundSource = valueDes;
          break;
        case r'sanctionOrderNumber':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sanctionOrderNumber = valueDes;
          break;
        case r'allocatedAmount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.allocatedAmount = valueDes;
          break;
        case r'disbursedAmount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.disbursedAmount = valueDes;
          break;
        case r'transactionDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.transactionDate = valueDes;
          break;
        case r'contractorName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.contractorName = valueDes;
          break;
        case r'contractorPanOrGstin':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.contractorPanOrGstin = valueDes;
          break;
        case r'invoiceUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.invoiceUrl = valueDes;
          break;
        case r'workPlan':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WorkPlanDTO),
          ) as WorkPlanDTO;
          result.workPlan.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BudgetLedgerDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BudgetLedgerDTOBuilder();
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


class BudgetLedgerDTOFundSourceEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'PANCHAYAT_OWN_FUND')
  static const BudgetLedgerDTOFundSourceEnum PANCHAYAT_OWN_FUND = _$budgetLedgerDTOFundSourceEnum_PANCHAYAT_OWN_FUND;
  @BuiltValueEnumConst(wireName: r'STATE_PLAN_FUND')
  static const BudgetLedgerDTOFundSourceEnum STATE_PLAN_FUND = _$budgetLedgerDTOFundSourceEnum_STATE_PLAN_FUND;
  @BuiltValueEnumConst(wireName: r'CFC_GRANT')
  static const BudgetLedgerDTOFundSourceEnum CFC_GRANT = _$budgetLedgerDTOFundSourceEnum_CFC_GRANT;
  @BuiltValueEnumConst(wireName: r'WARD_DEVELOPMENT_FUND')
  static const BudgetLedgerDTOFundSourceEnum WARD_DEVELOPMENT_FUND = _$budgetLedgerDTOFundSourceEnum_WARD_DEVELOPMENT_FUND;
  @BuiltValueEnumConst(wireName: r'CSR_OR_PUBLIC_CONTRIBUTION')
  static const BudgetLedgerDTOFundSourceEnum CSR_OR_PUBLIC_CONTRIBUTION = _$budgetLedgerDTOFundSourceEnum_CSR_OR_PUBLIC_CONTRIBUTION;

  static Serializer<BudgetLedgerDTOFundSourceEnum> get serializer => _$budgetLedgerDTOFundSourceEnumSerializer;

  const BudgetLedgerDTOFundSourceEnum._(String name): super(name);

  static BuiltSet<BudgetLedgerDTOFundSourceEnum> get values => _$budgetLedgerDTOFundSourceEnumValues;
  static BudgetLedgerDTOFundSourceEnum valueOf(String name) => _$budgetLedgerDTOFundSourceEnumValueOf(name);
}

