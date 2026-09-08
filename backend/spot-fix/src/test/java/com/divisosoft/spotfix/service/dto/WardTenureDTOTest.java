package com.divisosoft.spotfix.service.dto;

import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class WardTenureDTOTest {

    @Test
    void dtoEqualsVerifier() throws Exception {
        TestUtil.equalsVerifier(WardTenureDTO.class);
        WardTenureDTO wardTenureDTO1 = new WardTenureDTO();
        wardTenureDTO1.setId(1L);
        WardTenureDTO wardTenureDTO2 = new WardTenureDTO();
        assertThat(wardTenureDTO1).isNotEqualTo(wardTenureDTO2);
        wardTenureDTO2.setId(wardTenureDTO1.getId());
        assertThat(wardTenureDTO1).isEqualTo(wardTenureDTO2);
        wardTenureDTO2.setId(2L);
        assertThat(wardTenureDTO1).isNotEqualTo(wardTenureDTO2);
        wardTenureDTO1.setId(null);
        assertThat(wardTenureDTO1).isNotEqualTo(wardTenureDTO2);
    }
}
