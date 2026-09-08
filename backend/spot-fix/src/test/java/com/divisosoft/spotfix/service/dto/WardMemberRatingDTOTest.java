package com.divisosoft.spotfix.service.dto;

import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class WardMemberRatingDTOTest {

    @Test
    void dtoEqualsVerifier() throws Exception {
        TestUtil.equalsVerifier(WardMemberRatingDTO.class);
        WardMemberRatingDTO wardMemberRatingDTO1 = new WardMemberRatingDTO();
        wardMemberRatingDTO1.setId(1L);
        WardMemberRatingDTO wardMemberRatingDTO2 = new WardMemberRatingDTO();
        assertThat(wardMemberRatingDTO1).isNotEqualTo(wardMemberRatingDTO2);
        wardMemberRatingDTO2.setId(wardMemberRatingDTO1.getId());
        assertThat(wardMemberRatingDTO1).isEqualTo(wardMemberRatingDTO2);
        wardMemberRatingDTO2.setId(2L);
        assertThat(wardMemberRatingDTO1).isNotEqualTo(wardMemberRatingDTO2);
        wardMemberRatingDTO1.setId(null);
        assertThat(wardMemberRatingDTO1).isNotEqualTo(wardMemberRatingDTO2);
    }
}
