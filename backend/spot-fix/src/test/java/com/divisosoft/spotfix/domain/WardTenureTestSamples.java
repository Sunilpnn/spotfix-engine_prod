package com.divisosoft.spotfix.domain;

import java.util.Random;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

public class WardTenureTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);
    private static final AtomicInteger intCount = new AtomicInteger(random.nextInt() + 2 * Short.MAX_VALUE);

    public static WardTenure getWardTenureSample1() {
        return new WardTenure().id(1L).electionYear(1);
    }

    public static WardTenure getWardTenureSample2() {
        return new WardTenure().id(2L).electionYear(2);
    }

    public static WardTenure getWardTenureRandomSampleGenerator() {
        return new WardTenure().id(longCount.incrementAndGet()).electionYear(intCount.incrementAndGet());
    }
}
