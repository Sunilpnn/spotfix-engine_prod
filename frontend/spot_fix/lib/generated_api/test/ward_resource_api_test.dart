import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for WardResourceApi
void main() {
  final instance = Openapi().getWardResourceApi();

  group(WardResourceApi, () {
    //Future<int> countWards({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, int wardNumberPeriodGreaterThan, int wardNumberPeriodLessThan, int wardNumberPeriodGreaterThanOrEqual, int wardNumberPeriodLessThanOrEqual, int wardNumberPeriodEquals, int wardNumberPeriodNotEquals, bool wardNumberPeriodSpecified, BuiltList<int> wardNumberPeriodIn, BuiltList<int> wardNumberPeriodNotIn, String namePeriodContains, String namePeriodDoesNotContain, String namePeriodEquals, String namePeriodNotEquals, bool namePeriodSpecified, BuiltList<String> namePeriodIn, BuiltList<String> namePeriodNotIn, int delimitationYearPeriodGreaterThan, int delimitationYearPeriodLessThan, int delimitationYearPeriodGreaterThanOrEqual, int delimitationYearPeriodLessThanOrEqual, int delimitationYearPeriodEquals, int delimitationYearPeriodNotEquals, bool delimitationYearPeriodSpecified, BuiltList<int> delimitationYearPeriodIn, BuiltList<int> delimitationYearPeriodNotIn, int totalVotersPeriodGreaterThan, int totalVotersPeriodLessThan, int totalVotersPeriodGreaterThanOrEqual, int totalVotersPeriodLessThanOrEqual, int totalVotersPeriodEquals, int totalVotersPeriodNotEquals, bool totalVotersPeriodSpecified, BuiltList<int> totalVotersPeriodIn, BuiltList<int> totalVotersPeriodNotIn, int panchayatIdPeriodGreaterThan, int panchayatIdPeriodLessThan, int panchayatIdPeriodGreaterThanOrEqual, int panchayatIdPeriodLessThanOrEqual, int panchayatIdPeriodEquals, int panchayatIdPeriodNotEquals, bool panchayatIdPeriodSpecified, BuiltList<int> panchayatIdPeriodIn, BuiltList<int> panchayatIdPeriodNotIn, bool distinct }) async
    test('test countWards', () async {
      // TODO
    });

    //Future<WardDTO> createWard(WardDTO wardDTO) async
    test('test createWard', () async {
      // TODO
    });

    //Future deleteWard(int id) async
    test('test deleteWard', () async {
      // TODO
    });

    //Future<BuiltList<WardDTO>> getAllWards({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, int wardNumberPeriodGreaterThan, int wardNumberPeriodLessThan, int wardNumberPeriodGreaterThanOrEqual, int wardNumberPeriodLessThanOrEqual, int wardNumberPeriodEquals, int wardNumberPeriodNotEquals, bool wardNumberPeriodSpecified, BuiltList<int> wardNumberPeriodIn, BuiltList<int> wardNumberPeriodNotIn, String namePeriodContains, String namePeriodDoesNotContain, String namePeriodEquals, String namePeriodNotEquals, bool namePeriodSpecified, BuiltList<String> namePeriodIn, BuiltList<String> namePeriodNotIn, int delimitationYearPeriodGreaterThan, int delimitationYearPeriodLessThan, int delimitationYearPeriodGreaterThanOrEqual, int delimitationYearPeriodLessThanOrEqual, int delimitationYearPeriodEquals, int delimitationYearPeriodNotEquals, bool delimitationYearPeriodSpecified, BuiltList<int> delimitationYearPeriodIn, BuiltList<int> delimitationYearPeriodNotIn, int totalVotersPeriodGreaterThan, int totalVotersPeriodLessThan, int totalVotersPeriodGreaterThanOrEqual, int totalVotersPeriodLessThanOrEqual, int totalVotersPeriodEquals, int totalVotersPeriodNotEquals, bool totalVotersPeriodSpecified, BuiltList<int> totalVotersPeriodIn, BuiltList<int> totalVotersPeriodNotIn, int panchayatIdPeriodGreaterThan, int panchayatIdPeriodLessThan, int panchayatIdPeriodGreaterThanOrEqual, int panchayatIdPeriodLessThanOrEqual, int panchayatIdPeriodEquals, int panchayatIdPeriodNotEquals, bool panchayatIdPeriodSpecified, BuiltList<int> panchayatIdPeriodIn, BuiltList<int> panchayatIdPeriodNotIn, bool distinct, int page, int size, BuiltList<String> sort }) async
    test('test getAllWards', () async {
      // TODO
    });

    //Future<WardDTO> getWard(int id) async
    test('test getWard', () async {
      // TODO
    });

    //Future<WardDTO> partialUpdateWard(int id, WardDTO wardDTO) async
    test('test partialUpdateWard', () async {
      // TODO
    });

    //Future<WardDTO> updateWard(int id, WardDTO wardDTO) async
    test('test updateWard', () async {
      // TODO
    });

  });
}
