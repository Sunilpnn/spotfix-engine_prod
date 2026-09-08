package com.divisosoft.spotfix.domain;

import java.util.Random;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

public class WardMemberRatingTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);
    private static final AtomicInteger intCount = new AtomicInteger(random.nextInt() + 2 * Short.MAX_VALUE);

    public static WardMemberRating getWardMemberRatingSample1() {
        return new WardMemberRating().id(1L).ratingScore(1).responsivenessScore(1).executionScore(1);
    }

    public static WardMemberRating getWardMemberRatingSample2() {
        return new WardMemberRating().id(2L).ratingScore(2).responsivenessScore(2).executionScore(2);
    }

    public static WardMemberRating getWardMemberRatingRandomSampleGenerator() {
        return new WardMemberRating()
            .id(longCount.incrementAndGet())
            .ratingScore(intCount.incrementAndGet())
            .responsivenessScore(intCount.incrementAndGet())
            .executionScore(intCount.incrementAndGet());
    }
}
