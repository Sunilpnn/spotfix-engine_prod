import 'package:test/test.dart';
import 'package:spotfix_api/spotfix_api.dart';


/// tests for BudgetLedgerResourceApi
void main() {
  final instance = SpotfixApi().getBudgetLedgerResourceApi();

  group(BudgetLedgerResourceApi, () {
    //Future<int> countBudgetLedgers({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String fundSourcePeriodEquals, String fundSourcePeriodNotEquals, bool fundSourcePeriodSpecified, List<String> fundSourcePeriodIn, List<String> fundSourcePeriodNotIn, String sanctionOrderNumberPeriodContains, String sanctionOrderNumberPeriodDoesNotContain, String sanctionOrderNumberPeriodEquals, String sanctionOrderNumberPeriodNotEquals, bool sanctionOrderNumberPeriodSpecified, List<String> sanctionOrderNumberPeriodIn, List<String> sanctionOrderNumberPeriodNotIn, num allocatedAmountPeriodGreaterThan, num allocatedAmountPeriodLessThan, num allocatedAmountPeriodGreaterThanOrEqual, num allocatedAmountPeriodLessThanOrEqual, num allocatedAmountPeriodEquals, num allocatedAmountPeriodNotEquals, bool allocatedAmountPeriodSpecified, List<num> allocatedAmountPeriodIn, List<num> allocatedAmountPeriodNotIn, num disbursedAmountPeriodGreaterThan, num disbursedAmountPeriodLessThan, num disbursedAmountPeriodGreaterThanOrEqual, num disbursedAmountPeriodLessThanOrEqual, num disbursedAmountPeriodEquals, num disbursedAmountPeriodNotEquals, bool disbursedAmountPeriodSpecified, List<num> disbursedAmountPeriodIn, List<num> disbursedAmountPeriodNotIn, DateTime transactionDatePeriodGreaterThan, DateTime transactionDatePeriodLessThan, DateTime transactionDatePeriodGreaterThanOrEqual, DateTime transactionDatePeriodLessThanOrEqual, DateTime transactionDatePeriodEquals, DateTime transactionDatePeriodNotEquals, bool transactionDatePeriodSpecified, List<DateTime> transactionDatePeriodIn, List<DateTime> transactionDatePeriodNotIn, String contractorNamePeriodContains, String contractorNamePeriodDoesNotContain, String contractorNamePeriodEquals, String contractorNamePeriodNotEquals, bool contractorNamePeriodSpecified, List<String> contractorNamePeriodIn, List<String> contractorNamePeriodNotIn, String contractorPanOrGstinPeriodContains, String contractorPanOrGstinPeriodDoesNotContain, String contractorPanOrGstinPeriodEquals, String contractorPanOrGstinPeriodNotEquals, bool contractorPanOrGstinPeriodSpecified, List<String> contractorPanOrGstinPeriodIn, List<String> contractorPanOrGstinPeriodNotIn, String invoiceUrlPeriodContains, String invoiceUrlPeriodDoesNotContain, String invoiceUrlPeriodEquals, String invoiceUrlPeriodNotEquals, bool invoiceUrlPeriodSpecified, List<String> invoiceUrlPeriodIn, List<String> invoiceUrlPeriodNotIn, int workPlanIdPeriodGreaterThan, int workPlanIdPeriodLessThan, int workPlanIdPeriodGreaterThanOrEqual, int workPlanIdPeriodLessThanOrEqual, int workPlanIdPeriodEquals, int workPlanIdPeriodNotEquals, bool workPlanIdPeriodSpecified, List<int> workPlanIdPeriodIn, List<int> workPlanIdPeriodNotIn, bool distinct }) async
    test('test countBudgetLedgers', () async {
      // TODO
    });

    //Future<BudgetLedgerDTO> createBudgetLedger(BudgetLedgerDTO budgetLedgerDTO) async
    test('test createBudgetLedger', () async {
      // TODO
    });

    //Future deleteBudgetLedger(int id) async
    test('test deleteBudgetLedger', () async {
      // TODO
    });

    //Future<List<BudgetLedgerDTO>> getAllBudgetLedgers({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, List<int> idPeriodIn, List<int> idPeriodNotIn, String fundSourcePeriodEquals, String fundSourcePeriodNotEquals, bool fundSourcePeriodSpecified, List<String> fundSourcePeriodIn, List<String> fundSourcePeriodNotIn, String sanctionOrderNumberPeriodContains, String sanctionOrderNumberPeriodDoesNotContain, String sanctionOrderNumberPeriodEquals, String sanctionOrderNumberPeriodNotEquals, bool sanctionOrderNumberPeriodSpecified, List<String> sanctionOrderNumberPeriodIn, List<String> sanctionOrderNumberPeriodNotIn, num allocatedAmountPeriodGreaterThan, num allocatedAmountPeriodLessThan, num allocatedAmountPeriodGreaterThanOrEqual, num allocatedAmountPeriodLessThanOrEqual, num allocatedAmountPeriodEquals, num allocatedAmountPeriodNotEquals, bool allocatedAmountPeriodSpecified, List<num> allocatedAmountPeriodIn, List<num> allocatedAmountPeriodNotIn, num disbursedAmountPeriodGreaterThan, num disbursedAmountPeriodLessThan, num disbursedAmountPeriodGreaterThanOrEqual, num disbursedAmountPeriodLessThanOrEqual, num disbursedAmountPeriodEquals, num disbursedAmountPeriodNotEquals, bool disbursedAmountPeriodSpecified, List<num> disbursedAmountPeriodIn, List<num> disbursedAmountPeriodNotIn, DateTime transactionDatePeriodGreaterThan, DateTime transactionDatePeriodLessThan, DateTime transactionDatePeriodGreaterThanOrEqual, DateTime transactionDatePeriodLessThanOrEqual, DateTime transactionDatePeriodEquals, DateTime transactionDatePeriodNotEquals, bool transactionDatePeriodSpecified, List<DateTime> transactionDatePeriodIn, List<DateTime> transactionDatePeriodNotIn, String contractorNamePeriodContains, String contractorNamePeriodDoesNotContain, String contractorNamePeriodEquals, String contractorNamePeriodNotEquals, bool contractorNamePeriodSpecified, List<String> contractorNamePeriodIn, List<String> contractorNamePeriodNotIn, String contractorPanOrGstinPeriodContains, String contractorPanOrGstinPeriodDoesNotContain, String contractorPanOrGstinPeriodEquals, String contractorPanOrGstinPeriodNotEquals, bool contractorPanOrGstinPeriodSpecified, List<String> contractorPanOrGstinPeriodIn, List<String> contractorPanOrGstinPeriodNotIn, String invoiceUrlPeriodContains, String invoiceUrlPeriodDoesNotContain, String invoiceUrlPeriodEquals, String invoiceUrlPeriodNotEquals, bool invoiceUrlPeriodSpecified, List<String> invoiceUrlPeriodIn, List<String> invoiceUrlPeriodNotIn, int workPlanIdPeriodGreaterThan, int workPlanIdPeriodLessThan, int workPlanIdPeriodGreaterThanOrEqual, int workPlanIdPeriodLessThanOrEqual, int workPlanIdPeriodEquals, int workPlanIdPeriodNotEquals, bool workPlanIdPeriodSpecified, List<int> workPlanIdPeriodIn, List<int> workPlanIdPeriodNotIn, bool distinct, int page, int size, List<String> sort }) async
    test('test getAllBudgetLedgers', () async {
      // TODO
    });

    //Future<BudgetLedgerDTO> getBudgetLedger(int id) async
    test('test getBudgetLedger', () async {
      // TODO
    });

    //Future<BudgetLedgerDTO> partialUpdateBudgetLedger(int id, BudgetLedgerDTO budgetLedgerDTO) async
    test('test partialUpdateBudgetLedger', () async {
      // TODO
    });

    //Future<BudgetLedgerDTO> updateBudgetLedger(int id, BudgetLedgerDTO budgetLedgerDTO) async
    test('test updateBudgetLedger', () async {
      // TODO
    });

  });
}
