package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.GramaPanchayatTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class GramaPanchayatTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(GramaPanchayat.class);
        GramaPanchayat gramaPanchayat1 = getGramaPanchayatSample1();
        GramaPanchayat gramaPanchayat2 = new GramaPanchayat();
        assertThat(gramaPanchayat1).isNotEqualTo(gramaPanchayat2);

        gramaPanchayat2.setId(gramaPanchayat1.getId());
        assertThat(gramaPanchayat1).isEqualTo(gramaPanchayat2);

        gramaPanchayat2 = getGramaPanchayatSample2();
        assertThat(gramaPanchayat1).isNotEqualTo(gramaPanchayat2);
    }
}
