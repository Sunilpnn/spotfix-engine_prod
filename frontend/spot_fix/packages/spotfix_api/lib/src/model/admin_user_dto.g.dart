// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserDTOCWProxy {
  AdminUserDTO id(int? id);

  AdminUserDTO login(String login);

  AdminUserDTO firstName(String? firstName);

  AdminUserDTO lastName(String? lastName);

  AdminUserDTO email(String? email);

  AdminUserDTO imageUrl(String? imageUrl);

  AdminUserDTO activated(bool? activated);

  AdminUserDTO langKey(String? langKey);

  AdminUserDTO createdBy(String? createdBy);

  AdminUserDTO createdDate(DateTime? createdDate);

  AdminUserDTO lastModifiedBy(String? lastModifiedBy);

  AdminUserDTO lastModifiedDate(DateTime? lastModifiedDate);

  AdminUserDTO authorities(Set<String>? authorities);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminUserDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminUserDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminUserDTO call({
    int? id,
    String login,
    String? firstName,
    String? lastName,
    String? email,
    String? imageUrl,
    bool? activated,
    String? langKey,
    String? createdBy,
    DateTime? createdDate,
    String? lastModifiedBy,
    DateTime? lastModifiedDate,
    Set<String>? authorities,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminUserDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminUserDTO.copyWith.fieldName(...)`
class _$AdminUserDTOCWProxyImpl implements _$AdminUserDTOCWProxy {
  const _$AdminUserDTOCWProxyImpl(this._value);

  final AdminUserDTO _value;

  @override
  AdminUserDTO id(int? id) => this(id: id);

  @override
  AdminUserDTO login(String login) => this(login: login);

  @override
  AdminUserDTO firstName(String? firstName) => this(firstName: firstName);

  @override
  AdminUserDTO lastName(String? lastName) => this(lastName: lastName);

  @override
  AdminUserDTO email(String? email) => this(email: email);

  @override
  AdminUserDTO imageUrl(String? imageUrl) => this(imageUrl: imageUrl);

  @override
  AdminUserDTO activated(bool? activated) => this(activated: activated);

  @override
  AdminUserDTO langKey(String? langKey) => this(langKey: langKey);

  @override
  AdminUserDTO createdBy(String? createdBy) => this(createdBy: createdBy);

  @override
  AdminUserDTO createdDate(DateTime? createdDate) =>
      this(createdDate: createdDate);

  @override
  AdminUserDTO lastModifiedBy(String? lastModifiedBy) =>
      this(lastModifiedBy: lastModifiedBy);

  @override
  AdminUserDTO lastModifiedDate(DateTime? lastModifiedDate) =>
      this(lastModifiedDate: lastModifiedDate);

  @override
  AdminUserDTO authorities(Set<String>? authorities) =>
      this(authorities: authorities);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminUserDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminUserDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminUserDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? login = const $CopyWithPlaceholder(),
    Object? firstName = const $CopyWithPlaceholder(),
    Object? lastName = const $CopyWithPlaceholder(),
    Object? email = const $CopyWithPlaceholder(),
    Object? imageUrl = const $CopyWithPlaceholder(),
    Object? activated = const $CopyWithPlaceholder(),
    Object? langKey = const $CopyWithPlaceholder(),
    Object? createdBy = const $CopyWithPlaceholder(),
    Object? createdDate = const $CopyWithPlaceholder(),
    Object? lastModifiedBy = const $CopyWithPlaceholder(),
    Object? lastModifiedDate = const $CopyWithPlaceholder(),
    Object? authorities = const $CopyWithPlaceholder(),
  }) {
    return AdminUserDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      login: login == const $CopyWithPlaceholder()
          ? _value.login
          // ignore: cast_nullable_to_non_nullable
          : login as String,
      firstName: firstName == const $CopyWithPlaceholder()
          ? _value.firstName
          // ignore: cast_nullable_to_non_nullable
          : firstName as String?,
      lastName: lastName == const $CopyWithPlaceholder()
          ? _value.lastName
          // ignore: cast_nullable_to_non_nullable
          : lastName as String?,
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String?,
      imageUrl: imageUrl == const $CopyWithPlaceholder()
          ? _value.imageUrl
          // ignore: cast_nullable_to_non_nullable
          : imageUrl as String?,
      activated: activated == const $CopyWithPlaceholder()
          ? _value.activated
          // ignore: cast_nullable_to_non_nullable
          : activated as bool?,
      langKey: langKey == const $CopyWithPlaceholder()
          ? _value.langKey
          // ignore: cast_nullable_to_non_nullable
          : langKey as String?,
      createdBy: createdBy == const $CopyWithPlaceholder()
          ? _value.createdBy
          // ignore: cast_nullable_to_non_nullable
          : createdBy as String?,
      createdDate: createdDate == const $CopyWithPlaceholder()
          ? _value.createdDate
          // ignore: cast_nullable_to_non_nullable
          : createdDate as DateTime?,
      lastModifiedBy: lastModifiedBy == const $CopyWithPlaceholder()
          ? _value.lastModifiedBy
          // ignore: cast_nullable_to_non_nullable
          : lastModifiedBy as String?,
      lastModifiedDate: lastModifiedDate == const $CopyWithPlaceholder()
          ? _value.lastModifiedDate
          // ignore: cast_nullable_to_non_nullable
          : lastModifiedDate as DateTime?,
      authorities: authorities == const $CopyWithPlaceholder()
          ? _value.authorities
          // ignore: cast_nullable_to_non_nullable
          : authorities as Set<String>?,
    );
  }
}

extension $AdminUserDTOCopyWith on AdminUserDTO {
  /// Returns a callable class that can be used as follows: `instanceOfAdminUserDTO.copyWith(...)` or like so:`instanceOfAdminUserDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserDTOCWProxy get copyWith => _$AdminUserDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserDTO _$AdminUserDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminUserDTO', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['login']);
      final val = AdminUserDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        login: $checkedConvert('login', (v) => v as String),
        firstName: $checkedConvert('firstName', (v) => v as String?),
        lastName: $checkedConvert('lastName', (v) => v as String?),
        email: $checkedConvert('email', (v) => v as String?),
        imageUrl: $checkedConvert('imageUrl', (v) => v as String?),
        activated: $checkedConvert('activated', (v) => v as bool?),
        langKey: $checkedConvert('langKey', (v) => v as String?),
        createdBy: $checkedConvert('createdBy', (v) => v as String?),
        createdDate: $checkedConvert(
          'createdDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        lastModifiedBy: $checkedConvert('lastModifiedBy', (v) => v as String?),
        lastModifiedDate: $checkedConvert(
          'lastModifiedDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        authorities: $checkedConvert(
          'authorities',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toSet(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminUserDTOToJson(AdminUserDTO instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'login': instance.login,
      'firstName': ?instance.firstName,
      'lastName': ?instance.lastName,
      'email': ?instance.email,
      'imageUrl': ?instance.imageUrl,
      'activated': ?instance.activated,
      'langKey': ?instance.langKey,
      'createdBy': ?instance.createdBy,
      'createdDate': ?instance.createdDate?.toIso8601String(),
      'lastModifiedBy': ?instance.lastModifiedBy,
      'lastModifiedDate': ?instance.lastModifiedDate?.toIso8601String(),
      'authorities': ?instance.authorities?.toList(),
    };
