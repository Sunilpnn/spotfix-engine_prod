package com.divisosoft.spotfix.service.criteria;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.Objects;
import java.util.function.BiFunction;
import java.util.function.Function;
import org.assertj.core.api.Condition;
import org.junit.jupiter.api.Test;

class BudgetLedgerCriteriaTest {

    @Test
    void newBudgetLedgerCriteriaHasAllFiltersNullTest() {
        var budgetLedgerCriteria = new BudgetLedgerCriteria();
        assertThat(budgetLedgerCriteria).is(criteriaFiltersAre(Objects::isNull));
    }

    @Test
    void budgetLedgerCriteriaFluentMethodsCreatesFiltersTest() {
        var budgetLedgerCriteria = new BudgetLedgerCriteria();

        setAllFilters(budgetLedgerCriteria);

        assertThat(budgetLedgerCriteria).is(criteriaFiltersAre(Objects::nonNull));
    }

    @Test
    void budgetLedgerCriteriaCopyCreatesNullFilterTest() {
        var budgetLedgerCriteria = new BudgetLedgerCriteria();
        var copy = budgetLedgerCriteria.copy();

        assertThat(budgetLedgerCriteria).satisfies(
            criteria ->
                assertThat(criteria).is(copyFiltersAre(copy, (a, b) -> a == null || a instanceof Boolean ? a == b : a != b && a.equals(b))),
            criteria -> assertThat(criteria).isEqualTo(copy),
            criteria -> assertThat(criteria).hasSameHashCodeAs(copy)
        );

        assertThat(copy).satisfies(
            criteria -> assertThat(criteria).is(criteriaFiltersAre(Objects::isNull)),
            criteria -> assertThat(criteria).isEqualTo(budgetLedgerCriteria)
        );
    }

    @Test
    void budgetLedgerCriteriaCopyDuplicatesEveryExistingFilterTest() {
        var budgetLedgerCriteria = new BudgetLedgerCriteria();
        setAllFilters(budgetLedgerCriteria);

        var copy = budgetLedgerCriteria.copy();

        assertThat(budgetLedgerCriteria).satisfies(
            criteria ->
                assertThat(criteria).is(copyFiltersAre(copy, (a, b) -> a == null || a instanceof Boolean ? a == b : a != b && a.equals(b))),
            criteria -> assertThat(criteria).isEqualTo(copy),
            criteria -> assertThat(criteria).hasSameHashCodeAs(copy)
        );

        assertThat(copy).satisfies(
            criteria -> assertThat(criteria).is(criteriaFiltersAre(Objects::nonNull)),
            criteria -> assertThat(criteria).isEqualTo(budgetLedgerCriteria)
        );
    }

    @Test
    void toStringVerifier() {
        var budgetLedgerCriteria = new BudgetLedgerCriteria();

        assertThat(budgetLedgerCriteria).hasToString("BudgetLedgerCriteria{}");
    }

    private static void setAllFilters(BudgetLedgerCriteria budgetLedgerCriteria) {
        budgetLedgerCriteria.id();
        budgetLedgerCriteria.fundSource();
        budgetLedgerCriteria.sanctionOrderNumber();
        budgetLedgerCriteria.allocatedAmount();
        budgetLedgerCriteria.disbursedAmount();
        budgetLedgerCriteria.transactionDate();
        budgetLedgerCriteria.contractorName();
        budgetLedgerCriteria.contractorPanOrGstin();
        budgetLedgerCriteria.invoiceUrl();
        budgetLedgerCriteria.workPlanId();
        budgetLedgerCriteria.distinct();
    }

    private static Condition<BudgetLedgerCriteria> criteriaFiltersAre(Function<Object, Boolean> condition) {
        return new Condition<>(
            criteria ->
                condition.apply(criteria.getId()) &&
                condition.apply(criteria.getFundSource()) &&
                condition.apply(criteria.getSanctionOrderNumber()) &&
                condition.apply(criteria.getAllocatedAmount()) &&
                condition.apply(criteria.getDisbursedAmount()) &&
                condition.apply(criteria.getTransactionDate()) &&
                condition.apply(criteria.getContractorName()) &&
                condition.apply(criteria.getContractorPanOrGstin()) &&
                condition.apply(criteria.getInvoiceUrl()) &&
                condition.apply(criteria.getWorkPlanId()) &&
                condition.apply(criteria.getDistinct()),
            "every filter matches"
        );
    }

    private static Condition<BudgetLedgerCriteria> copyFiltersAre(
        BudgetLedgerCriteria copy,
        BiFunction<Object, Object, Boolean> condition
    ) {
        return new Condition<>(
            criteria ->
                condition.apply(criteria.getId(), copy.getId()) &&
                condition.apply(criteria.getFundSource(), copy.getFundSource()) &&
                condition.apply(criteria.getSanctionOrderNumber(), copy.getSanctionOrderNumber()) &&
                condition.apply(criteria.getAllocatedAmount(), copy.getAllocatedAmount()) &&
                condition.apply(criteria.getDisbursedAmount(), copy.getDisbursedAmount()) &&
                condition.apply(criteria.getTransactionDate(), copy.getTransactionDate()) &&
                condition.apply(criteria.getContractorName(), copy.getContractorName()) &&
                condition.apply(criteria.getContractorPanOrGstin(), copy.getContractorPanOrGstin()) &&
                condition.apply(criteria.getInvoiceUrl(), copy.getInvoiceUrl()) &&
                condition.apply(criteria.getWorkPlanId(), copy.getWorkPlanId()) &&
                condition.apply(criteria.getDistinct(), copy.getDistinct()),
            "every filter matches"
        );
    }
}
