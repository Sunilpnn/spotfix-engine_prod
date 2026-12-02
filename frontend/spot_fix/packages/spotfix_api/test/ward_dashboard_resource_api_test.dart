import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for WardDashboardResourceApi
void main() {
  final instance = SpotfixApi().getWardDashboardResourceApi();

  group(WardDashboardResourceApi, () {
    //Future<List<WardDashboardDTO>> getAllWardDashboard() async
    test('test getAllWardDashboard', () async {
      // TODO
    });

    //Future<WardDashboardDTO> getWardDashboardByWardId(int wardId) async
    test('test getWardDashboardByWardId', () async {
      // TODO
    });

  });
}
