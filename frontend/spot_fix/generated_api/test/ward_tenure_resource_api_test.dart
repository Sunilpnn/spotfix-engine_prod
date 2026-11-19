import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for WardTenureResourceApi
void main() {
  final instance = Openapi().getWardTenureResourceApi();

  group(WardTenureResourceApi, () {
    //Future<WardTenureDTO> createWardTenure(WardTenureDTO wardTenureDTO) async
    test('test createWardTenure', () async {
      // TODO
    });

    //Future deleteWardTenure(int id) async
    test('test deleteWardTenure', () async {
      // TODO
    });

    //Future<BuiltList<WardTenureDTO>> getAllWardTenures({ int page, int size, BuiltList<String> sort, bool eagerload }) async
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
