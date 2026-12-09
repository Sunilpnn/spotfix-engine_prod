// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'google_login_vm.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GoogleLoginVM extends GoogleLoginVM {
  @override
  final String idToken;

  factory _$GoogleLoginVM([void Function(GoogleLoginVMBuilder)? updates]) =>
      (GoogleLoginVMBuilder()..update(updates))._build();

  _$GoogleLoginVM._({required this.idToken}) : super._();
  @override
  GoogleLoginVM rebuild(void Function(GoogleLoginVMBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GoogleLoginVMBuilder toBuilder() => GoogleLoginVMBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GoogleLoginVM && idToken == other.idToken;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, idToken.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GoogleLoginVM')
          ..add('idToken', idToken))
        .toString();
  }
}

class GoogleLoginVMBuilder
    implements Builder<GoogleLoginVM, GoogleLoginVMBuilder> {
  _$GoogleLoginVM? _$v;

  String? _idToken;
  String? get idToken => _$this._idToken;
  set idToken(String? idToken) => _$this._idToken = idToken;

  GoogleLoginVMBuilder() {
    GoogleLoginVM._defaults(this);
  }

  GoogleLoginVMBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _idToken = $v.idToken;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GoogleLoginVM other) {
    _$v = other as _$GoogleLoginVM;
  }

  @override
  void update(void Function(GoogleLoginVMBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GoogleLoginVM build() => _build();

  _$GoogleLoginVM _build() {
    final _$result = _$v ??
        _$GoogleLoginVM._(
          idToken: BuiltValueNullFieldError.checkNotNull(
              idToken, r'GoogleLoginVM', 'idToken'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
