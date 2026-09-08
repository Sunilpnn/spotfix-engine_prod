package com.divisosoft.spotfix.service.mapper;

import static com.divisosoft.spotfix.domain.WardMemberRatingAsserts.*;
import static com.divisosoft.spotfix.domain.WardMemberRatingTestSamples.*;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class WardMemberRatingMapperTest {

    private WardMemberRatingMapper wardMemberRatingMapper;

    @BeforeEach
    void setUp() {
        wardMemberRatingMapper = new WardMemberRatingMapperImpl();
    }

    @Test
    void shouldConvertToDtoAndBack() {
        var expected = getWardMemberRatingSample1();
        var actual = wardMemberRatingMapper.toEntity(wardMemberRatingMapper.toDto(expected));
        assertWardMemberRatingAllPropertiesEquals(expected, actual);
    }
}
