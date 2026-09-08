package com.divisosoft.spotfix.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class GramaPanchayatTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    public static GramaPanchayat getGramaPanchayatSample1() {
        return new GramaPanchayat().id(1L).name("name1").lsgdCode("lsgdCode1").district("district1").block("block1");
    }

    public static GramaPanchayat getGramaPanchayatSample2() {
        return new GramaPanchayat().id(2L).name("name2").lsgdCode("lsgdCode2").district("district2").block("block2");
    }

    public static GramaPanchayat getGramaPanchayatRandomSampleGenerator() {
        return new GramaPanchayat()
            .id(longCount.incrementAndGet())
            .name(UUID.randomUUID().toString())
            .lsgdCode(UUID.randomUUID().toString())
            .district(UUID.randomUUID().toString())
            .block(UUID.randomUUID().toString());
    }
}
