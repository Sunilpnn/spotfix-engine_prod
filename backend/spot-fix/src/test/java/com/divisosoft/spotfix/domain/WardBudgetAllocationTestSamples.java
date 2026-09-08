package com.divisosoft.spotfix.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class WardBudgetAllocationTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    public static WardBudgetAllocation getWardBudgetAllocationSample1() {
        return new WardBudgetAllocation().id(1L).financialYear("financialYear1").schemeName("schemeName1");
    }

    public static WardBudgetAllocation getWardBudgetAllocationSample2() {
        return new WardBudgetAllocation().id(2L).financialYear("financialYear2").schemeName("schemeName2");
    }

    public static WardBudgetAllocation getWardBudgetAllocationRandomSampleGenerator() {
        return new WardBudgetAllocation()
            .id(longCount.incrementAndGet())
            .financialYear(UUID.randomUUID().toString())
            .schemeName(UUID.randomUUID().toString());
    }
}
