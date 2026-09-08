package com.divisosoft.spotfix.domain;

import java.util.Random;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

public class PointTransactionTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);
    private static final AtomicInteger intCount = new AtomicInteger(random.nextInt() + 2 * Short.MAX_VALUE);

    public static PointTransaction getPointTransactionSample1() {
        return new PointTransaction().id(1L).points(1).referenceId(1L);
    }

    public static PointTransaction getPointTransactionSample2() {
        return new PointTransaction().id(2L).points(2).referenceId(2L);
    }

    public static PointTransaction getPointTransactionRandomSampleGenerator() {
        return new PointTransaction()
            .id(longCount.incrementAndGet())
            .points(intCount.incrementAndGet())
            .referenceId(longCount.incrementAndGet());
    }
}
