package com.divisosoft.spotfix.service.dto;

import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class BudgetLedgerDTOTest {

    @Test
    void dtoEqualsVerifier() throws Exception {
        TestUtil.equalsVerifier(BudgetLedgerDTO.class);
        BudgetLedgerDTO budgetLedgerDTO1 = new BudgetLedgerDTO();
        budgetLedgerDTO1.setId(1L);
        BudgetLedgerDTO budgetLedgerDTO2 = new BudgetLedgerDTO();
        assertThat(budgetLedgerDTO1).isNotEqualTo(budgetLedgerDTO2);
        budgetLedgerDTO2.setId(budgetLedgerDTO1.getId());
        assertThat(budgetLedgerDTO1).isEqualTo(budgetLedgerDTO2);
        budgetLedgerDTO2.setId(2L);
        assertThat(budgetLedgerDTO1).isNotEqualTo(budgetLedgerDTO2);
        budgetLedgerDTO1.setId(null);
        assertThat(budgetLedgerDTO1).isNotEqualTo(budgetLedgerDTO2);
    }
}
