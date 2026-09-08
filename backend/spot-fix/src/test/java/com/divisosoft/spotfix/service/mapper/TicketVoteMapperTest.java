package com.divisosoft.spotfix.service.mapper;

import static com.divisosoft.spotfix.domain.TicketVoteAsserts.*;
import static com.divisosoft.spotfix.domain.TicketVoteTestSamples.*;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class TicketVoteMapperTest {

    private TicketVoteMapper ticketVoteMapper;

    @BeforeEach
    void setUp() {
        ticketVoteMapper = new TicketVoteMapperImpl();
    }

    @Test
    void shouldConvertToDtoAndBack() {
        var expected = getTicketVoteSample1();
        var actual = ticketVoteMapper.toEntity(ticketVoteMapper.toDto(expected));
        assertTicketVoteAllPropertiesEquals(expected, actual);
    }
}
