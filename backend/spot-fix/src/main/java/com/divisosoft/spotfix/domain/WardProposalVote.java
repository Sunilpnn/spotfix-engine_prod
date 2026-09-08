package com.divisosoft.spotfix.domain;

import com.divisosoft.spotfix.domain.enumeration.VoteType;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serial;
import java.io.Serializable;
import java.time.Instant;

/**
 * A WardProposalVote.
 */
@Entity
@Table(name = "ward_proposal_vote")
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WardProposalVote implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Enumerated(EnumType.STRING)
    @Column(name = "vote_type", nullable = false)
    private VoteType voteType;

    @NotNull
    @Min(value = 1)
    @Column(name = "vote_weight", nullable = false)
    private Integer voteWeight;

    @NotNull
    @Column(name = "voted_date", nullable = false)
    private Instant votedDate;

    @ManyToOne(optional = false)
    @NotNull
    @JsonIgnoreProperties(value = { "ward", "proposer" }, allowSetters = true)
    private WardProposal proposal;

    @ManyToOne(optional = false)
    @NotNull
    private User voter;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public WardProposalVote id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public VoteType getVoteType() {
        return this.voteType;
    }

    public WardProposalVote voteType(VoteType voteType) {
        this.setVoteType(voteType);
        return this;
    }

    public void setVoteType(VoteType voteType) {
        this.voteType = voteType;
    }

    public Integer getVoteWeight() {
        return this.voteWeight;
    }

    public WardProposalVote voteWeight(Integer voteWeight) {
        this.setVoteWeight(voteWeight);
        return this;
    }

    public void setVoteWeight(Integer voteWeight) {
        this.voteWeight = voteWeight;
    }

    public Instant getVotedDate() {
        return this.votedDate;
    }

    public WardProposalVote votedDate(Instant votedDate) {
        this.setVotedDate(votedDate);
        return this;
    }

    public void setVotedDate(Instant votedDate) {
        this.votedDate = votedDate;
    }

    public WardProposal getProposal() {
        return this.proposal;
    }

    public void setProposal(WardProposal wardProposal) {
        this.proposal = wardProposal;
    }

    public WardProposalVote proposal(WardProposal wardProposal) {
        this.setProposal(wardProposal);
        return this;
    }

    public User getVoter() {
        return this.voter;
    }

    public void setVoter(User user) {
        this.voter = user;
    }

    public WardProposalVote voter(User user) {
        this.setVoter(user);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof WardProposalVote)) {
            return false;
        }
        return getId() != null && getId().equals(((WardProposalVote) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WardProposalVote{" +
            "id=" + getId() +
            ", voteType='" + getVoteType() + "'" +
            ", voteWeight=" + getVoteWeight() +
            ", votedDate='" + getVotedDate() + "'" +
            "}";
    }
}
