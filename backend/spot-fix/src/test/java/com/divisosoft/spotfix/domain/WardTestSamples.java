package com.divisosoft.spotfix.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

public class WardTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);
    private static final AtomicInteger intCount = new AtomicInteger(random.nextInt() + 2 * Short.MAX_VALUE);

    public static Ward getWardSample1() {
        return new Ward().id(1L).wardNumber(1).name("name1").delimitationYear(1).totalVoters(1);
    }

    public static Ward getWardSample2() {
        return new Ward().id(2L).wardNumber(2).name("name2").delimitationYear(2).totalVoters(2);
    }

    public static Ward getWardRandomSampleGenerator() {
        return new Ward()
            .id(longCount.incrementAndGet())
            .wardNumber(intCount.incrementAndGet())
            .name(UUID.randomUUID().toString())
            .delimitationYear(intCount.incrementAndGet())
            .totalVoters(intCount.incrementAndGet());
    }
}
