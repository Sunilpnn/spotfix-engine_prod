package com.divisosoft.spotfix.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class BudgetLedgerTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    public static BudgetLedger getBudgetLedgerSample1() {
        return new BudgetLedger()
            .id(1L)
            .sanctionOrderNumber("sanctionOrderNumber1")
            .contractorName("contractorName1")
            .contractorPanOrGstin("contractorPanOrGstin1")
            .invoiceUrl("invoiceUrl1");
    }

    public static BudgetLedger getBudgetLedgerSample2() {
        return new BudgetLedger()
            .id(2L)
            .sanctionOrderNumber("sanctionOrderNumber2")
            .contractorName("contractorName2")
            .contractorPanOrGstin("contractorPanOrGstin2")
            .invoiceUrl("invoiceUrl2");
    }

    public static BudgetLedger getBudgetLedgerRandomSampleGenerator() {
        return new BudgetLedger()
            .id(longCount.incrementAndGet())
            .sanctionOrderNumber(UUID.randomUUID().toString())
            .contractorName(UUID.randomUUID().toString())
            .contractorPanOrGstin(UUID.randomUUID().toString())
            .invoiceUrl(UUID.randomUUID().toString());
    }
}
