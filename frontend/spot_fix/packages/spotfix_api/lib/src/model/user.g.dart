// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UserCWProxy {
  User createdBy(String? createdBy);

  User createdDate(DateTime? createdDate);

  User lastModifiedBy(String? lastModifiedBy);

  User lastModifiedDate(DateTime? lastModifiedDate);

  User id(int? id);

  User login(String login);

  User firstName(String? firstName);

  User lastName(String? lastName);

  User email(String? email);

  User activated(bool activated);

  User langKey(String? langKey);

  User imageUrl(String? imageUrl);

  User resetDate(DateTime? resetDate);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `User(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// User(...).copyWith(id: 12, name: "My name")
  /// ````
  User call({
    String? createdBy,
    DateTime? createdDate,
    String? lastModifiedBy,
    DateTime? lastModifiedDate,
    int? id,
    String login,
    String? firstName,
    String? lastName,
    String? email,
    bool activated,
    String? langKey,
    String? imageUrl,
    DateTime? resetDate,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfUser.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfUser.copyWith.fieldName(...)`
class _$UserCWProxyImpl implements _$UserCWProxy {
  const _$UserCWProxyImpl(this._value);

  final User _value;

  @override
  User createdBy(String? createdBy) => this(createdBy: createdBy);

  @override
  User createdDate(DateTime? createdDate) => this(createdDate: createdDate);

  @override
  User lastModifiedBy(String? lastModifiedBy) =>
      this(lastModifiedBy: lastModifiedBy);

  @override
  User lastModifiedDate(DateTime? lastModifiedDate) =>
      this(lastModifiedDate: lastModifiedDate);

  @override
  User id(int? id) => this(id: id);

  @override
  User login(String login) => this(login: login);

  @override
  User firstName(String? firstName) => this(firstName: firstName);

  @override
  User lastName(String? lastName) => this(lastName: lastName);

  @override
  User email(String? email) => this(email: email);

  @override
  User activated(bool activated) => this(activated: activated);

  @override
  User langKey(String? langKey) => this(langKey: langKey);

  @override
  User imageUrl(String? imageUrl) => this(imageUrl: imageUrl);

  @override
  User resetDate(DateTime? resetDate) => this(resetDate: resetDate);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `User(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// User(...).copyWith(id: 12, name: "My name")
  /// ````
  User call({
    Object? createdBy = const $CopyWithPlaceholder(),
    Object? createdDate = const $CopyWithPlaceholder(),
    Object? lastModifiedBy = const $CopyWithPlaceholder(),
    Object? lastModifiedDate = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? login = const $CopyWithPlaceholder(),
    Object? firstName = const $CopyWithPlaceholder(),
    Object? lastName = const $CopyWithPlaceholder(),
    Object? email = const $CopyWithPlaceholder(),
    Object? activated = const $CopyWithPlaceholder(),
    Object? langKey = const $CopyWithPlaceholder(),
    Object? imageUrl = const $CopyWithPlaceholder(),
    Object? resetDate = const $CopyWithPlaceholder(),
  }) {
    return User(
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
      activated: activated == const $CopyWithPlaceholder()
          ? _value.activated
          // ignore: cast_nullable_to_non_nullable
          : activated as bool,
      langKey: langKey == const $CopyWithPlaceholder()
          ? _value.langKey
          // ignore: cast_nullable_to_non_nullable
          : langKey as String?,
      imageUrl: imageUrl == const $CopyWithPlaceholder()
          ? _value.imageUrl
          // ignore: cast_nullable_to_non_nullable
          : imageUrl as String?,
      resetDate: resetDate == const $CopyWithPlaceholder()
          ? _value.resetDate
          // ignore: cast_nullable_to_non_nullable
          : resetDate as DateTime?,
    );
  }
}

extension $UserCopyWith on User {
  /// Returns a callable class that can be used as follows: `instanceOfUser.copyWith(...)` or like so:`instanceOfUser.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UserCWProxy get copyWith => _$UserCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) =>
    $checkedCreate('User', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['login', 'activated']);
      final val = User(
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
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        login: $checkedConvert('login', (v) => v as String),
        firstName: $checkedConvert('firstName', (v) => v as String?),
        lastName: $checkedConvert('lastName', (v) => v as String?),
        email: $checkedConvert('email', (v) => v as String?),
        activated: $checkedConvert('activated', (v) => v as bool),
        langKey: $checkedConvert('langKey', (v) => v as String?),
        imageUrl: $checkedConvert('imageUrl', (v) => v as String?),
        resetDate: $checkedConvert(
          'resetDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'createdBy': ?instance.createdBy,
  'createdDate': ?instance.createdDate?.toIso8601String(),
  'lastModifiedBy': ?instance.lastModifiedBy,
  'lastModifiedDate': ?instance.lastModifiedDate?.toIso8601String(),
  'id': ?instance.id,
  'login': instance.login,
  'firstName': ?instance.firstName,
  'lastName': ?instance.lastName,
  'email': ?instance.email,
  'activated': instance.activated,
  'langKey': ?instance.langKey,
  'imageUrl': ?instance.imageUrl,
  'resetDate': ?instance.resetDate?.toIso8601String(),
};
