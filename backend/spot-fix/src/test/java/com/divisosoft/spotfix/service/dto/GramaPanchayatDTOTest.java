package com.divisosoft.spotfix.service.dto;

import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class GramaPanchayatDTOTest {

    @Test
    void dtoEqualsVerifier() throws Exception {
        TestUtil.equalsVerifier(GramaPanchayatDTO.class);
        GramaPanchayatDTO gramaPanchayatDTO1 = new GramaPanchayatDTO();
        gramaPanchayatDTO1.setId(1L);
        GramaPanchayatDTO gramaPanchayatDTO2 = new GramaPanchayatDTO();
        assertThat(gramaPanchayatDTO1).isNotEqualTo(gramaPanchayatDTO2);
        gramaPanchayatDTO2.setId(gramaPanchayatDTO1.getId());
        assertThat(gramaPanchayatDTO1).isEqualTo(gramaPanchayatDTO2);
        gramaPanchayatDTO2.setId(2L);
        assertThat(gramaPanchayatDTO1).isNotEqualTo(gramaPanchayatDTO2);
        gramaPanchayatDTO1.setId(null);
        assertThat(gramaPanchayatDTO1).isNotEqualTo(gramaPanchayatDTO2);
    }
}
