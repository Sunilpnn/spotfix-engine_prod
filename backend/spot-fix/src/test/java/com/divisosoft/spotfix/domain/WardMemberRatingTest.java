package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.WardMemberRatingTestSamples.*;
import static com.divisosoft.spotfix.domain.WardTenureTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class WardMemberRatingTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(WardMemberRating.class);
        WardMemberRating wardMemberRating1 = getWardMemberRatingSample1();
        WardMemberRating wardMemberRating2 = new WardMemberRating();
        assertThat(wardMemberRating1).isNotEqualTo(wardMemberRating2);

        wardMemberRating2.setId(wardMemberRating1.getId());
        assertThat(wardMemberRating1).isEqualTo(wardMemberRating2);

        wardMemberRating2 = getWardMemberRatingSample2();
        assertThat(wardMemberRating1).isNotEqualTo(wardMemberRating2);
    }

    @Test
    void wardTenureTest() {
        WardMemberRating wardMemberRating = getWardMemberRatingRandomSampleGenerator();
        WardTenure wardTenureBack = getWardTenureRandomSampleGenerator();

        wardMemberRating.setWardTenure(wardTenureBack);
        assertThat(wardMemberRating.getWardTenure()).isEqualTo(wardTenureBack);

        wardMemberRating.wardTenure(null);
        assertThat(wardMemberRating.getWardTenure()).isNull();
    }
}
