package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.BudgetLedgerTestSamples.*;
import static com.divisosoft.spotfix.domain.WorkPlanTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class BudgetLedgerTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(BudgetLedger.class);
        BudgetLedger budgetLedger1 = getBudgetLedgerSample1();
        BudgetLedger budgetLedger2 = new BudgetLedger();
        assertThat(budgetLedger1).isNotEqualTo(budgetLedger2);

        budgetLedger2.setId(budgetLedger1.getId());
        assertThat(budgetLedger1).isEqualTo(budgetLedger2);

        budgetLedger2 = getBudgetLedgerSample2();
        assertThat(budgetLedger1).isNotEqualTo(budgetLedger2);
    }

    @Test
    void workPlanTest() {
        BudgetLedger budgetLedger = getBudgetLedgerRandomSampleGenerator();
        WorkPlan workPlanBack = getWorkPlanRandomSampleGenerator();

        budgetLedger.setWorkPlan(workPlanBack);
        assertThat(budgetLedger.getWorkPlan()).isEqualTo(workPlanBack);

        budgetLedger.workPlan(null);
        assertThat(budgetLedger.getWorkPlan()).isNull();
    }
}
