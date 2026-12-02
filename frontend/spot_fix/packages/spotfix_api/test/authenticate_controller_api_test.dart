import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for AuthenticateControllerApi
void main() {
  final instance = SpotfixApi().getAuthenticateControllerApi();

  group(AuthenticateControllerApi, () {
    // Sign in with a Google ID token
    //
    //Future<JWTToken> authenticateWithGoogle(GoogleLoginVM googleLoginVM) async
    test('test authenticateWithGoogle', () async {
      // TODO
    });

    //Future<JWTToken> authorize(LoginVM loginVM) async
    test('test authorize', () async {
      // TODO
    });

    //Future isAuthenticated() async
    test('test isAuthenticated', () async {
      // TODO
    });

  });
}
