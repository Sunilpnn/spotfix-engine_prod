import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for WardProposalResourceApi
void main() {
  final instance = SpotfixApi().getWardProposalResourceApi();

  group(WardProposalResourceApi, () {
    //Future<int> countWardProposals({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String titlePeriodContains, String titlePeriodDoesNotContain, String titlePeriodEquals, String titlePeriodNotEquals, bool titlePeriodSpecified, List<String> titlePeriodIn, List<String> titlePeriodNotIn, String categoryPeriodEquals, String categoryPeriodNotEquals, bool categoryPeriodSpecified, List<String> categoryPeriodIn, List<String> categoryPeriodNotIn, num estimatedCostPeriodGreaterThan, num estimatedCostPeriodLessThan, num estimatedCostPeriodGreaterThanOrEqual, num estimatedCostPeriodLessThanOrEqual, num estimatedCostPeriodEquals, num estimatedCostPeriodNotEquals, bool estimatedCostPeriodSpecified, List<num> estimatedCostPeriodIn, List<num> estimatedCostPeriodNotIn, String statusPeriodEquals, String statusPeriodNotEquals, bool statusPeriodSpecified, List<String> statusPeriodIn, List<String> statusPeriodNotIn, bool wardSabhaEligiblePeriodEquals, bool wardSabhaEligiblePeriodNotEquals, bool wardSabhaEligiblePeriodSpecified, List<bool> wardSabhaEligiblePeriodIn, List<bool> wardSabhaEligiblePeriodNotIn, int supportCountPeriodGreaterThan, int supportCountPeriodLessThan, int supportCountPeriodGreaterThanOrEqual, int supportCountPeriodLessThanOrEqual, int supportCountPeriodEquals, int supportCountPeriodNotEquals, bool supportCountPeriodSpecified, List<int> supportCountPeriodIn, List<int> supportCountPeriodNotIn, DateTime createdDatePeriodGreaterThan, DateTime createdDatePeriodLessThan, DateTime createdDatePeriodGreaterThanOrEqual, DateTime createdDatePeriodLessThanOrEqual, DateTime createdDatePeriodEquals, DateTime createdDatePeriodNotEquals, bool createdDatePeriodSpecified, List<DateTime> createdDatePeriodIn, List<DateTime> createdDatePeriodNotIn, DateTime deadlinePeriodGreaterThan, DateTime deadlinePeriodLessThan, DateTime deadlinePeriodGreaterThanOrEqual, DateTime deadlinePeriodLessThanOrEqual, DateTime deadlinePeriodEquals, DateTime deadlinePeriodNotEquals, bool deadlinePeriodSpecified, List<DateTime> deadlinePeriodIn, List<DateTime> deadlinePeriodNotIn, int wardIdPeriodGreaterThan, int wardIdPeriodLessThan, int wardIdPeriodGreaterThanOrEqual, int wardIdPeriodLessThanOrEqual, int wardIdPeriodEquals, int wardIdPeriodNotEquals, bool wardIdPeriodSpecified, List<int> wardIdPeriodIn, List<int> wardIdPeriodNotIn, int proposerIdPeriodGreaterThan, int proposerIdPeriodLessThan, int proposerIdPeriodGreaterThanOrEqual, int proposerIdPeriodLessThanOrEqual, int proposerIdPeriodEquals, int proposerIdPeriodNotEquals, bool proposerIdPeriodSpecified, List<int> proposerIdPeriodIn, List<int> proposerIdPeriodNotIn, bool distinct }) async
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

    //Future<List<WardProposalDTO>> getAllWardProposals({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String titlePeriodContains, String titlePeriodDoesNotContain, String titlePeriodEquals, String titlePeriodNotEquals, bool titlePeriodSpecified, List<String> titlePeriodIn, List<String> titlePeriodNotIn, String categoryPeriodEquals, String categoryPeriodNotEquals, bool categoryPeriodSpecified, List<String> categoryPeriodIn, List<String> categoryPeriodNotIn, num estimatedCostPeriodGreaterThan, num estimatedCostPeriodLessThan, num estimatedCostPeriodGreaterThanOrEqual, num estimatedCostPeriodLessThanOrEqual, num estimatedCostPeriodEquals, num estimatedCostPeriodNotEquals, bool estimatedCostPeriodSpecified, List<num> estimatedCostPeriodIn, List<num> estimatedCostPeriodNotIn, String statusPeriodEquals, String statusPeriodNotEquals, bool statusPeriodSpecified, List<String> statusPeriodIn, List<String> statusPeriodNotIn, bool wardSabhaEligiblePeriodEquals, bool wardSabhaEligiblePeriodNotEquals, bool wardSabhaEligiblePeriodSpecified, List<bool> wardSabhaEligiblePeriodIn, List<bool> wardSabhaEligiblePeriodNotIn, int supportCountPeriodGreaterThan, int supportCountPeriodLessThan, int supportCountPeriodGreaterThanOrEqual, int supportCountPeriodLessThanOrEqual, int supportCountPeriodEquals, int supportCountPeriodNotEquals, bool supportCountPeriodSpecified, List<int> supportCountPeriodIn, List<int> supportCountPeriodNotIn, DateTime createdDatePeriodGreaterThan, DateTime createdDatePeriodLessThan, DateTime createdDatePeriodGreaterThanOrEqual, DateTime createdDatePeriodLessThanOrEqual, DateTime createdDatePeriodEquals, DateTime createdDatePeriodNotEquals, bool createdDatePeriodSpecified, List<DateTime> createdDatePeriodIn, List<DateTime> createdDatePeriodNotIn, DateTime deadlinePeriodGreaterThan, DateTime deadlinePeriodLessThan, DateTime deadlinePeriodGreaterThanOrEqual, DateTime deadlinePeriodLessThanOrEqual, DateTime deadlinePeriodEquals, DateTime deadlinePeriodNotEquals, bool deadlinePeriodSpecified, List<DateTime> deadlinePeriodIn, List<DateTime> deadlinePeriodNotIn, int wardIdPeriodGreaterThan, int wardIdPeriodLessThan, int wardIdPeriodGreaterThanOrEqual, int wardIdPeriodLessThanOrEqual, int wardIdPeriodEquals, int wardIdPeriodNotEquals, bool wardIdPeriodSpecified, List<int> wardIdPeriodIn, List<int> wardIdPeriodNotIn, int proposerIdPeriodGreaterThan, int proposerIdPeriodLessThan, int proposerIdPeriodGreaterThanOrEqual, int proposerIdPeriodLessThanOrEqual, int proposerIdPeriodEquals, int proposerIdPeriodNotEquals, bool proposerIdPeriodSpecified, List<int> proposerIdPeriodIn, List<int> proposerIdPeriodNotIn, bool distinct, int page, int size, List<String> sort }) async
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
