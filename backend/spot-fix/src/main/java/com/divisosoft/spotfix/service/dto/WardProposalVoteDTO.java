package com.divisosoft.spotfix.service.dto;

import com.divisosoft.spotfix.domain.enumeration.VoteType;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.time.Instant;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.WardProposalVote} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WardProposalVoteDTO implements Serializable {

    private Long id;

    @NotNull
    private VoteType voteType;

    @NotNull
    @Min(value = 1)
    private Integer voteWeight;

    @NotNull
    private Instant votedDate;

    @NotNull
    private WardProposalDTO proposal;

    @NotNull
    private UserDTO voter;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public VoteType getVoteType() {
        return voteType;
    }

    public void setVoteType(VoteType voteType) {
        this.voteType = voteType;
    }

    public Integer getVoteWeight() {
        return voteWeight;
    }

    public void setVoteWeight(Integer voteWeight) {
        this.voteWeight = voteWeight;
    }

    public Instant getVotedDate() {
        return votedDate;
    }

    public void setVotedDate(Instant votedDate) {
        this.votedDate = votedDate;
    }

    public WardProposalDTO getProposal() {
        return proposal;
    }

    public void setProposal(WardProposalDTO proposal) {
        this.proposal = proposal;
    }

    public UserDTO getVoter() {
        return voter;
    }

    public void setVoter(UserDTO voter) {
        this.voter = voter;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof WardProposalVoteDTO)) {
            return false;
        }

        WardProposalVoteDTO wardProposalVoteDTO = (WardProposalVoteDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, wardProposalVoteDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WardProposalVoteDTO{" +
            "id=" + getId() +
            ", voteType='" + getVoteType() + "'" +
            ", voteWeight=" + getVoteWeight() +
            ", votedDate='" + getVotedDate() + "'" +
            ", proposal=" + getProposal() +
            ", voter=" + getVoter() +
            "}";
    }
}
