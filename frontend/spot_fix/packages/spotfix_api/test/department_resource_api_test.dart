import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for DepartmentResourceApi
void main() {
  final instance = SpotfixApi().getDepartmentResourceApi();

  group(DepartmentResourceApi, () {
    //Future<int> countDepartments({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String namePeriodContains, String namePeriodDoesNotContain, String namePeriodEquals, String namePeriodNotEquals, bool namePeriodSpecified, List<String> namePeriodIn, List<String> namePeriodNotIn, String contactEmailPeriodContains, String contactEmailPeriodDoesNotContain, String contactEmailPeriodEquals, String contactEmailPeriodNotEquals, bool contactEmailPeriodSpecified, List<String> contactEmailPeriodIn, List<String> contactEmailPeriodNotIn, String contactPhonePeriodContains, String contactPhonePeriodDoesNotContain, String contactPhonePeriodEquals, String contactPhonePeriodNotEquals, bool contactPhonePeriodSpecified, List<String> contactPhonePeriodIn, List<String> contactPhonePeriodNotIn, bool activePeriodEquals, bool activePeriodNotEquals, bool activePeriodSpecified, List<bool> activePeriodIn, List<bool> activePeriodNotIn, bool distinct }) async
    test('test countDepartments', () async {
      // TODO
    });

    //Future<DepartmentDTO> createDepartment(DepartmentDTO departmentDTO) async
    test('test createDepartment', () async {
      // TODO
    });

    //Future deleteDepartment(int id) async
    test('test deleteDepartment', () async {
      // TODO
    });

    //Future<List<DepartmentDTO>> getAllDepartments({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String namePeriodContains, String namePeriodDoesNotContain, String namePeriodEquals, String namePeriodNotEquals, bool namePeriodSpecified, List<String> namePeriodIn, List<String> namePeriodNotIn, String contactEmailPeriodContains, String contactEmailPeriodDoesNotContain, String contactEmailPeriodEquals, String contactEmailPeriodNotEquals, bool contactEmailPeriodSpecified, List<String> contactEmailPeriodIn, List<String> contactEmailPeriodNotIn, String contactPhonePeriodContains, String contactPhonePeriodDoesNotContain, String contactPhonePeriodEquals, String contactPhonePeriodNotEquals, bool contactPhonePeriodSpecified, List<String> contactPhonePeriodIn, List<String> contactPhonePeriodNotIn, bool activePeriodEquals, bool activePeriodNotEquals, bool activePeriodSpecified, List<bool> activePeriodIn, List<bool> activePeriodNotIn, bool distinct, int page, int size, List<String> sort }) async
    test('test getAllDepartments', () async {
      // TODO
    });

    //Future<DepartmentDTO> getDepartment(int id) async
    test('test getDepartment', () async {
      // TODO
    });

    //Future<DepartmentDTO> partialUpdateDepartment(int id, DepartmentDTO departmentDTO) async
    test('test partialUpdateDepartment', () async {
      // TODO
    });

    //Future<DepartmentDTO> updateDepartment(int id, DepartmentDTO departmentDTO) async
    test('test updateDepartment', () async {
      // TODO
    });

  });
}
