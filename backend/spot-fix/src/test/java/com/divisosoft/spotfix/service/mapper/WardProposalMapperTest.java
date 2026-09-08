package com.divisosoft.spotfix.service.mapper;

import static com.divisosoft.spotfix.domain.WardProposalAsserts.*;
import static com.divisosoft.spotfix.domain.WardProposalTestSamples.*;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class WardProposalMapperTest {

    private WardProposalMapper wardProposalMapper;

    @BeforeEach
    void setUp() {
        wardProposalMapper = new WardProposalMapperImpl();
    }

    @Test
    void shouldConvertToDtoAndBack() {
        var expected = getWardProposalSample1();
        var actual = wardProposalMapper.toEntity(wardProposalMapper.toDto(expected));
        assertWardProposalAllPropertiesEquals(expected, actual);
    }
}
