package com.divisosoft.spotfix.service.dto;

import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class WardProposalDTOTest {

    @Test
    void dtoEqualsVerifier() throws Exception {
        TestUtil.equalsVerifier(WardProposalDTO.class);
        WardProposalDTO wardProposalDTO1 = new WardProposalDTO();
        wardProposalDTO1.setId(1L);
        WardProposalDTO wardProposalDTO2 = new WardProposalDTO();
        assertThat(wardProposalDTO1).isNotEqualTo(wardProposalDTO2);
        wardProposalDTO2.setId(wardProposalDTO1.getId());
        assertThat(wardProposalDTO1).isEqualTo(wardProposalDTO2);
        wardProposalDTO2.setId(2L);
        assertThat(wardProposalDTO1).isNotEqualTo(wardProposalDTO2);
        wardProposalDTO1.setId(null);
        assertThat(wardProposalDTO1).isNotEqualTo(wardProposalDTO2);
    }
}
