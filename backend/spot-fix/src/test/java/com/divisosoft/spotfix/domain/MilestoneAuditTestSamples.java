package com.divisosoft.spotfix.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class MilestoneAuditTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    public static MilestoneAudit getMilestoneAuditSample1() {
        return new MilestoneAudit().id(1L).verifiedMilestone("verifiedMilestone1");
    }

    public static MilestoneAudit getMilestoneAuditSample2() {
        return new MilestoneAudit().id(2L).verifiedMilestone("verifiedMilestone2");
    }

    public static MilestoneAudit getMilestoneAuditRandomSampleGenerator() {
        return new MilestoneAudit().id(longCount.incrementAndGet()).verifiedMilestone(UUID.randomUUID().toString());
    }
}
