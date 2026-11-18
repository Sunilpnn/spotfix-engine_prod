import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for PointTransactionResourceApi
void main() {
  final instance = Openapi().getPointTransactionResourceApi();

  group(PointTransactionResourceApi, () {
    //Future<PointTransactionDTO> createPointTransaction(PointTransactionDTO pointTransactionDTO) async
    test('test createPointTransaction', () async {
      // TODO
    });

    //Future deletePointTransaction(int id) async
    test('test deletePointTransaction', () async {
      // TODO
    });

    //Future<BuiltList<PointTransactionDTO>> getAllPointTransactions({ int page, int size, BuiltList<String> sort, bool eagerload }) async
    test('test getAllPointTransactions', () async {
      // TODO
    });

    //Future<PointTransactionDTO> getPointTransaction(int id) async
    test('test getPointTransaction', () async {
      // TODO
    });

    //Future<PointTransactionDTO> partialUpdatePointTransaction(int id, PointTransactionDTO pointTransactionDTO) async
    test('test partialUpdatePointTransaction', () async {
      // TODO
    });

    //Future<PointTransactionDTO> updatePointTransaction(int id, PointTransactionDTO pointTransactionDTO) async
    test('test updatePointTransaction', () async {
      // TODO
    });

  });
}
