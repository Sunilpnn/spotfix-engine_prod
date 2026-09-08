package com.divisosoft.spotfix.service.mapper;

import static com.divisosoft.spotfix.domain.WardProposalVoteAsserts.*;
import static com.divisosoft.spotfix.domain.WardProposalVoteTestSamples.*;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class WardProposalVoteMapperTest {

    private WardProposalVoteMapper wardProposalVoteMapper;

    @BeforeEach
    void setUp() {
        wardProposalVoteMapper = new WardProposalVoteMapperImpl();
    }

    @Test
    void shouldConvertToDtoAndBack() {
        var expected = getWardProposalVoteSample1();
        var actual = wardProposalVoteMapper.toEntity(wardProposalVoteMapper.toDto(expected));
        assertWardProposalVoteAllPropertiesEquals(expected, actual);
    }
}
