package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.WardProposalTestSamples.*;
import static com.divisosoft.spotfix.domain.WardTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class WardProposalTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(WardProposal.class);
        WardProposal wardProposal1 = getWardProposalSample1();
        WardProposal wardProposal2 = new WardProposal();
        assertThat(wardProposal1).isNotEqualTo(wardProposal2);

        wardProposal2.setId(wardProposal1.getId());
        assertThat(wardProposal1).isEqualTo(wardProposal2);

        wardProposal2 = getWardProposalSample2();
        assertThat(wardProposal1).isNotEqualTo(wardProposal2);
    }

    @Test
    void wardTest() {
        WardProposal wardProposal = getWardProposalRandomSampleGenerator();
        Ward wardBack = getWardRandomSampleGenerator();

        wardProposal.setWard(wardBack);
        assertThat(wardProposal.getWard()).isEqualTo(wardBack);

        wardProposal.ward(null);
        assertThat(wardProposal.getWard()).isNull();
    }
}
