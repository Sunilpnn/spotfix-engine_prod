import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for MilestoneAuditResourceApi
void main() {
  final instance = Openapi().getMilestoneAuditResourceApi();

  group(MilestoneAuditResourceApi, () {
    //Future<int> countMilestoneAudits({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String verifiedMilestonePeriodContains, String verifiedMilestonePeriodDoesNotContain, String verifiedMilestonePeriodEquals, String verifiedMilestonePeriodNotEquals, bool verifiedMilestonePeriodSpecified, BuiltList<String> verifiedMilestonePeriodIn, BuiltList<String> verifiedMilestonePeriodNotIn, bool isSatisfactoryPeriodEquals, bool isSatisfactoryPeriodNotEquals, bool isSatisfactoryPeriodSpecified, BuiltList<bool> isSatisfactoryPeriodIn, BuiltList<bool> isSatisfactoryPeriodNotIn, DateTime auditDatePeriodGreaterThan, DateTime auditDatePeriodLessThan, DateTime auditDatePeriodGreaterThanOrEqual, DateTime auditDatePeriodLessThanOrEqual, DateTime auditDatePeriodEquals, DateTime auditDatePeriodNotEquals, bool auditDatePeriodSpecified, BuiltList<DateTime> auditDatePeriodIn, BuiltList<DateTime> auditDatePeriodNotIn, double latitudePeriodGreaterThan, double latitudePeriodLessThan, double latitudePeriodGreaterThanOrEqual, double latitudePeriodLessThanOrEqual, double latitudePeriodEquals, double latitudePeriodNotEquals, bool latitudePeriodSpecified, BuiltList<double> latitudePeriodIn, BuiltList<double> latitudePeriodNotIn, double longitudePeriodGreaterThan, double longitudePeriodLessThan, double longitudePeriodGreaterThanOrEqual, double longitudePeriodLessThanOrEqual, double longitudePeriodEquals, double longitudePeriodNotEquals, bool longitudePeriodSpecified, BuiltList<double> longitudePeriodIn, BuiltList<double> longitudePeriodNotIn, int workPlanIdPeriodGreaterThan, int workPlanIdPeriodLessThan, int workPlanIdPeriodGreaterThanOrEqual, int workPlanIdPeriodLessThanOrEqual, int workPlanIdPeriodEquals, int workPlanIdPeriodNotEquals, bool workPlanIdPeriodSpecified, BuiltList<int> workPlanIdPeriodIn, BuiltList<int> workPlanIdPeriodNotIn, int auditorIdPeriodGreaterThan, int auditorIdPeriodLessThan, int auditorIdPeriodGreaterThanOrEqual, int auditorIdPeriodLessThanOrEqual, int auditorIdPeriodEquals, int auditorIdPeriodNotEquals, bool auditorIdPeriodSpecified, BuiltList<int> auditorIdPeriodIn, BuiltList<int> auditorIdPeriodNotIn, bool distinct }) async
    test('test countMilestoneAudits', () async {
      // TODO
    });

    //Future<MilestoneAuditDTO> createMilestoneAudit(MilestoneAuditDTO milestoneAuditDTO) async
    test('test createMilestoneAudit', () async {
      // TODO
    });

    //Future deleteMilestoneAudit(int id) async
    test('test deleteMilestoneAudit', () async {
      // TODO
    });

    //Future<BuiltList<MilestoneAuditDTO>> getAllMilestoneAudits({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String verifiedMilestonePeriodContains, String verifiedMilestonePeriodDoesNotContain, String verifiedMilestonePeriodEquals, String verifiedMilestonePeriodNotEquals, bool verifiedMilestonePeriodSpecified, BuiltList<String> verifiedMilestonePeriodIn, BuiltList<String> verifiedMilestonePeriodNotIn, bool isSatisfactoryPeriodEquals, bool isSatisfactoryPeriodNotEquals, bool isSatisfactoryPeriodSpecified, BuiltList<bool> isSatisfactoryPeriodIn, BuiltList<bool> isSatisfactoryPeriodNotIn, DateTime auditDatePeriodGreaterThan, DateTime auditDatePeriodLessThan, DateTime auditDatePeriodGreaterThanOrEqual, DateTime auditDatePeriodLessThanOrEqual, DateTime auditDatePeriodEquals, DateTime auditDatePeriodNotEquals, bool auditDatePeriodSpecified, BuiltList<DateTime> auditDatePeriodIn, BuiltList<DateTime> auditDatePeriodNotIn, double latitudePeriodGreaterThan, double latitudePeriodLessThan, double latitudePeriodGreaterThanOrEqual, double latitudePeriodLessThanOrEqual, double latitudePeriodEquals, double latitudePeriodNotEquals, bool latitudePeriodSpecified, BuiltList<double> latitudePeriodIn, BuiltList<double> latitudePeriodNotIn, double longitudePeriodGreaterThan, double longitudePeriodLessThan, double longitudePeriodGreaterThanOrEqual, double longitudePeriodLessThanOrEqual, double longitudePeriodEquals, double longitudePeriodNotEquals, bool longitudePeriodSpecified, BuiltList<double> longitudePeriodIn, BuiltList<double> longitudePeriodNotIn, int workPlanIdPeriodGreaterThan, int workPlanIdPeriodLessThan, int workPlanIdPeriodGreaterThanOrEqual, int workPlanIdPeriodLessThanOrEqual, int workPlanIdPeriodEquals, int workPlanIdPeriodNotEquals, bool workPlanIdPeriodSpecified, BuiltList<int> workPlanIdPeriodIn, BuiltList<int> workPlanIdPeriodNotIn, int auditorIdPeriodGreaterThan, int auditorIdPeriodLessThan, int auditorIdPeriodGreaterThanOrEqual, int auditorIdPeriodLessThanOrEqual, int auditorIdPeriodEquals, int auditorIdPeriodNotEquals, bool auditorIdPeriodSpecified, BuiltList<int> auditorIdPeriodIn, BuiltList<int> auditorIdPeriodNotIn, bool distinct, int page, int size, BuiltList<String> sort }) async
    test('test getAllMilestoneAudits', () async {
      // TODO
    });

    //Future<MilestoneAuditDTO> getMilestoneAudit(int id) async
    test('test getMilestoneAudit', () async {
      // TODO
    });

    //Future<MilestoneAuditDTO> partialUpdateMilestoneAudit(int id, MilestoneAuditDTO milestoneAuditDTO) async
    test('test partialUpdateMilestoneAudit', () async {
      // TODO
    });

    //Future<MilestoneAuditDTO> updateMilestoneAudit(int id, MilestoneAuditDTO milestoneAuditDTO) async
    test('test updateMilestoneAudit', () async {
      // TODO
    });

  });
}
