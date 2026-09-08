package com.divisosoft.spotfix.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

public class WardProposalTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);
    private static final AtomicInteger intCount = new AtomicInteger(random.nextInt() + 2 * Short.MAX_VALUE);

    public static WardProposal getWardProposalSample1() {
        return new WardProposal().id(1L).title("title1").supportCount(1);
    }

    public static WardProposal getWardProposalSample2() {
        return new WardProposal().id(2L).title("title2").supportCount(2);
    }

    public static WardProposal getWardProposalRandomSampleGenerator() {
        return new WardProposal()
            .id(longCount.incrementAndGet())
            .title(UUID.randomUUID().toString())
            .supportCount(intCount.incrementAndGet());
    }
}
