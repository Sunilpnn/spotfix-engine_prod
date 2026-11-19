//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:openapi/src/model/grama_panchayat_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ward_dto.g.dart';

/// WardDTO
///
/// Properties:
/// * [id] 
/// * [wardNumber] 
/// * [name] 
/// * [delimitationYear] 
/// * [totalVoters] 
/// * [description] 
/// * [panchayat] 
@BuiltValue()
abstract class WardDTO implements Built<WardDTO, WardDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'wardNumber')
  int get wardNumber;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'delimitationYear')
  int get delimitationYear;

  @BuiltValueField(wireName: r'totalVoters')
  int? get totalVoters;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'panchayat')
  GramaPanchayatDTO get panchayat;

  WardDTO._();

  factory WardDTO([void updates(WardDTOBuilder b)]) = _$WardDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WardDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WardDTO> get serializer => _$WardDTOSerializer();
}

class _$WardDTOSerializer implements PrimitiveSerializer<WardDTO> {
  @override
  final Iterable<Type> types = const [WardDTO, _$WardDTO];

  @override
  final String wireName = r'WardDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WardDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'wardNumber';
    yield serializers.serialize(
      object.wardNumber,
      specifiedType: const FullType(int),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'delimitationYear';
    yield serializers.serialize(
      object.delimitationYear,
      specifiedType: const FullType(int),
    );
    if (object.totalVoters != null) {
      yield r'totalVoters';
      yield serializers.serialize(
        object.totalVoters,
        specifiedType: const FullType(int),
      );
    }
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    yield r'panchayat';
    yield serializers.serialize(
      object.panchayat,
      specifiedType: const FullType(GramaPanchayatDTO),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WardDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WardDTOBuilder result,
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
        case r'wardNumber':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.wardNumber = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'delimitationYear':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.delimitationYear = valueDes;
          break;
        case r'totalVoters':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.totalVoters = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'panchayat':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GramaPanchayatDTO),
          ) as GramaPanchayatDTO;
          result.panchayat.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WardDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WardDTOBuilder();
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


