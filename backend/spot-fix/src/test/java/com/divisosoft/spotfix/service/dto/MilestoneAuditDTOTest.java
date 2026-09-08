package com.divisosoft.spotfix.service.dto;

import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class MilestoneAuditDTOTest {

    @Test
    void dtoEqualsVerifier() throws Exception {
        TestUtil.equalsVerifier(MilestoneAuditDTO.class);
        MilestoneAuditDTO milestoneAuditDTO1 = new MilestoneAuditDTO();
        milestoneAuditDTO1.setId(1L);
        MilestoneAuditDTO milestoneAuditDTO2 = new MilestoneAuditDTO();
        assertThat(milestoneAuditDTO1).isNotEqualTo(milestoneAuditDTO2);
        milestoneAuditDTO2.setId(milestoneAuditDTO1.getId());
        assertThat(milestoneAuditDTO1).isEqualTo(milestoneAuditDTO2);
        milestoneAuditDTO2.setId(2L);
        assertThat(milestoneAuditDTO1).isNotEqualTo(milestoneAuditDTO2);
        milestoneAuditDTO1.setId(null);
        assertThat(milestoneAuditDTO1).isNotEqualTo(milestoneAuditDTO2);
    }
}
