import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for DepartmentResourceApi
void main() {
  final instance = Openapi().getDepartmentResourceApi();

  group(DepartmentResourceApi, () {
    //Future<int> countDepartments({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String namePeriodContains, String namePeriodDoesNotContain, String namePeriodEquals, String namePeriodNotEquals, bool namePeriodSpecified, BuiltList<String> namePeriodIn, BuiltList<String> namePeriodNotIn, String contactEmailPeriodContains, String contactEmailPeriodDoesNotContain, String contactEmailPeriodEquals, String contactEmailPeriodNotEquals, bool contactEmailPeriodSpecified, BuiltList<String> contactEmailPeriodIn, BuiltList<String> contactEmailPeriodNotIn, String contactPhonePeriodContains, String contactPhonePeriodDoesNotContain, String contactPhonePeriodEquals, String contactPhonePeriodNotEquals, bool contactPhonePeriodSpecified, BuiltList<String> contactPhonePeriodIn, BuiltList<String> contactPhonePeriodNotIn, bool activePeriodEquals, bool activePeriodNotEquals, bool activePeriodSpecified, BuiltList<bool> activePeriodIn, BuiltList<bool> activePeriodNotIn, bool distinct }) async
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

    //Future<BuiltList<DepartmentDTO>> getAllDepartments({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String namePeriodContains, String namePeriodDoesNotContain, String namePeriodEquals, String namePeriodNotEquals, bool namePeriodSpecified, BuiltList<String> namePeriodIn, BuiltList<String> namePeriodNotIn, String contactEmailPeriodContains, String contactEmailPeriodDoesNotContain, String contactEmailPeriodEquals, String contactEmailPeriodNotEquals, bool contactEmailPeriodSpecified, BuiltList<String> contactEmailPeriodIn, BuiltList<String> contactEmailPeriodNotIn, String contactPhonePeriodContains, String contactPhonePeriodDoesNotContain, String contactPhonePeriodEquals, String contactPhonePeriodNotEquals, bool contactPhonePeriodSpecified, BuiltList<String> contactPhonePeriodIn, BuiltList<String> contactPhonePeriodNotIn, bool activePeriodEquals, bool activePeriodNotEquals, bool activePeriodSpecified, BuiltList<bool> activePeriodIn, BuiltList<bool> activePeriodNotIn, bool distinct, int page, int size, BuiltList<String> sort }) async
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
