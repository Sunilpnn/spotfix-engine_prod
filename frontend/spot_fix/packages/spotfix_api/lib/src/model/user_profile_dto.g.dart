// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UserProfileDTOCWProxy {
  UserProfileDTO id(int? id);

  UserProfileDTO phone(String? phone);

  UserProfileDTO address(String? address);

  UserProfileDTO avatarUrl(String? avatarUrl);

  UserProfileDTO bio(String? bio);

  UserProfileDTO userRole(UserProfileDTOUserRoleEnum userRole);

  UserProfileDTO totalPoints(int totalPoints);

  UserProfileDTO voterIdNumber(String? voterIdNumber);

  UserProfileDTO isVerifiedResident(bool isVerifiedResident);

  UserProfileDTO user(UserDTO user);

  UserProfileDTO ward(WardDTO ward);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UserProfileDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UserProfileDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  UserProfileDTO call({
    int? id,
    String? phone,
    String? address,
    String? avatarUrl,
    String? bio,
    UserProfileDTOUserRoleEnum userRole,
    int totalPoints,
    String? voterIdNumber,
    bool isVerifiedResident,
    UserDTO user,
    WardDTO ward,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfUserProfileDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfUserProfileDTO.copyWith.fieldName(...)`
class _$UserProfileDTOCWProxyImpl implements _$UserProfileDTOCWProxy {
  const _$UserProfileDTOCWProxyImpl(this._value);

  final UserProfileDTO _value;

  @override
  UserProfileDTO id(int? id) => this(id: id);

  @override
  UserProfileDTO phone(String? phone) => this(phone: phone);

  @override
  UserProfileDTO address(String? address) => this(address: address);

  @override
  UserProfileDTO avatarUrl(String? avatarUrl) => this(avatarUrl: avatarUrl);

  @override
  UserProfileDTO bio(String? bio) => this(bio: bio);

  @override
  UserProfileDTO userRole(UserProfileDTOUserRoleEnum userRole) =>
      this(userRole: userRole);

  @override
  UserProfileDTO totalPoints(int totalPoints) => this(totalPoints: totalPoints);

  @override
  UserProfileDTO voterIdNumber(String? voterIdNumber) =>
      this(voterIdNumber: voterIdNumber);

  @override
  UserProfileDTO isVerifiedResident(bool isVerifiedResident) =>
      this(isVerifiedResident: isVerifiedResident);

  @override
  UserProfileDTO user(UserDTO user) => this(user: user);

  @override
  UserProfileDTO ward(WardDTO ward) => this(ward: ward);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UserProfileDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UserProfileDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  UserProfileDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? phone = const $CopyWithPlaceholder(),
    Object? address = const $CopyWithPlaceholder(),
    Object? avatarUrl = const $CopyWithPlaceholder(),
    Object? bio = const $CopyWithPlaceholder(),
    Object? userRole = const $CopyWithPlaceholder(),
    Object? totalPoints = const $CopyWithPlaceholder(),
    Object? voterIdNumber = const $CopyWithPlaceholder(),
    Object? isVerifiedResident = const $CopyWithPlaceholder(),
    Object? user = const $CopyWithPlaceholder(),
    Object? ward = const $CopyWithPlaceholder(),
  }) {
    return UserProfileDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      phone: phone == const $CopyWithPlaceholder()
          ? _value.phone
          // ignore: cast_nullable_to_non_nullable
          : phone as String?,
      address: address == const $CopyWithPlaceholder()
          ? _value.address
          // ignore: cast_nullable_to_non_nullable
          : address as String?,
      avatarUrl: avatarUrl == const $CopyWithPlaceholder()
          ? _value.avatarUrl
          // ignore: cast_nullable_to_non_nullable
          : avatarUrl as String?,
      bio: bio == const $CopyWithPlaceholder()
          ? _value.bio
          // ignore: cast_nullable_to_non_nullable
          : bio as String?,
      userRole: userRole == const $CopyWithPlaceholder()
          ? _value.userRole
          // ignore: cast_nullable_to_non_nullable
          : userRole as UserProfileDTOUserRoleEnum,
      totalPoints: totalPoints == const $CopyWithPlaceholder()
          ? _value.totalPoints
          // ignore: cast_nullable_to_non_nullable
          : totalPoints as int,
      voterIdNumber: voterIdNumber == const $CopyWithPlaceholder()
          ? _value.voterIdNumber
          // ignore: cast_nullable_to_non_nullable
          : voterIdNumber as String?,
      isVerifiedResident: isVerifiedResident == const $CopyWithPlaceholder()
          ? _value.isVerifiedResident
          // ignore: cast_nullable_to_non_nullable
          : isVerifiedResident as bool,
      user: user == const $CopyWithPlaceholder()
          ? _value.user
          // ignore: cast_nullable_to_non_nullable
          : user as UserDTO,
      ward: ward == const $CopyWithPlaceholder()
          ? _value.ward
          // ignore: cast_nullable_to_non_nullable
          : ward as WardDTO,
    );
  }
}

extension $UserProfileDTOCopyWith on UserProfileDTO {
  /// Returns a callable class that can be used as follows: `instanceOfUserProfileDTO.copyWith(...)` or like so:`instanceOfUserProfileDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UserProfileDTOCWProxy get copyWith => _$UserProfileDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfileDTO _$UserProfileDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UserProfileDTO', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'userRole',
          'totalPoints',
          'isVerifiedResident',
          'user',
          'ward',
        ],
      );
      final val = UserProfileDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        phone: $checkedConvert('phone', (v) => v as String?),
        address: $checkedConvert('address', (v) => v as String?),
        avatarUrl: $checkedConvert('avatarUrl', (v) => v as String?),
        bio: $checkedConvert('bio', (v) => v as String?),
        userRole: $checkedConvert(
          'userRole',
          (v) => $enumDecode(_$UserProfileDTOUserRoleEnumEnumMap, v),
        ),
        totalPoints: $checkedConvert('totalPoints', (v) => (v as num).toInt()),
        voterIdNumber: $checkedConvert('voterIdNumber', (v) => v as String?),
        isVerifiedResident: $checkedConvert(
          'isVerifiedResident',
          (v) => v as bool,
        ),
        user: $checkedConvert(
          'user',
          (v) => UserDTO.fromJson(v as Map<String, dynamic>),
        ),
        ward: $checkedConvert(
          'ward',
          (v) => WardDTO.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$UserProfileDTOToJson(UserProfileDTO instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'phone': ?instance.phone,
      'address': ?instance.address,
      'avatarUrl': ?instance.avatarUrl,
      'bio': ?instance.bio,
      'userRole': _$UserProfileDTOUserRoleEnumEnumMap[instance.userRole]!,
      'totalPoints': instance.totalPoints,
      'voterIdNumber': ?instance.voterIdNumber,
      'isVerifiedResident': instance.isVerifiedResident,
      'user': instance.user.toJson(),
      'ward': instance.ward.toJson(),
    };

const _$UserProfileDTOUserRoleEnumEnumMap = {
  UserProfileDTOUserRoleEnum.CITIZEN: 'CITIZEN',
  UserProfileDTOUserRoleEnum.WARD_MEMBER: 'WARD_MEMBER',
  UserProfileDTOUserRoleEnum.PANCHAYAT_SECRETARY: 'PANCHAYAT_SECRETARY',
  UserProfileDTOUserRoleEnum.ADMIN: 'ADMIN',
};
