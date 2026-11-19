//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ward_dashboard_dto.g.dart';

/// WardDashboardDTO
///
/// Properties:
/// * [wardId] 
/// * [wardNumber] 
/// * [wardName] 
/// * [totalTickets] 
/// * [openTickets] 
/// * [underReviewTickets] 
/// * [approvedTickets] 
/// * [assignedTickets] 
/// * [inProgressTickets] 
/// * [resolvedTickets] 
/// * [rejectedTickets] 
/// * [closedTickets] 
/// * [resolutionRate] 
@BuiltValue()
abstract class WardDashboardDTO implements Built<WardDashboardDTO, WardDashboardDTOBuilder> {
  @BuiltValueField(wireName: r'wardId')
  int? get wardId;

  @BuiltValueField(wireName: r'wardNumber')
  int? get wardNumber;

  @BuiltValueField(wireName: r'wardName')
  String? get wardName;

  @BuiltValueField(wireName: r'totalTickets')
  int? get totalTickets;

  @BuiltValueField(wireName: r'openTickets')
  int? get openTickets;

  @BuiltValueField(wireName: r'underReviewTickets')
  int? get underReviewTickets;

  @BuiltValueField(wireName: r'approvedTickets')
  int? get approvedTickets;

  @BuiltValueField(wireName: r'assignedTickets')
  int? get assignedTickets;

  @BuiltValueField(wireName: r'inProgressTickets')
  int? get inProgressTickets;

  @BuiltValueField(wireName: r'resolvedTickets')
  int? get resolvedTickets;

  @BuiltValueField(wireName: r'rejectedTickets')
  int? get rejectedTickets;

  @BuiltValueField(wireName: r'closedTickets')
  int? get closedTickets;

  @BuiltValueField(wireName: r'resolutionRate')
  double? get resolutionRate;

  WardDashboardDTO._();

  factory WardDashboardDTO([void updates(WardDashboardDTOBuilder b)]) = _$WardDashboardDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WardDashboardDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WardDashboardDTO> get serializer => _$WardDashboardDTOSerializer();
}

class _$WardDashboardDTOSerializer implements PrimitiveSerializer<WardDashboardDTO> {
  @override
  final Iterable<Type> types = const [WardDashboardDTO, _$WardDashboardDTO];

  @override
  final String wireName = r'WardDashboardDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WardDashboardDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.wardId != null) {
      yield r'wardId';
      yield serializers.serialize(
        object.wardId,
        specifiedType: const FullType(int),
      );
    }
    if (object.wardNumber != null) {
      yield r'wardNumber';
      yield serializers.serialize(
        object.wardNumber,
        specifiedType: const FullType(int),
      );
    }
    if (object.wardName != null) {
      yield r'wardName';
      yield serializers.serialize(
        object.wardName,
        specifiedType: const FullType(String),
      );
    }
    if (object.totalTickets != null) {
      yield r'totalTickets';
      yield serializers.serialize(
        object.totalTickets,
        specifiedType: const FullType(int),
      );
    }
    if (object.openTickets != null) {
      yield r'openTickets';
      yield serializers.serialize(
        object.openTickets,
        specifiedType: const FullType(int),
      );
    }
    if (object.underReviewTickets != null) {
      yield r'underReviewTickets';
      yield serializers.serialize(
        object.underReviewTickets,
        specifiedType: const FullType(int),
      );
    }
    if (object.approvedTickets != null) {
      yield r'approvedTickets';
      yield serializers.serialize(
        object.approvedTickets,
        specifiedType: const FullType(int),
      );
    }
    if (object.assignedTickets != null) {
      yield r'assignedTickets';
      yield serializers.serialize(
        object.assignedTickets,
        specifiedType: const FullType(int),
      );
    }
    if (object.inProgressTickets != null) {
      yield r'inProgressTickets';
      yield serializers.serialize(
        object.inProgressTickets,
        specifiedType: const FullType(int),
      );
    }
    if (object.resolvedTickets != null) {
      yield r'resolvedTickets';
      yield serializers.serialize(
        object.resolvedTickets,
        specifiedType: const FullType(int),
      );
    }
    if (object.rejectedTickets != null) {
      yield r'rejectedTickets';
      yield serializers.serialize(
        object.rejectedTickets,
        specifiedType: const FullType(int),
      );
    }
    if (object.closedTickets != null) {
      yield r'closedTickets';
      yield serializers.serialize(
        object.closedTickets,
        specifiedType: const FullType(int),
      );
    }
    if (object.resolutionRate != null) {
      yield r'resolutionRate';
      yield serializers.serialize(
        object.resolutionRate,
        specifiedType: const FullType(double),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    WardDashboardDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WardDashboardDTOBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'wardId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.wardId = valueDes;
          break;
        case r'wardNumber':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.wardNumber = valueDes;
          break;
        case r'wardName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.wardName = valueDes;
          break;
        case r'totalTickets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.totalTickets = valueDes;
          break;
        case r'openTickets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.openTickets = valueDes;
          break;
        case r'underReviewTickets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.underReviewTickets = valueDes;
          break;
        case r'approvedTickets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.approvedTickets = valueDes;
          break;
        case r'assignedTickets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.assignedTickets = valueDes;
          break;
        case r'inProgressTickets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.inProgressTickets = valueDes;
          break;
        case r'resolvedTickets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.resolvedTickets = valueDes;
          break;
        case r'rejectedTickets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.rejectedTickets = valueDes;
          break;
        case r'closedTickets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.closedTickets = valueDes;
          break;
        case r'resolutionRate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.resolutionRate = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WardDashboardDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WardDashboardDTOBuilder();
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


