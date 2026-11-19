//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:openapi/src/model/ward_tenure_dto.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ward_member_rating_dto.g.dart';

/// WardMemberRatingDTO
///
/// Properties:
/// * [id] 
/// * [ratingScore] 
/// * [responsivenessScore] 
/// * [executionScore] 
/// * [feedback] 
/// * [createdDate] 
/// * [wardTenure] 
/// * [citizen] 
@BuiltValue()
abstract class WardMemberRatingDTO implements Built<WardMemberRatingDTO, WardMemberRatingDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'ratingScore')
  int get ratingScore;

  @BuiltValueField(wireName: r'responsivenessScore')
  int? get responsivenessScore;

  @BuiltValueField(wireName: r'executionScore')
  int? get executionScore;

  @BuiltValueField(wireName: r'feedback')
  String? get feedback;

  @BuiltValueField(wireName: r'createdDate')
  DateTime get createdDate;

  @BuiltValueField(wireName: r'wardTenure')
  WardTenureDTO get wardTenure;

  @BuiltValueField(wireName: r'citizen')
  UserDTO get citizen;

  WardMemberRatingDTO._();

  factory WardMemberRatingDTO([void updates(WardMemberRatingDTOBuilder b)]) = _$WardMemberRatingDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WardMemberRatingDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WardMemberRatingDTO> get serializer => _$WardMemberRatingDTOSerializer();
}

class _$WardMemberRatingDTOSerializer implements PrimitiveSerializer<WardMemberRatingDTO> {
  @override
  final Iterable<Type> types = const [WardMemberRatingDTO, _$WardMemberRatingDTO];

  @override
  final String wireName = r'WardMemberRatingDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WardMemberRatingDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    yield r'ratingScore';
    yield serializers.serialize(
      object.ratingScore,
      specifiedType: const FullType(int),
    );
    if (object.responsivenessScore != null) {
      yield r'responsivenessScore';
      yield serializers.serialize(
        object.responsivenessScore,
        specifiedType: const FullType(int),
      );
    }
    if (object.executionScore != null) {
      yield r'executionScore';
      yield serializers.serialize(
        object.executionScore,
        specifiedType: const FullType(int),
      );
    }
    if (object.feedback != null) {
      yield r'feedback';
      yield serializers.serialize(
        object.feedback,
        specifiedType: const FullType(String),
      );
    }
    yield r'createdDate';
    yield serializers.serialize(
      object.createdDate,
      specifiedType: const FullType(DateTime),
    );
    yield r'wardTenure';
    yield serializers.serialize(
      object.wardTenure,
      specifiedType: const FullType(WardTenureDTO),
    );
    yield r'citizen';
    yield serializers.serialize(
      object.citizen,
      specifiedType: const FullType(UserDTO),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WardMemberRatingDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WardMemberRatingDTOBuilder result,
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
        case r'ratingScore':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.ratingScore = valueDes;
          break;
        case r'responsivenessScore':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.responsivenessScore = valueDes;
          break;
        case r'executionScore':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.executionScore = valueDes;
          break;
        case r'feedback':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.feedback = valueDes;
          break;
        case r'createdDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdDate = valueDes;
          break;
        case r'wardTenure':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WardTenureDTO),
          ) as WardTenureDTO;
          result.wardTenure.replace(valueDes);
          break;
        case r'citizen':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserDTO),
          ) as UserDTO;
          result.citizen.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WardMemberRatingDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WardMemberRatingDTOBuilder();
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


