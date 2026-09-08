package com.divisosoft.spotfix.service.mapper;

import static com.divisosoft.spotfix.domain.BudgetLedgerAsserts.*;
import static com.divisosoft.spotfix.domain.BudgetLedgerTestSamples.*;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class BudgetLedgerMapperTest {

    private BudgetLedgerMapper budgetLedgerMapper;

    @BeforeEach
    void setUp() {
        budgetLedgerMapper = new BudgetLedgerMapperImpl();
    }

    @Test
    void shouldConvertToDtoAndBack() {
        var expected = getBudgetLedgerSample1();
        var actual = budgetLedgerMapper.toEntity(budgetLedgerMapper.toDto(expected));
        assertBudgetLedgerAllPropertiesEquals(expected, actual);
    }
}
