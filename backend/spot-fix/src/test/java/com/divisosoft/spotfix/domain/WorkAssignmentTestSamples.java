package com.divisosoft.spotfix.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class WorkAssignmentTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    public static WorkAssignment getWorkAssignmentSample1() {
        return new WorkAssignment().id(1L).roleDescription("roleDescription1");
    }

    public static WorkAssignment getWorkAssignmentSample2() {
        return new WorkAssignment().id(2L).roleDescription("roleDescription2");
    }

    public static WorkAssignment getWorkAssignmentRandomSampleGenerator() {
        return new WorkAssignment().id(longCount.incrementAndGet()).roleDescription(UUID.randomUUID().toString());
    }
}
