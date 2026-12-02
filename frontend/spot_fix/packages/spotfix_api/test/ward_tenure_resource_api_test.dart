import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for WardTenureResourceApi
void main() {
  final instance = SpotfixApi().getWardTenureResourceApi();

  group(WardTenureResourceApi, () {
    //Future<WardTenureDTO> createWardTenure(WardTenureDTO wardTenureDTO) async
    test('test createWardTenure', () async {
      // TODO
    });

    //Future deleteWardTenure(int id) async
    test('test deleteWardTenure', () async {
      // TODO
    });

    //Future<List<WardTenureDTO>> getAllWardTenures({ int page, int size, List<String> sort, bool eagerload }) async
    test('test getAllWardTenures', () async {
      // TODO
    });

    //Future<WardTenureDTO> getWardTenure(int id) async
    test('test getWardTenure', () async {
      // TODO
    });

    //Future<WardTenureDTO> partialUpdateWardTenure(int id, WardTenureDTO wardTenureDTO) async
    test('test partialUpdateWardTenure', () async {
      // TODO
    });

    //Future<WardTenureDTO> updateWardTenure(int id, WardTenureDTO wardTenureDTO) async
    test('test updateWardTenure', () async {
      // TODO
    });

  });
}
