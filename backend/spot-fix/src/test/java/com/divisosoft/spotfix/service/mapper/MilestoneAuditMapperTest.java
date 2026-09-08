package com.divisosoft.spotfix.service.mapper;

import static com.divisosoft.spotfix.domain.MilestoneAuditAsserts.*;
import static com.divisosoft.spotfix.domain.MilestoneAuditTestSamples.*;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class MilestoneAuditMapperTest {

    private MilestoneAuditMapper milestoneAuditMapper;

    @BeforeEach
    void setUp() {
        milestoneAuditMapper = new MilestoneAuditMapperImpl();
    }

    @Test
    void shouldConvertToDtoAndBack() {
        var expected = getMilestoneAuditSample1();
        var actual = milestoneAuditMapper.toEntity(milestoneAuditMapper.toDto(expected));
        assertMilestoneAuditAllPropertiesEquals(expected, actual);
    }
}
