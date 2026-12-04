import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Stores our app JWT in the platform's secure storage
/// (Android Keystore / iOS Keychain).
class TokenStorage {
  static const String _key = 'app_jwt';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<void> save(String token) => _storage.write(key: _key, value: token);

  Future<String?> read() => _storage.read(key: _key);

  Future<void> clear() => _storage.delete(key: _key);
}