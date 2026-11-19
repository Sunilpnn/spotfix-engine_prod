import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for BudgetLedgerResourceApi
void main() {
  final instance = Openapi().getBudgetLedgerResourceApi();

  group(BudgetLedgerResourceApi, () {
    //Future<int> countBudgetLedgers({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String fundSourcePeriodEquals, String fundSourcePeriodNotEquals, bool fundSourcePeriodSpecified, BuiltList<String> fundSourcePeriodIn, BuiltList<String> fundSourcePeriodNotIn, String sanctionOrderNumberPeriodContains, String sanctionOrderNumberPeriodDoesNotContain, String sanctionOrderNumberPeriodEquals, String sanctionOrderNumberPeriodNotEquals, bool sanctionOrderNumberPeriodSpecified, BuiltList<String> sanctionOrderNumberPeriodIn, BuiltList<String> sanctionOrderNumberPeriodNotIn, num allocatedAmountPeriodGreaterThan, num allocatedAmountPeriodLessThan, num allocatedAmountPeriodGreaterThanOrEqual, num allocatedAmountPeriodLessThanOrEqual, num allocatedAmountPeriodEquals, num allocatedAmountPeriodNotEquals, bool allocatedAmountPeriodSpecified, BuiltList<num> allocatedAmountPeriodIn, BuiltList<num> allocatedAmountPeriodNotIn, num disbursedAmountPeriodGreaterThan, num disbursedAmountPeriodLessThan, num disbursedAmountPeriodGreaterThanOrEqual, num disbursedAmountPeriodLessThanOrEqual, num disbursedAmountPeriodEquals, num disbursedAmountPeriodNotEquals, bool disbursedAmountPeriodSpecified, BuiltList<num> disbursedAmountPeriodIn, BuiltList<num> disbursedAmountPeriodNotIn, DateTime transactionDatePeriodGreaterThan, DateTime transactionDatePeriodLessThan, DateTime transactionDatePeriodGreaterThanOrEqual, DateTime transactionDatePeriodLessThanOrEqual, DateTime transactionDatePeriodEquals, DateTime transactionDatePeriodNotEquals, bool transactionDatePeriodSpecified, BuiltList<DateTime> transactionDatePeriodIn, BuiltList<DateTime> transactionDatePeriodNotIn, String contractorNamePeriodContains, String contractorNamePeriodDoesNotContain, String contractorNamePeriodEquals, String contractorNamePeriodNotEquals, bool contractorNamePeriodSpecified, BuiltList<String> contractorNamePeriodIn, BuiltList<String> contractorNamePeriodNotIn, String contractorPanOrGstinPeriodContains, String contractorPanOrGstinPeriodDoesNotContain, String contractorPanOrGstinPeriodEquals, String contractorPanOrGstinPeriodNotEquals, bool contractorPanOrGstinPeriodSpecified, BuiltList<String> contractorPanOrGstinPeriodIn, BuiltList<String> contractorPanOrGstinPeriodNotIn, String invoiceUrlPeriodContains, String invoiceUrlPeriodDoesNotContain, String invoiceUrlPeriodEquals, String invoiceUrlPeriodNotEquals, bool invoiceUrlPeriodSpecified, BuiltList<String> invoiceUrlPeriodIn, BuiltList<String> invoiceUrlPeriodNotIn, int workPlanIdPeriodGreaterThan, int workPlanIdPeriodLessThan, int workPlanIdPeriodGreaterThanOrEqual, int workPlanIdPeriodLessThanOrEqual, int workPlanIdPeriodEquals, int workPlanIdPeriodNotEquals, bool workPlanIdPeriodSpecified, BuiltList<int> workPlanIdPeriodIn, BuiltList<int> workPlanIdPeriodNotIn, bool distinct }) async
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

    //Future<BuiltList<BudgetLedgerDTO>> getAllBudgetLedgers({ int idPeriodGreaterThan, int idPeriodLessThan, int idPeriodGreaterThanOrEqual, int idPeriodLessThanOrEqual, int idPeriodEquals, int idPeriodNotEquals, bool idPeriodSpecified, BuiltList<int> idPeriodIn, BuiltList<int> idPeriodNotIn, String fundSourcePeriodEquals, String fundSourcePeriodNotEquals, bool fundSourcePeriodSpecified, BuiltList<String> fundSourcePeriodIn, BuiltList<String> fundSourcePeriodNotIn, String sanctionOrderNumberPeriodContains, String sanctionOrderNumberPeriodDoesNotContain, String sanctionOrderNumberPeriodEquals, String sanctionOrderNumberPeriodNotEquals, bool sanctionOrderNumberPeriodSpecified, BuiltList<String> sanctionOrderNumberPeriodIn, BuiltList<String> sanctionOrderNumberPeriodNotIn, num allocatedAmountPeriodGreaterThan, num allocatedAmountPeriodLessThan, num allocatedAmountPeriodGreaterThanOrEqual, num allocatedAmountPeriodLessThanOrEqual, num allocatedAmountPeriodEquals, num allocatedAmountPeriodNotEquals, bool allocatedAmountPeriodSpecified, BuiltList<num> allocatedAmountPeriodIn, BuiltList<num> allocatedAmountPeriodNotIn, num disbursedAmountPeriodGreaterThan, num disbursedAmountPeriodLessThan, num disbursedAmountPeriodGreaterThanOrEqual, num disbursedAmountPeriodLessThanOrEqual, num disbursedAmountPeriodEquals, num disbursedAmountPeriodNotEquals, bool disbursedAmountPeriodSpecified, BuiltList<num> disbursedAmountPeriodIn, BuiltList<num> disbursedAmountPeriodNotIn, DateTime transactionDatePeriodGreaterThan, DateTime transactionDatePeriodLessThan, DateTime transactionDatePeriodGreaterThanOrEqual, DateTime transactionDatePeriodLessThanOrEqual, DateTime transactionDatePeriodEquals, DateTime transactionDatePeriodNotEquals, bool transactionDatePeriodSpecified, BuiltList<DateTime> transactionDatePeriodIn, BuiltList<DateTime> transactionDatePeriodNotIn, String contractorNamePeriodContains, String contractorNamePeriodDoesNotContain, String contractorNamePeriodEquals, String contractorNamePeriodNotEquals, bool contractorNamePeriodSpecified, BuiltList<String> contractorNamePeriodIn, BuiltList<String> contractorNamePeriodNotIn, String contractorPanOrGstinPeriodContains, String contractorPanOrGstinPeriodDoesNotContain, String contractorPanOrGstinPeriodEquals, String contractorPanOrGstinPeriodNotEquals, bool contractorPanOrGstinPeriodSpecified, BuiltList<String> contractorPanOrGstinPeriodIn, BuiltList<String> contractorPanOrGstinPeriodNotIn, String invoiceUrlPeriodContains, String invoiceUrlPeriodDoesNotContain, String invoiceUrlPeriodEquals, String invoiceUrlPeriodNotEquals, bool invoiceUrlPeriodSpecified, BuiltList<String> invoiceUrlPeriodIn, BuiltList<String> invoiceUrlPeriodNotIn, int workPlanIdPeriodGreaterThan, int workPlanIdPeriodLessThan, int workPlanIdPeriodGreaterThanOrEqual, int workPlanIdPeriodLessThanOrEqual, int workPlanIdPeriodEquals, int workPlanIdPeriodNotEquals, bool workPlanIdPeriodSpecified, BuiltList<int> workPlanIdPeriodIn, BuiltList<int> workPlanIdPeriodNotIn, bool distinct, int page, int size, BuiltList<String> sort }) async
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
