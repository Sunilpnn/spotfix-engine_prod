//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:openapi/src/model/ward_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_profile_dto.g.dart';

/// UserProfileDTO
///
/// Properties:
/// * [id] 
/// * [phone] 
/// * [address] 
/// * [avatarUrl] 
/// * [bio] 
/// * [userRole] 
/// * [totalPoints] 
/// * [voterIdNumber] 
/// * [isVerifiedResident] 
/// * [user] 
/// * [ward] 
@BuiltValue()
abstract class UserProfileDTO implements Built<UserProfileDTO, UserProfileDTOBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'phone')
  String? get phone;

  @BuiltValueField(wireName: r'address')
  String? get address;

  @BuiltValueField(wireName: r'avatarUrl')
  String? get avatarUrl;

  @BuiltValueField(wireName: r'bio')
  String? get bio;

  @BuiltValueField(wireName: r'userRole')
  UserProfileDTOUserRoleEnum get userRole;
  // enum userRoleEnum {  CITIZEN,  WARD_MEMBER,  PANCHAYAT_SECRETARY,  ADMIN,  };

  @BuiltValueField(wireName: r'totalPoints')
  int get totalPoints;

  @BuiltValueField(wireName: r'voterIdNumber')
  String? get voterIdNumber;

  @BuiltValueField(wireName: r'isVerifiedResident')
  bool get isVerifiedResident;

  @BuiltValueField(wireName: r'user')
  UserDTO get user;

  @BuiltValueField(wireName: r'ward')
  WardDTO get ward;

  UserProfileDTO._();

  factory UserProfileDTO([void updates(UserProfileDTOBuilder b)]) = _$UserProfileDTO;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UserProfileDTOBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UserProfileDTO> get serializer => _$UserProfileDTOSerializer();
}

class _$UserProfileDTOSerializer implements PrimitiveSerializer<UserProfileDTO> {
  @override
  final Iterable<Type> types = const [UserProfileDTO, _$UserProfileDTO];

  @override
  final String wireName = r'UserProfileDTO';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UserProfileDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    if (object.phone != null) {
      yield r'phone';
      yield serializers.serialize(
        object.phone,
        specifiedType: const FullType(String),
      );
    }
    if (object.address != null) {
      yield r'address';
      yield serializers.serialize(
        object.address,
        specifiedType: const FullType(String),
      );
    }
    if (object.avatarUrl != null) {
      yield r'avatarUrl';
      yield serializers.serialize(
        object.avatarUrl,
        specifiedType: const FullType(String),
      );
    }
    if (object.bio != null) {
      yield r'bio';
      yield serializers.serialize(
        object.bio,
        specifiedType: const FullType(String),
      );
    }
    yield r'userRole';
    yield serializers.serialize(
      object.userRole,
      specifiedType: const FullType(UserProfileDTOUserRoleEnum),
    );
    yield r'totalPoints';
    yield serializers.serialize(
      object.totalPoints,
      specifiedType: const FullType(int),
    );
    if (object.voterIdNumber != null) {
      yield r'voterIdNumber';
      yield serializers.serialize(
        object.voterIdNumber,
        specifiedType: const FullType(String),
      );
    }
    yield r'isVerifiedResident';
    yield serializers.serialize(
      object.isVerifiedResident,
      specifiedType: const FullType(bool),
    );
    yield r'user';
    yield serializers.serialize(
      object.user,
      specifiedType: const FullType(UserDTO),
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
    UserProfileDTO object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UserProfileDTOBuilder result,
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
        case r'phone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.phone = valueDes;
          break;
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.address = valueDes;
          break;
        case r'avatarUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.avatarUrl = valueDes;
          break;
        case r'bio':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.bio = valueDes;
          break;
        case r'userRole':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserProfileDTOUserRoleEnum),
          ) as UserProfileDTOUserRoleEnum;
          result.userRole = valueDes;
          break;
        case r'totalPoints':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.totalPoints = valueDes;
          break;
        case r'voterIdNumber':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.voterIdNumber = valueDes;
          break;
        case r'isVerifiedResident':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isVerifiedResident = valueDes;
          break;
        case r'user':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserDTO),
          ) as UserDTO;
          result.user.replace(valueDes);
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
  UserProfileDTO deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserProfileDTOBuilder();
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


class UserProfileDTOUserRoleEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'CITIZEN')
  static const UserProfileDTOUserRoleEnum CITIZEN = _$userProfileDTOUserRoleEnum_CITIZEN;
  @BuiltValueEnumConst(wireName: r'WARD_MEMBER')
  static const UserProfileDTOUserRoleEnum WARD_MEMBER = _$userProfileDTOUserRoleEnum_WARD_MEMBER;
  @BuiltValueEnumConst(wireName: r'PANCHAYAT_SECRETARY')
  static const UserProfileDTOUserRoleEnum PANCHAYAT_SECRETARY = _$userProfileDTOUserRoleEnum_PANCHAYAT_SECRETARY;
  @BuiltValueEnumConst(wireName: r'ADMIN')
  static const UserProfileDTOUserRoleEnum ADMIN = _$userProfileDTOUserRoleEnum_ADMIN;

  static Serializer<UserProfileDTOUserRoleEnum> get serializer => _$userProfileDTOUserRoleEnumSerializer;

  const UserProfileDTOUserRoleEnum._(String name): super(name);

  static BuiltSet<UserProfileDTOUserRoleEnum> get values => _$userProfileDTOUserRoleEnumValues;
  static UserProfileDTOUserRoleEnum valueOf(String name) => _$userProfileDTOUserRoleEnumValueOf(name);
}

