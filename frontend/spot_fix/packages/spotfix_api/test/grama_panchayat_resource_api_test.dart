import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for GramaPanchayatResourceApi
void main() {
  final instance = SpotfixApi().getGramaPanchayatResourceApi();

  group(GramaPanchayatResourceApi, () {
    //Future<GramaPanchayatDTO> createGramaPanchayat(GramaPanchayatDTO gramaPanchayatDTO) async
    test('test createGramaPanchayat', () async {
      // TODO
    });

    //Future deleteGramaPanchayat(int id) async
    test('test deleteGramaPanchayat', () async {
      // TODO
    });

    //Future<List<GramaPanchayatDTO>> getAllGramaPanchayats({ int page, int size, List<String> sort }) async
    test('test getAllGramaPanchayats', () async {
      // TODO
    });

    //Future<GramaPanchayatDTO> getGramaPanchayat(int id) async
    test('test getGramaPanchayat', () async {
      // TODO
    });

    //Future<GramaPanchayatDTO> partialUpdateGramaPanchayat(int id, GramaPanchayatDTO gramaPanchayatDTO) async
    test('test partialUpdateGramaPanchayat', () async {
      // TODO
    });

    //Future<GramaPanchayatDTO> updateGramaPanchayat(int id, GramaPanchayatDTO gramaPanchayatDTO) async
    test('test updateGramaPanchayat', () async {
      // TODO
    });

  });
}
