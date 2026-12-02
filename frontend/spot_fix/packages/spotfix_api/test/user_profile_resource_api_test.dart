import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for UserProfileResourceApi
void main() {
  final instance = SpotfixApi().getUserProfileResourceApi();

  group(UserProfileResourceApi, () {
    //Future<UserProfileDTO> createUserProfile(UserProfileDTO userProfileDTO) async
    test('test createUserProfile', () async {
      // TODO
    });

    //Future deleteUserProfile(int id) async
    test('test deleteUserProfile', () async {
      // TODO
    });

    //Future<List<UserProfileDTO>> getAllUserProfiles({ int page, int size, List<String> sort, bool eagerload }) async
    test('test getAllUserProfiles', () async {
      // TODO
    });

    //Future<UserProfileDTO> getUserProfile(int id) async
    test('test getUserProfile', () async {
      // TODO
    });

    //Future<UserProfileDTO> partialUpdateUserProfile(int id, UserProfileDTO userProfileDTO) async
    test('test partialUpdateUserProfile', () async {
      // TODO
    });

    //Future<UserProfileDTO> updateUserProfile(int id, UserProfileDTO userProfileDTO) async
    test('test updateUserProfile', () async {
      // TODO
    });

  });
}
