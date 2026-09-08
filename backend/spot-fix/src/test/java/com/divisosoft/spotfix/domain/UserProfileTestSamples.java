package com.divisosoft.spotfix.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

public class UserProfileTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);
    private static final AtomicInteger intCount = new AtomicInteger(random.nextInt() + 2 * Short.MAX_VALUE);

    public static UserProfile getUserProfileSample1() {
        return new UserProfile().id(1L).phone("phone1").avatarUrl("avatarUrl1").totalPoints(1).voterIdNumber("voterIdNumber1");
    }

    public static UserProfile getUserProfileSample2() {
        return new UserProfile().id(2L).phone("phone2").avatarUrl("avatarUrl2").totalPoints(2).voterIdNumber("voterIdNumber2");
    }

    public static UserProfile getUserProfileRandomSampleGenerator() {
        return new UserProfile()
            .id(longCount.incrementAndGet())
            .phone(UUID.randomUUID().toString())
            .avatarUrl(UUID.randomUUID().toString())
            .totalPoints(intCount.incrementAndGet())
            .voterIdNumber(UUID.randomUUID().toString());
    }
}
