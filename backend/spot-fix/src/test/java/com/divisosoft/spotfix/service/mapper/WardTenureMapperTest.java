package com.divisosoft.spotfix.service.mapper;

import static com.divisosoft.spotfix.domain.WardTenureAsserts.*;
import static com.divisosoft.spotfix.domain.WardTenureTestSamples.*;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class WardTenureMapperTest {

    private WardTenureMapper wardTenureMapper;

    @BeforeEach
    void setUp() {
        wardTenureMapper = new WardTenureMapperImpl();
    }

    @Test
    void shouldConvertToDtoAndBack() {
        var expected = getWardTenureSample1();
        var actual = wardTenureMapper.toEntity(wardTenureMapper.toDto(expected));
        assertWardTenureAllPropertiesEquals(expected, actual);
    }
}
