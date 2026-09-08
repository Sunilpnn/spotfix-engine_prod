package com.divisosoft.spotfix.domain;

import java.util.Random;
import java.util.concurrent.atomic.AtomicLong;

public class ProxyDelegationTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    public static ProxyDelegation getProxyDelegationSample1() {
        return new ProxyDelegation().id(1L);
    }

    public static ProxyDelegation getProxyDelegationSample2() {
        return new ProxyDelegation().id(2L);
    }

    public static ProxyDelegation getProxyDelegationRandomSampleGenerator() {
        return new ProxyDelegation().id(longCount.incrementAndGet());
    }
}
