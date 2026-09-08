package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.WardBudgetAllocationTestSamples.*;
import static com.divisosoft.spotfix.domain.WardTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class WardBudgetAllocationTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(WardBudgetAllocation.class);
        WardBudgetAllocation wardBudgetAllocation1 = getWardBudgetAllocationSample1();
        WardBudgetAllocation wardBudgetAllocation2 = new WardBudgetAllocation();
        assertThat(wardBudgetAllocation1).isNotEqualTo(wardBudgetAllocation2);

        wardBudgetAllocation2.setId(wardBudgetAllocation1.getId());
        assertThat(wardBudgetAllocation1).isEqualTo(wardBudgetAllocation2);

        wardBudgetAllocation2 = getWardBudgetAllocationSample2();
        assertThat(wardBudgetAllocation1).isNotEqualTo(wardBudgetAllocation2);
    }

    @Test
    void wardTest() {
        WardBudgetAllocation wardBudgetAllocation = getWardBudgetAllocationRandomSampleGenerator();
        Ward wardBack = getWardRandomSampleGenerator();

        wardBudgetAllocation.setWard(wardBack);
        assertThat(wardBudgetAllocation.getWard()).isEqualTo(wardBack);

        wardBudgetAllocation.ward(null);
        assertThat(wardBudgetAllocation.getWard()).isNull();
    }
}
