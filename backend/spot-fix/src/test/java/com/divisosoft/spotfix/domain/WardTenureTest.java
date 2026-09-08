package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.WardTenureTestSamples.*;
import static com.divisosoft.spotfix.domain.WardTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class WardTenureTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(WardTenure.class);
        WardTenure wardTenure1 = getWardTenureSample1();
        WardTenure wardTenure2 = new WardTenure();
        assertThat(wardTenure1).isNotEqualTo(wardTenure2);

        wardTenure2.setId(wardTenure1.getId());
        assertThat(wardTenure1).isEqualTo(wardTenure2);

        wardTenure2 = getWardTenureSample2();
        assertThat(wardTenure1).isNotEqualTo(wardTenure2);
    }

    @Test
    void wardTest() {
        WardTenure wardTenure = getWardTenureRandomSampleGenerator();
        Ward wardBack = getWardRandomSampleGenerator();

        wardTenure.setWard(wardBack);
        assertThat(wardTenure.getWard()).isEqualTo(wardBack);

        wardTenure.ward(null);
        assertThat(wardTenure.getWard()).isNull();
    }
}
