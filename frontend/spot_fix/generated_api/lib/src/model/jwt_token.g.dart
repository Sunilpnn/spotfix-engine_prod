// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jwt_token.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$JWTToken extends JWTToken {
  @override
  final String? idToken;
  @override
  final String? refreshToken;

  factory _$JWTToken([void Function(JWTTokenBuilder)? updates]) =>
      (JWTTokenBuilder()..update(updates))._build();

  _$JWTToken._({this.idToken, this.refreshToken}) : super._();
  @override
  JWTToken rebuild(void Function(JWTTokenBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  JWTTokenBuilder toBuilder() => JWTTokenBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is JWTToken &&
        idToken == other.idToken &&
        refreshToken == other.refreshToken;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, idToken.hashCode);
    _$hash = $jc(_$hash, refreshToken.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'JWTToken')
          ..add('idToken', idToken)
          ..add('refreshToken', refreshToken))
        .toString();
  }
}

class JWTTokenBuilder implements Builder<JWTToken, JWTTokenBuilder> {
  _$JWTToken? _$v;

  String? _idToken;
  String? get idToken => _$this._idToken;
  set idToken(String? idToken) => _$this._idToken = idToken;

  String? _refreshToken;
  String? get refreshToken => _$this._refreshToken;
  set refreshToken(String? refreshToken) => _$this._refreshToken = refreshToken;

  JWTTokenBuilder() {
    JWTToken._defaults(this);
  }

  JWTTokenBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _idToken = $v.idToken;
      _refreshToken = $v.refreshToken;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(JWTToken other) {
    _$v = other as _$JWTToken;
  }

  @override
  void update(void Function(JWTTokenBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  JWTToken build() => _build();

  _$JWTToken _build() {
    final _$result = _$v ??
        _$JWTToken._(
          idToken: idToken,
          refreshToken: refreshToken,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
