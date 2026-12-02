import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for UserResourceApi
void main() {
  final instance = SpotfixApi().getUserResourceApi();

  group(UserResourceApi, () {
    //Future<User> createUser(AdminUserDTO adminUserDTO) async
    test('test createUser', () async {
      // TODO
    });

    //Future deleteUser(String login) async
    test('test deleteUser', () async {
      // TODO
    });

    //Future<List<AdminUserDTO>> getAllUsers({ int page, int size, List<String> sort }) async
    test('test getAllUsers', () async {
      // TODO
    });

    //Future<AdminUserDTO> getUser(String login) async
    test('test getUser', () async {
      // TODO
    });

    //Future<AdminUserDTO> updateUser(String login, AdminUserDTO adminUserDTO) async
    test('test updateUser', () async {
      // TODO
    });

    //Future<AdminUserDTO> updateUser1(AdminUserDTO adminUserDTO) async
    test('test updateUser1', () async {
      // TODO
    });

  });
}
