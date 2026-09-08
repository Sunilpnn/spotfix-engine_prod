package com.divisosoft.spotfix.service.dto;

import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class WardProposalVoteDTOTest {

    @Test
    void dtoEqualsVerifier() throws Exception {
        TestUtil.equalsVerifier(WardProposalVoteDTO.class);
        WardProposalVoteDTO wardProposalVoteDTO1 = new WardProposalVoteDTO();
        wardProposalVoteDTO1.setId(1L);
        WardProposalVoteDTO wardProposalVoteDTO2 = new WardProposalVoteDTO();
        assertThat(wardProposalVoteDTO1).isNotEqualTo(wardProposalVoteDTO2);
        wardProposalVoteDTO2.setId(wardProposalVoteDTO1.getId());
        assertThat(wardProposalVoteDTO1).isEqualTo(wardProposalVoteDTO2);
        wardProposalVoteDTO2.setId(2L);
        assertThat(wardProposalVoteDTO1).isNotEqualTo(wardProposalVoteDTO2);
        wardProposalVoteDTO1.setId(null);
        assertThat(wardProposalVoteDTO1).isNotEqualTo(wardProposalVoteDTO2);
    }
}
