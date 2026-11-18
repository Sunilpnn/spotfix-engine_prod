import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for WardProposalResourceApi
void main() {
  final instance = Openapi().getWardProposalResourceApi();

  group(WardProposalResourceApi, () {
    //Future<int> countWardProposals({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String titlePeriodContains, String titlePeriodDoesNotContain, String titlePeriodEquals, String titlePeriodNotEquals, bool titlePeriodSpecified, BuiltList<String> titlePeriodIn, BuiltList<String> titlePeriodNotIn, String categoryPeriodEquals, String categoryPeriodNotEquals, bool categoryPeriodSpecified, BuiltList<String> categoryPeriodIn, BuiltList<String> categoryPeriodNotIn, num estimatedCostPeriodGreaterThan, num estimatedCostPeriodLessThan, num estimatedCostPeriodGreaterThanOrEqual, num estimatedCostPeriodLessThanOrEqual, num estimatedCostPeriodEquals, num estimatedCostPeriodNotEquals, bool estimatedCostPeriodSpecified, BuiltList<num> estimatedCostPeriodIn, BuiltList<num> estimatedCostPeriodNotIn, String statusPeriodEquals, String statusPeriodNotEquals, bool statusPeriodSpecified, BuiltList<String> statusPeriodIn, BuiltList<String> statusPeriodNotIn, bool wardSabhaEligiblePeriodEquals, bool wardSabhaEligiblePeriodNotEquals, bool wardSabhaEligiblePeriodSpecified, BuiltList<bool> wardSabhaEligiblePeriodIn, BuiltList<bool> wardSabhaEligiblePeriodNotIn, int supportCountPeriodGreaterThan, int supportCountPeriodLessThan, int supportCountPeriodGreaterThanOrEqual, int supportCountPeriodLessThanOrEqual, int supportCountPeriodEquals, int supportCountPeriodNotEquals, bool supportCountPeriodSpecified, BuiltList<int> supportCountPeriodIn, BuiltList<int> supportCountPeriodNotIn, DateTime createdDatePeriodGreaterThan, DateTime createdDatePeriodLessThan, DateTime createdDatePeriodGreaterThanOrEqual, DateTime createdDatePeriodLessThanOrEqual, DateTime createdDatePeriodEquals, DateTime createdDatePeriodNotEquals, bool createdDatePeriodSpecified, BuiltList<DateTime> createdDatePeriodIn, BuiltList<DateTime> createdDatePeriodNotIn, DateTime deadlinePeriodGreaterThan, DateTime deadlinePeriodLessThan, DateTime deadlinePeriodGreaterThanOrEqual, DateTime deadlinePeriodLessThanOrEqual, DateTime deadlinePeriodEquals, DateTime deadlinePeriodNotEquals, bool deadlinePeriodSpecified, BuiltList<DateTime> deadlinePeriodIn, BuiltList<DateTime> deadlinePeriodNotIn, int wardIdPeriodGreaterThan, int wardIdPeriodLessThan, int wardIdPeriodGreaterThanOrEqual, int wardIdPeriodLessThanOrEqual, int wardIdPeriodEquals, int wardIdPeriodNotEquals, bool wardIdPeriodSpecified, BuiltList<int> wardIdPeriodIn, BuiltList<int> wardIdPeriodNotIn, int proposerIdPeriodGreaterThan, int proposerIdPeriodLessThan, int proposerIdPeriodGreaterThanOrEqual, int proposerIdPeriodLessThanOrEqual, int proposerIdPeriodEquals, int proposerIdPeriodNotEquals, bool proposerIdPeriodSpecified, BuiltList<int> proposerIdPeriodIn, BuiltList<int> proposerIdPeriodNotIn, bool distinct }) async
    test('test countWardProposals', () async {
      // TODO
    });

    //Future<WardProposalDTO> createWardProposal(WardProposalDTO wardProposalDTO) async
    test('test createWardProposal', () async {
      // TODO
    });

    //Future deleteWardProposal(int id) async
    test('test deleteWardProposal', () async {
      // TODO
    });

    //Future<BuiltList<WardProposalDTO>> getAllWardProposals({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String titlePeriodContains, String titlePeriodDoesNotContain, String titlePeriodEquals, String titlePeriodNotEquals, bool titlePeriodSpecified, BuiltList<String> titlePeriodIn, BuiltList<String> titlePeriodNotIn, String categoryPeriodEquals, String categoryPeriodNotEquals, bool categoryPeriodSpecified, BuiltList<String> categoryPeriodIn, BuiltList<String> categoryPeriodNotIn, num estimatedCostPeriodGreaterThan, num estimatedCostPeriodLessThan, num estimatedCostPeriodGreaterThanOrEqual, num estimatedCostPeriodLessThanOrEqual, num estimatedCostPeriodEquals, num estimatedCostPeriodNotEquals, bool estimatedCostPeriodSpecified, BuiltList<num> estimatedCostPeriodIn, BuiltList<num> estimatedCostPeriodNotIn, String statusPeriodEquals, String statusPeriodNotEquals, bool statusPeriodSpecified, BuiltList<String> statusPeriodIn, BuiltList<String> statusPeriodNotIn, bool wardSabhaEligiblePeriodEquals, bool wardSabhaEligiblePeriodNotEquals, bool wardSabhaEligiblePeriodSpecified, BuiltList<bool> wardSabhaEligiblePeriodIn, BuiltList<bool> wardSabhaEligiblePeriodNotIn, int supportCountPeriodGreaterThan, int supportCountPeriodLessThan, int supportCountPeriodGreaterThanOrEqual, int supportCountPeriodLessThanOrEqual, int supportCountPeriodEquals, int supportCountPeriodNotEquals, bool supportCountPeriodSpecified, BuiltList<int> supportCountPeriodIn, BuiltList<int> supportCountPeriodNotIn, DateTime createdDatePeriodGreaterThan, DateTime createdDatePeriodLessThan, DateTime createdDatePeriodGreaterThanOrEqual, DateTime createdDatePeriodLessThanOrEqual, DateTime createdDatePeriodEquals, DateTime createdDatePeriodNotEquals, bool createdDatePeriodSpecified, BuiltList<DateTime> createdDatePeriodIn, BuiltList<DateTime> createdDatePeriodNotIn, DateTime deadlinePeriodGreaterThan, DateTime deadlinePeriodLessThan, DateTime deadlinePeriodGreaterThanOrEqual, DateTime deadlinePeriodLessThanOrEqual, DateTime deadlinePeriodEquals, DateTime deadlinePeriodNotEquals, bool deadlinePeriodSpecified, BuiltList<DateTime> deadlinePeriodIn, BuiltList<DateTime> deadlinePeriodNotIn, int wardIdPeriodGreaterThan, int wardIdPeriodLessThan, int wardIdPeriodGreaterThanOrEqual, int wardIdPeriodLessThanOrEqual, int wardIdPeriodEquals, int wardIdPeriodNotEquals, bool wardIdPeriodSpecified, BuiltList<int> wardIdPeriodIn, BuiltList<int> wardIdPeriodNotIn, int proposerIdPeriodGreaterThan, int proposerIdPeriodLessThan, int proposerIdPeriodGreaterThanOrEqual, int proposerIdPeriodLessThanOrEqual, int proposerIdPeriodEquals, int proposerIdPeriodNotEquals, bool proposerIdPeriodSpecified, BuiltList<int> proposerIdPeriodIn, BuiltList<int> proposerIdPeriodNotIn, bool distinct, int page, int size, BuiltList<String> sort }) async
    test('test getAllWardProposals', () async {
      // TODO
    });

    //Future<WardProposalDTO> getWardProposal(int id) async
    test('test getWardProposal', () async {
      // TODO
    });

    //Future<WardProposalDTO> partialUpdateWardProposal(int id, WardProposalDTO wardProposalDTO) async
    test('test partialUpdateWardProposal', () async {
      // TODO
    });

    //Future<WardProposalDTO> updateWardProposal(int id, WardProposalDTO wardProposalDTO) async
    test('test updateWardProposal', () async {
      // TODO
    });

  });
}
