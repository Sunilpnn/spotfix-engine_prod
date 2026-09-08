package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.CommentTestSamples.*;
import static com.divisosoft.spotfix.domain.TicketTestSamples.*;
import static com.divisosoft.spotfix.domain.WardProposalTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class CommentTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(Comment.class);
        Comment comment1 = getCommentSample1();
        Comment comment2 = new Comment();
        assertThat(comment1).isNotEqualTo(comment2);

        comment2.setId(comment1.getId());
        assertThat(comment1).isEqualTo(comment2);

        comment2 = getCommentSample2();
        assertThat(comment1).isNotEqualTo(comment2);
    }

    @Test
    void ticketTest() {
        Comment comment = getCommentRandomSampleGenerator();
        Ticket ticketBack = getTicketRandomSampleGenerator();

        comment.setTicket(ticketBack);
        assertThat(comment.getTicket()).isEqualTo(ticketBack);

        comment.ticket(null);
        assertThat(comment.getTicket()).isNull();
    }

    @Test
    void wardProposalTest() {
        Comment comment = getCommentRandomSampleGenerator();
        WardProposal wardProposalBack = getWardProposalRandomSampleGenerator();

        comment.setWardProposal(wardProposalBack);
        assertThat(comment.getWardProposal()).isEqualTo(wardProposalBack);

        comment.wardProposal(null);
        assertThat(comment.getWardProposal()).isNull();
    }
}
