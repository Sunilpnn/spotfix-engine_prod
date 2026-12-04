import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  /// Web client ID, passed at build time with --dart-define.
  static const String _clientId = String.fromEnvironment('GOOGLE_CLIENT_ID');

  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    if (_clientId.isEmpty) {
      throw StateError('GOOGLE_CLIENT_ID is not set (use --dart-define).');
    }
    if (kIsWeb) {
      await _googleSignIn.initialize(clientId: _clientId);
    } else {
      await _googleSignIn.initialize(serverClientId: _clientId);
    }
    _initialized = true;
  }

  /// Android/iOS: opens the account picker and returns the ID token.
  /// Returns null if the user cancels.
  Future<String?> getIdToken() async {
    try {
      final account = await _googleSignIn.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null || idToken.isEmpty) {
        throw StateError('Google did not return an ID token.');
      }
      return idToken;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return null;
      debugPrint('Google Sign-In error: ${e.code}');
      rethrow;
    }
  }

  /// Web: emits the ID token each time the user signs in with the Google button.
  Stream<String> get idTokenEvents async* {
    await for (final event in _googleSignIn.authenticationEvents) {
      if (event is GoogleSignInAuthenticationEventSignIn) {
        final token = event.user.authentication.idToken;
        if (token != null && token.isNotEmpty) yield token;
      }
    }
  }

  Future<void> signOut() => _googleSignIn.signOut();
}