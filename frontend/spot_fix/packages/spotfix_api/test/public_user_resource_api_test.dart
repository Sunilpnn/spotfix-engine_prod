import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for PublicUserResourceApi
void main() {
  final instance = SpotfixApi().getPublicUserResourceApi();

  group(PublicUserResourceApi, () {
    //Future<List<UserDTO>> getAllPublicUsers({ int page, int size, List<String> sort }) async
    test('test getAllPublicUsers', () async {
      // TODO
    });

  });
}
