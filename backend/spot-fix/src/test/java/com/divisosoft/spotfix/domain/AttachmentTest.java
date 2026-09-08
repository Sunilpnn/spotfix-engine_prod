package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.AttachmentTestSamples.*;
import static com.divisosoft.spotfix.domain.MilestoneAuditTestSamples.*;
import static com.divisosoft.spotfix.domain.TicketTestSamples.*;
import static com.divisosoft.spotfix.domain.WardProposalTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class AttachmentTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(Attachment.class);
        Attachment attachment1 = getAttachmentSample1();
        Attachment attachment2 = new Attachment();
        assertThat(attachment1).isNotEqualTo(attachment2);

        attachment2.setId(attachment1.getId());
        assertThat(attachment1).isEqualTo(attachment2);

        attachment2 = getAttachmentSample2();
        assertThat(attachment1).isNotEqualTo(attachment2);
    }

    @Test
    void ticketTest() {
        Attachment attachment = getAttachmentRandomSampleGenerator();
        Ticket ticketBack = getTicketRandomSampleGenerator();

        attachment.setTicket(ticketBack);
        assertThat(attachment.getTicket()).isEqualTo(ticketBack);

        attachment.ticket(null);
        assertThat(attachment.getTicket()).isNull();
    }

    @Test
    void wardProposalTest() {
        Attachment attachment = getAttachmentRandomSampleGenerator();
        WardProposal wardProposalBack = getWardProposalRandomSampleGenerator();

        attachment.setWardProposal(wardProposalBack);
        assertThat(attachment.getWardProposal()).isEqualTo(wardProposalBack);

        attachment.wardProposal(null);
        assertThat(attachment.getWardProposal()).isNull();
    }

    @Test
    void milestoneAuditTest() {
        Attachment attachment = getAttachmentRandomSampleGenerator();
        MilestoneAudit milestoneAuditBack = getMilestoneAuditRandomSampleGenerator();

        attachment.setMilestoneAudit(milestoneAuditBack);
        assertThat(attachment.getMilestoneAudit()).isEqualTo(milestoneAuditBack);

        attachment.milestoneAudit(null);
        assertThat(attachment.getMilestoneAudit()).isNull();
    }
}
