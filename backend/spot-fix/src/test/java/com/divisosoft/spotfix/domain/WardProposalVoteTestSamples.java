package com.divisosoft.spotfix.domain;

import java.util.Random;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

public class WardProposalVoteTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);
    private static final AtomicInteger intCount = new AtomicInteger(random.nextInt() + 2 * Short.MAX_VALUE);

    public static WardProposalVote getWardProposalVoteSample1() {
        return new WardProposalVote().id(1L).voteWeight(1);
    }

    public static WardProposalVote getWardProposalVoteSample2() {
        return new WardProposalVote().id(2L).voteWeight(2);
    }

    public static WardProposalVote getWardProposalVoteRandomSampleGenerator() {
        return new WardProposalVote().id(longCount.incrementAndGet()).voteWeight(intCount.incrementAndGet());
    }
}
