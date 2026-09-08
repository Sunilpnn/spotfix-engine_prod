package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.UserProfileTestSamples.*;
import static com.divisosoft.spotfix.domain.WardTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class UserProfileTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(UserProfile.class);
        UserProfile userProfile1 = getUserProfileSample1();
        UserProfile userProfile2 = new UserProfile();
        assertThat(userProfile1).isNotEqualTo(userProfile2);

        userProfile2.setId(userProfile1.getId());
        assertThat(userProfile1).isEqualTo(userProfile2);

        userProfile2 = getUserProfileSample2();
        assertThat(userProfile1).isNotEqualTo(userProfile2);
    }

    @Test
    void wardTest() {
        UserProfile userProfile = getUserProfileRandomSampleGenerator();
        Ward wardBack = getWardRandomSampleGenerator();

        userProfile.setWard(wardBack);
        assertThat(userProfile.getWard()).isEqualTo(wardBack);

        userProfile.ward(null);
        assertThat(userProfile.getWard()).isNull();
    }
}
