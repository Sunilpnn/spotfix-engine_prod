package com.divisosoft.spotfix.service.mapper;

import static com.divisosoft.spotfix.domain.PointTransactionAsserts.*;
import static com.divisosoft.spotfix.domain.PointTransactionTestSamples.*;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class PointTransactionMapperTest {

    private PointTransactionMapper pointTransactionMapper;

    @BeforeEach
    void setUp() {
        pointTransactionMapper = new PointTransactionMapperImpl();
    }

    @Test
    void shouldConvertToDtoAndBack() {
        var expected = getPointTransactionSample1();
        var actual = pointTransactionMapper.toEntity(pointTransactionMapper.toDto(expected));
        assertPointTransactionAllPropertiesEquals(expected, actual);
    }
}
