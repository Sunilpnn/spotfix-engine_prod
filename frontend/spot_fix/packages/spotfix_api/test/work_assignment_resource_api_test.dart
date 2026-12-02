import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for WorkAssignmentResourceApi
void main() {
  final instance = SpotfixApi().getWorkAssignmentResourceApi();

  group(WorkAssignmentResourceApi, () {
    //Future<WorkAssignmentDTO> createWorkAssignment(WorkAssignmentDTO workAssignmentDTO) async
    test('test createWorkAssignment', () async {
      // TODO
    });

    //Future deleteWorkAssignment(int id) async
    test('test deleteWorkAssignment', () async {
      // TODO
    });

    //Future<List<WorkAssignmentDTO>> getAllWorkAssignments({ int page, int size, List<String> sort, bool eagerload }) async
    test('test getAllWorkAssignments', () async {
      // TODO
    });

    //Future<WorkAssignmentDTO> getWorkAssignment(int id) async
    test('test getWorkAssignment', () async {
      // TODO
    });

    //Future<WorkAssignmentDTO> partialUpdateWorkAssignment(int id, WorkAssignmentDTO workAssignmentDTO) async
    test('test partialUpdateWorkAssignment', () async {
      // TODO
    });

    //Future<WorkAssignmentDTO> updateWorkAssignment(int id, WorkAssignmentDTO workAssignmentDTO) async
    test('test updateWorkAssignment', () async {
      // TODO
    });

  });
}
