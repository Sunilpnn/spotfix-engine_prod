package com.divisosoft.spotfix.service.mapper;

import static com.divisosoft.spotfix.domain.GramaPanchayatAsserts.*;
import static com.divisosoft.spotfix.domain.GramaPanchayatTestSamples.*;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class GramaPanchayatMapperTest {

    private GramaPanchayatMapper gramaPanchayatMapper;

    @BeforeEach
    void setUp() {
        gramaPanchayatMapper = new GramaPanchayatMapperImpl();
    }

    @Test
    void shouldConvertToDtoAndBack() {
        var expected = getGramaPanchayatSample1();
        var actual = gramaPanchayatMapper.toEntity(gramaPanchayatMapper.toDto(expected));
        assertGramaPanchayatAllPropertiesEquals(expected, actual);
    }
}
