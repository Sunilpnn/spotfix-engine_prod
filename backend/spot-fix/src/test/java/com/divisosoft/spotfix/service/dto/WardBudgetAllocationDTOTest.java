package com.divisosoft.spotfix.service.dto;

import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class WardBudgetAllocationDTOTest {

    @Test
    void dtoEqualsVerifier() throws Exception {
        TestUtil.equalsVerifier(WardBudgetAllocationDTO.class);
        WardBudgetAllocationDTO wardBudgetAllocationDTO1 = new WardBudgetAllocationDTO();
        wardBudgetAllocationDTO1.setId(1L);
        WardBudgetAllocationDTO wardBudgetAllocationDTO2 = new WardBudgetAllocationDTO();
        assertThat(wardBudgetAllocationDTO1).isNotEqualTo(wardBudgetAllocationDTO2);
        wardBudgetAllocationDTO2.setId(wardBudgetAllocationDTO1.getId());
        assertThat(wardBudgetAllocationDTO1).isEqualTo(wardBudgetAllocationDTO2);
        wardBudgetAllocationDTO2.setId(2L);
        assertThat(wardBudgetAllocationDTO1).isNotEqualTo(wardBudgetAllocationDTO2);
        wardBudgetAllocationDTO1.setId(null);
        assertThat(wardBudgetAllocationDTO1).isNotEqualTo(wardBudgetAllocationDTO2);
    }
}
