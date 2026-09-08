package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.GramaPanchayatTestSamples.*;
import static com.divisosoft.spotfix.domain.WardTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class WardTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(Ward.class);
        Ward ward1 = getWardSample1();
        Ward ward2 = new Ward();
        assertThat(ward1).isNotEqualTo(ward2);

        ward2.setId(ward1.getId());
        assertThat(ward1).isEqualTo(ward2);

        ward2 = getWardSample2();
        assertThat(ward1).isNotEqualTo(ward2);
    }

    @Test
    void panchayatTest() {
        Ward ward = getWardRandomSampleGenerator();
        GramaPanchayat gramaPanchayatBack = getGramaPanchayatRandomSampleGenerator();

        ward.setPanchayat(gramaPanchayatBack);
        assertThat(ward.getPanchayat()).isEqualTo(gramaPanchayatBack);

        ward.panchayat(null);
        assertThat(ward.getPanchayat()).isNull();
    }
}
