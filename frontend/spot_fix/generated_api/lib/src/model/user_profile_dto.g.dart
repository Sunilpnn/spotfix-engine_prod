// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const UserProfileDTOUserRoleEnum _$userProfileDTOUserRoleEnum_CITIZEN =
    const UserProfileDTOUserRoleEnum._('CITIZEN');
const UserProfileDTOUserRoleEnum _$userProfileDTOUserRoleEnum_WARD_MEMBER =
    const UserProfileDTOUserRoleEnum._('WARD_MEMBER');
const UserProfileDTOUserRoleEnum
    _$userProfileDTOUserRoleEnum_PANCHAYAT_SECRETARY =
    const UserProfileDTOUserRoleEnum._('PANCHAYAT_SECRETARY');
const UserProfileDTOUserRoleEnum _$userProfileDTOUserRoleEnum_ADMIN =
    const UserProfileDTOUserRoleEnum._('ADMIN');

UserProfileDTOUserRoleEnum _$userProfileDTOUserRoleEnumValueOf(String name) {
  switch (name) {
    case 'CITIZEN':
      return _$userProfileDTOUserRoleEnum_CITIZEN;
    case 'WARD_MEMBER':
      return _$userProfileDTOUserRoleEnum_WARD_MEMBER;
    case 'PANCHAYAT_SECRETARY':
      return _$userProfileDTOUserRoleEnum_PANCHAYAT_SECRETARY;
    case 'ADMIN':
      return _$userProfileDTOUserRoleEnum_ADMIN;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UserProfileDTOUserRoleEnum> _$userProfileDTOUserRoleEnumValues =
    BuiltSet<UserProfileDTOUserRoleEnum>(const <UserProfileDTOUserRoleEnum>[
  _$userProfileDTOUserRoleEnum_CITIZEN,
  _$userProfileDTOUserRoleEnum_WARD_MEMBER,
  _$userProfileDTOUserRoleEnum_PANCHAYAT_SECRETARY,
  _$userProfileDTOUserRoleEnum_ADMIN,
]);

Serializer<UserProfileDTOUserRoleEnum> _$userProfileDTOUserRoleEnumSerializer =
    _$UserProfileDTOUserRoleEnumSerializer();

class _$UserProfileDTOUserRoleEnumSerializer
    implements PrimitiveSerializer<UserProfileDTOUserRoleEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'CITIZEN': 'CITIZEN',
    'WARD_MEMBER': 'WARD_MEMBER',
    'PANCHAYAT_SECRETARY': 'PANCHAYAT_SECRETARY',
    'ADMIN': 'ADMIN',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'CITIZEN': 'CITIZEN',
    'WARD_MEMBER': 'WARD_MEMBER',
    'PANCHAYAT_SECRETARY': 'PANCHAYAT_SECRETARY',
    'ADMIN': 'ADMIN',
  };

  @override
  final Iterable<Type> types = const <Type>[UserProfileDTOUserRoleEnum];
  @override
  final String wireName = 'UserProfileDTOUserRoleEnum';

  @override
  Object serialize(Serializers serializers, UserProfileDTOUserRoleEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  UserProfileDTOUserRoleEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      UserProfileDTOUserRoleEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$UserProfileDTO extends UserProfileDTO {
  @override
  final int? id;
  @override
  final String? phone;
  @override
  final String? address;
  @override
  final String? avatarUrl;
  @override
  final String? bio;
  @override
  final UserProfileDTOUserRoleEnum userRole;
  @override
  final int totalPoints;
  @override
  final String? voterIdNumber;
  @override
  final bool isVerifiedResident;
  @override
  final UserDTO user;
  @override
  final WardDTO ward;

  factory _$UserProfileDTO([void Function(UserProfileDTOBuilder)? updates]) =>
      (UserProfileDTOBuilder()..update(updates))._build();

  _$UserProfileDTO._(
      {this.id,
      this.phone,
      this.address,
      this.avatarUrl,
      this.bio,
      required this.userRole,
      required this.totalPoints,
      this.voterIdNumber,
      required this.isVerifiedResident,
      required this.user,
      required this.ward})
      : super._();
  @override
  UserProfileDTO rebuild(void Function(UserProfileDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserProfileDTOBuilder toBuilder() => UserProfileDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserProfileDTO &&
        id == other.id &&
        phone == other.phone &&
        address == other.address &&
        avatarUrl == other.avatarUrl &&
        bio == other.bio &&
        userRole == other.userRole &&
        totalPoints == other.totalPoints &&
        voterIdNumber == other.voterIdNumber &&
        isVerifiedResident == other.isVerifiedResident &&
        user == other.user &&
        ward == other.ward;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, avatarUrl.hashCode);
    _$hash = $jc(_$hash, bio.hashCode);
    _$hash = $jc(_$hash, userRole.hashCode);
    _$hash = $jc(_$hash, totalPoints.hashCode);
    _$hash = $jc(_$hash, voterIdNumber.hashCode);
    _$hash = $jc(_$hash, isVerifiedResident.hashCode);
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jc(_$hash, ward.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserProfileDTO')
          ..add('id', id)
          ..add('phone', phone)
          ..add('address', address)
          ..add('avatarUrl', avatarUrl)
          ..add('bio', bio)
          ..add('userRole', userRole)
          ..add('totalPoints', totalPoints)
          ..add('voterIdNumber', voterIdNumber)
          ..add('isVerifiedResident', isVerifiedResident)
          ..add('user', user)
          ..add('ward', ward))
        .toString();
  }
}

class UserProfileDTOBuilder
    implements Builder<UserProfileDTO, UserProfileDTOBuilder> {
  _$UserProfileDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(String? phone) => _$this._phone = phone;

  String? _address;
  String? get address => _$this._address;
  set address(String? address) => _$this._address = address;

  String? _avatarUrl;
  String? get avatarUrl => _$this._avatarUrl;
  set avatarUrl(String? avatarUrl) => _$this._avatarUrl = avatarUrl;

  String? _bio;
  String? get bio => _$this._bio;
  set bio(String? bio) => _$this._bio = bio;

  UserProfileDTOUserRoleEnum? _userRole;
  UserProfileDTOUserRoleEnum? get userRole => _$this._userRole;
  set userRole(UserProfileDTOUserRoleEnum? userRole) =>
      _$this._userRole = userRole;

  int? _totalPoints;
  int? get totalPoints => _$this._totalPoints;
  set totalPoints(int? totalPoints) => _$this._totalPoints = totalPoints;

  String? _voterIdNumber;
  String? get voterIdNumber => _$this._voterIdNumber;
  set voterIdNumber(String? voterIdNumber) =>
      _$this._voterIdNumber = voterIdNumber;

  bool? _isVerifiedResident;
  bool? get isVerifiedResident => _$this._isVerifiedResident;
  set isVerifiedResident(bool? isVerifiedResident) =>
      _$this._isVerifiedResident = isVerifiedResident;

  UserDTOBuilder? _user;
  UserDTOBuilder get user => _$this._user ??= UserDTOBuilder();
  set user(UserDTOBuilder? user) => _$this._user = user;

  WardDTOBuilder? _ward;
  WardDTOBuilder get ward => _$this._ward ??= WardDTOBuilder();
  set ward(WardDTOBuilder? ward) => _$this._ward = ward;

  UserProfileDTOBuilder() {
    UserProfileDTO._defaults(this);
  }

  UserProfileDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _phone = $v.phone;
      _address = $v.address;
      _avatarUrl = $v.avatarUrl;
      _bio = $v.bio;
      _userRole = $v.userRole;
      _totalPoints = $v.totalPoints;
      _voterIdNumber = $v.voterIdNumber;
      _isVerifiedResident = $v.isVerifiedResident;
      _user = $v.user.toBuilder();
      _ward = $v.ward.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserProfileDTO other) {
    _$v = other as _$UserProfileDTO;
  }

  @override
  void update(void Function(UserProfileDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserProfileDTO build() => _build();

  _$UserProfileDTO _build() {
    _$UserProfileDTO _$result;
    try {
      _$result = _$v ??
          _$UserProfileDTO._(
            id: id,
            phone: phone,
            address: address,
            avatarUrl: avatarUrl,
            bio: bio,
            userRole: BuiltValueNullFieldError.checkNotNull(
                userRole, r'UserProfileDTO', 'userRole'),
            totalPoints: BuiltValueNullFieldError.checkNotNull(
                totalPoints, r'UserProfileDTO', 'totalPoints'),
            voterIdNumber: voterIdNumber,
            isVerifiedResident: BuiltValueNullFieldError.checkNotNull(
                isVerifiedResident, r'UserProfileDTO', 'isVerifiedResident'),
            user: user.build(),
            ward: ward.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'user';
        user.build();
        _$failedField = 'ward';
        ward.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'UserProfileDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
