import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keeps the app's tokens in secure storage (Android Keystore / iOS Keychain).
///  - access token:  short-lived JWT, sent with every API call
///  - refresh token: long-lived, used only to get a new access token
class TokenStorage {
  static const String _accessKey = 'access_token';
  static const String _refreshKey = 'refresh_token';

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    if (accessToken.isEmpty || refreshToken.isEmpty) {
      throw ArgumentError('Both tokens are required.');
    }
    await _storage.write(
      key: _accessKey,
      value: accessToken,
    );

    await _storage.write(
      key: _refreshKey,
      value: refreshToken,
    );
  }

  Future<String?> readAccessToken() => _storage.read(key: _accessKey);

  Future<String?> readRefreshToken() => _storage.read(key: _refreshKey);

  /// True if there is no access token, or it has expired (or is about to).
  Future<bool> isAccessTokenExpired({
    Duration leeway = const Duration(seconds: 30),
  }) async {
    final token = await readAccessToken();
    if (token == null || token.isEmpty) return true;
    final expiry = _expiryOf(token);
    if (expiry == null) return true;
    return DateTime.now().toUtc().isAfter(expiry.subtract(leeway));
  }

  /// Deletes both tokens (logout, or when the server rejects them).
  Future<void> clear() async {
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
  }

  /// Reads the "exp" claim from the JWT locally. This only checks expiry;
  /// the signature can only be verified by the backend.
  static DateTime? _expiryOf(String jwt) {
    try {
      final parts = jwt.split('.');
      if (parts.length != 3) return null;
      final payload = utf8.decode(
          base64Url.decode(base64Url.normalize(parts[1])));
      final exp = (jsonDecode(payload) as Map<String, dynamic>)['exp'];
      if (exp is! num) return null;
      return DateTime.fromMillisecondsSinceEpoch(
          exp.toInt() * 1000, isUtc: true);
    } catch (_) {
      return null;
    }
  }
// lib/services/token_storage.dart

// ... your existing TokenStorage class ...
}
  class UserSession {
  static String? login;
  static String? imageUrl;
  static String? fullName;

  static void setUser({String? loginName, String? avatarUrl, String? name}) {
  login = loginName;
  imageUrl = avatarUrl;
  fullName = name;
  }

  static void clear() {
  login = null;
  imageUrl = null;
  fullName = null;
  }
  }


