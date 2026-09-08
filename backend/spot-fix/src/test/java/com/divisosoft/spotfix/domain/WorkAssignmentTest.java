package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.WorkAssignmentTestSamples.*;
import static com.divisosoft.spotfix.domain.WorkPlanTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class WorkAssignmentTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(WorkAssignment.class);
        WorkAssignment workAssignment1 = getWorkAssignmentSample1();
        WorkAssignment workAssignment2 = new WorkAssignment();
        assertThat(workAssignment1).isNotEqualTo(workAssignment2);

        workAssignment2.setId(workAssignment1.getId());
        assertThat(workAssignment1).isEqualTo(workAssignment2);

        workAssignment2 = getWorkAssignmentSample2();
        assertThat(workAssignment1).isNotEqualTo(workAssignment2);
    }

    @Test
    void workPlanTest() {
        WorkAssignment workAssignment = getWorkAssignmentRandomSampleGenerator();
        WorkPlan workPlanBack = getWorkPlanRandomSampleGenerator();

        workAssignment.setWorkPlan(workPlanBack);
        assertThat(workAssignment.getWorkPlan()).isEqualTo(workPlanBack);

        workAssignment.workPlan(null);
        assertThat(workAssignment.getWorkPlan()).isNull();
    }
}
