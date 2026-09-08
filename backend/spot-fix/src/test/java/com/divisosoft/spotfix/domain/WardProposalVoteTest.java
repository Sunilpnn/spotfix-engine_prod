package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.WardProposalTestSamples.*;
import static com.divisosoft.spotfix.domain.WardProposalVoteTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class WardProposalVoteTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(WardProposalVote.class);
        WardProposalVote wardProposalVote1 = getWardProposalVoteSample1();
        WardProposalVote wardProposalVote2 = new WardProposalVote();
        assertThat(wardProposalVote1).isNotEqualTo(wardProposalVote2);

        wardProposalVote2.setId(wardProposalVote1.getId());
        assertThat(wardProposalVote1).isEqualTo(wardProposalVote2);

        wardProposalVote2 = getWardProposalVoteSample2();
        assertThat(wardProposalVote1).isNotEqualTo(wardProposalVote2);
    }

    @Test
    void proposalTest() {
        WardProposalVote wardProposalVote = getWardProposalVoteRandomSampleGenerator();
        WardProposal wardProposalBack = getWardProposalRandomSampleGenerator();

        wardProposalVote.setProposal(wardProposalBack);
        assertThat(wardProposalVote.getProposal()).isEqualTo(wardProposalBack);

        wardProposalVote.proposal(null);
        assertThat(wardProposalVote.getProposal()).isNull();
    }
}
