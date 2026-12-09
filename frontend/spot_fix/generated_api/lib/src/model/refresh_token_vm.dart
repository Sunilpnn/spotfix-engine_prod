//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'refresh_token_vm.g.dart';

/// Request body for refreshing tokens
///
/// Properties:
/// * [refreshToken] - Valid refresh token JWT
@BuiltValue()
abstract class RefreshTokenVM implements Built<RefreshTokenVM, RefreshTokenVMBuilder> {
  /// Valid refresh token JWT
  @BuiltValueField(wireName: r'refresh_token')
  String get refreshToken;

  RefreshTokenVM._();

  factory RefreshTokenVM([void updates(RefreshTokenVMBuilder b)]) = _$RefreshTokenVM;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RefreshTokenVMBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RefreshTokenVM> get serializer => _$RefreshTokenVMSerializer();
}

class _$RefreshTokenVMSerializer implements PrimitiveSerializer<RefreshTokenVM> {
  @override
  final Iterable<Type> types = const [RefreshTokenVM, _$RefreshTokenVM];

  @override
  final String wireName = r'RefreshTokenVM';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RefreshTokenVM object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'refresh_token';
    yield serializers.serialize(
      object.refreshToken,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RefreshTokenVM object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RefreshTokenVMBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'refresh_token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.refreshToken = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RefreshTokenVM deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RefreshTokenVMBuilder();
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


