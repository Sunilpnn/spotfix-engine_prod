//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'grama_panchayat_dto.g.dart';

/// GramaPanchayatDTO
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [lsgdCode] 
/// * [district] 
/// * [block] 
@BuiltValue()
abstract class GramaPanchayatDTO implements Built<GramaPanchayatDTO, GramaPanchayatDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'lsgdCode')
  String get lsgdCode;

  @BuiltValueField(wireName: r'district')
  String get district;

  @BuiltValueField(wireName: r'block')
  String? get block;

  GramaPanchayatDTO._();

  factory GramaPanchayatDTO([void updates(GramaPanchayatDTOBuilder b)]) = _$GramaPanchayatDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GramaPanchayatDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GramaPanchayatDTO> get serializer => _$GramaPanchayatDTOSerializer();
}

class _$GramaPanchayatDTOSerializer implements PrimitiveSerializer<GramaPanchayatDTO> {
  @override
  final Iterable<Type> types = const [GramaPanchayatDTO, _$GramaPanchayatDTO];

  @override
  final String wireName = r'GramaPanchayatDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GramaPanchayatDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'lsgdCode';
    yield serializers.serialize(
      object.lsgdCode,
      specifiedType: const FullType(String),
    );
    yield r'district';
    yield serializers.serialize(
      object.district,
      specifiedType: const FullType(String),
    );
    if (object.block != null) {
      yield r'block';
      yield serializers.serialize(
        object.block,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GramaPanchayatDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GramaPanchayatDTOBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'lsgdCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.lsgdCode = valueDes;
          break;
        case r'district':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.district = valueDes;
          break;
        case r'block':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.block = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GramaPanchayatDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GramaPanchayatDTOBuilder();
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


