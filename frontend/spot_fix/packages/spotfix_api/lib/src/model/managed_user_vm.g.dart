// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'managed_user_vm.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ManagedUserVMCWProxy {
  ManagedUserVM id(int? id);

  ManagedUserVM login(String login);

  ManagedUserVM firstName(String? firstName);

  ManagedUserVM lastName(String? lastName);

  ManagedUserVM email(String? email);

  ManagedUserVM imageUrl(String? imageUrl);

  ManagedUserVM activated(bool? activated);

  ManagedUserVM langKey(String? langKey);

  ManagedUserVM createdBy(String? createdBy);

  ManagedUserVM createdDate(DateTime? createdDate);

  ManagedUserVM lastModifiedBy(String? lastModifiedBy);

  ManagedUserVM lastModifiedDate(DateTime? lastModifiedDate);

  ManagedUserVM authorities(Set<String>? authorities);

  ManagedUserVM password(String? password);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ManagedUserVM(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ManagedUserVM(...).copyWith(id: 12, name: "My name")
  /// ````
  ManagedUserVM call({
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
    String? password,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfManagedUserVM.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfManagedUserVM.copyWith.fieldName(...)`
class _$ManagedUserVMCWProxyImpl implements _$ManagedUserVMCWProxy {
  const _$ManagedUserVMCWProxyImpl(this._value);

  final ManagedUserVM _value;

  @override
  ManagedUserVM id(int? id) => this(id: id);

  @override
  ManagedUserVM login(String login) => this(login: login);

  @override
  ManagedUserVM firstName(String? firstName) => this(firstName: firstName);

  @override
  ManagedUserVM lastName(String? lastName) => this(lastName: lastName);

  @override
  ManagedUserVM email(String? email) => this(email: email);

  @override
  ManagedUserVM imageUrl(String? imageUrl) => this(imageUrl: imageUrl);

  @override
  ManagedUserVM activated(bool? activated) => this(activated: activated);

  @override
  ManagedUserVM langKey(String? langKey) => this(langKey: langKey);

  @override
  ManagedUserVM createdBy(String? createdBy) => this(createdBy: createdBy);

  @override
  ManagedUserVM createdDate(DateTime? createdDate) =>
      this(createdDate: createdDate);

  @override
  ManagedUserVM lastModifiedBy(String? lastModifiedBy) =>
      this(lastModifiedBy: lastModifiedBy);

  @override
  ManagedUserVM lastModifiedDate(DateTime? lastModifiedDate) =>
      this(lastModifiedDate: lastModifiedDate);

  @override
  ManagedUserVM authorities(Set<String>? authorities) =>
      this(authorities: authorities);

  @override
  ManagedUserVM password(String? password) => this(password: password);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ManagedUserVM(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ManagedUserVM(...).copyWith(id: 12, name: "My name")
  /// ````
  ManagedUserVM call({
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
    Object? password = const $CopyWithPlaceholder(),
  }) {
    return ManagedUserVM(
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
      password: password == const $CopyWithPlaceholder()
          ? _value.password
          // ignore: cast_nullable_to_non_nullable
          : password as String?,
    );
  }
}

extension $ManagedUserVMCopyWith on ManagedUserVM {
  /// Returns a callable class that can be used as follows: `instanceOfManagedUserVM.copyWith(...)` or like so:`instanceOfManagedUserVM.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ManagedUserVMCWProxy get copyWith => _$ManagedUserVMCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ManagedUserVM _$ManagedUserVMFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ManagedUserVM', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['login']);
      final val = ManagedUserVM(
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
        password: $checkedConvert('password', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$ManagedUserVMToJson(ManagedUserVM instance) =>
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
      'password': ?instance.password,
    };
