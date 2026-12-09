// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refresh_token_vm.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RefreshTokenVM extends RefreshTokenVM {
  @override
  final String refreshToken;

  factory _$RefreshTokenVM([void Function(RefreshTokenVMBuilder)? updates]) =>
      (RefreshTokenVMBuilder()..update(updates))._build();

  _$RefreshTokenVM._({required this.refreshToken}) : super._();
  @override
  RefreshTokenVM rebuild(void Function(RefreshTokenVMBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RefreshTokenVMBuilder toBuilder() => RefreshTokenVMBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RefreshTokenVM && refreshToken == other.refreshToken;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, refreshToken.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RefreshTokenVM')
          ..add('refreshToken', refreshToken))
        .toString();
  }
}

class RefreshTokenVMBuilder
    implements Builder<RefreshTokenVM, RefreshTokenVMBuilder> {
  _$RefreshTokenVM? _$v;

  String? _refreshToken;
  String? get refreshToken => _$this._refreshToken;
  set refreshToken(String? refreshToken) => _$this._refreshToken = refreshToken;

  RefreshTokenVMBuilder() {
    RefreshTokenVM._defaults(this);
  }

  RefreshTokenVMBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _refreshToken = $v.refreshToken;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RefreshTokenVM other) {
    _$v = other as _$RefreshTokenVM;
  }

  @override
  void update(void Function(RefreshTokenVMBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RefreshTokenVM build() => _build();

  _$RefreshTokenVM _build() {
    final _$result = _$v ??
        _$RefreshTokenVM._(
          refreshToken: BuiltValueNullFieldError.checkNotNull(
              refreshToken, r'RefreshTokenVM', 'refreshToken'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
