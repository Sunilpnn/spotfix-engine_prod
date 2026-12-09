//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'google_login_vm.g.dart';

/// Request body for Google sign-in
///
/// Properties:
/// * [idToken] - Google ID token (JWT) obtained from Google Sign-In on the device
@BuiltValue()
abstract class GoogleLoginVM implements Built<GoogleLoginVM, GoogleLoginVMBuilder> {
  /// Google ID token (JWT) obtained from Google Sign-In on the device
  @BuiltValueField(wireName: r'idToken')
  String get idToken;

  GoogleLoginVM._();

  factory GoogleLoginVM([void updates(GoogleLoginVMBuilder b)]) = _$GoogleLoginVM;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GoogleLoginVMBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GoogleLoginVM> get serializer => _$GoogleLoginVMSerializer();
}

class _$GoogleLoginVMSerializer implements PrimitiveSerializer<GoogleLoginVM> {
  @override
  final Iterable<Type> types = const [GoogleLoginVM, _$GoogleLoginVM];

  @override
  final String wireName = r'GoogleLoginVM';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GoogleLoginVM object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'idToken';
    yield serializers.serialize(
      object.idToken,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GoogleLoginVM object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GoogleLoginVMBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'idToken':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.idToken = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GoogleLoginVM deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GoogleLoginVMBuilder();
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


