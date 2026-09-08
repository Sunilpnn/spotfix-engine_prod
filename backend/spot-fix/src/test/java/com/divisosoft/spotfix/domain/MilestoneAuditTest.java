package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.MilestoneAuditTestSamples.*;
import static com.divisosoft.spotfix.domain.WorkPlanTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class MilestoneAuditTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(MilestoneAudit.class);
        MilestoneAudit milestoneAudit1 = getMilestoneAuditSample1();
        MilestoneAudit milestoneAudit2 = new MilestoneAudit();
        assertThat(milestoneAudit1).isNotEqualTo(milestoneAudit2);

        milestoneAudit2.setId(milestoneAudit1.getId());
        assertThat(milestoneAudit1).isEqualTo(milestoneAudit2);

        milestoneAudit2 = getMilestoneAuditSample2();
        assertThat(milestoneAudit1).isNotEqualTo(milestoneAudit2);
    }

    @Test
    void workPlanTest() {
        MilestoneAudit milestoneAudit = getMilestoneAuditRandomSampleGenerator();
        WorkPlan workPlanBack = getWorkPlanRandomSampleGenerator();

        milestoneAudit.setWorkPlan(workPlanBack);
        assertThat(milestoneAudit.getWorkPlan()).isEqualTo(workPlanBack);

        milestoneAudit.workPlan(null);
        assertThat(milestoneAudit.getWorkPlan()).isNull();
    }
}
