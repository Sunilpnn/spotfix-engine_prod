package com.divisosoft.spotfix.service.mapper;

import static com.divisosoft.spotfix.domain.WardBudgetAllocationAsserts.*;
import static com.divisosoft.spotfix.domain.WardBudgetAllocationTestSamples.*;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class WardBudgetAllocationMapperTest {

    private WardBudgetAllocationMapper wardBudgetAllocationMapper;

    @BeforeEach
    void setUp() {
        wardBudgetAllocationMapper = new WardBudgetAllocationMapperImpl();
    }

    @Test
    void shouldConvertToDtoAndBack() {
        var expected = getWardBudgetAllocationSample1();
        var actual = wardBudgetAllocationMapper.toEntity(wardBudgetAllocationMapper.toDto(expected));
        assertWardBudgetAllocationAllPropertiesEquals(expected, actual);
    }
}
