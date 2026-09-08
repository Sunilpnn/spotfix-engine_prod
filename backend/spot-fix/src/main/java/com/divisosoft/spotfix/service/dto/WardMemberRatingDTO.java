package com.divisosoft.spotfix.service.dto;

import jakarta.persistence.Lob;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.time.Instant;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.WardMemberRating} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WardMemberRatingDTO implements Serializable {

    private Long id;

    @NotNull
    @Min(value = 1)
    @Max(value = 5)
    private Integer ratingScore;

    @Min(value = 1)
    @Max(value = 5)
    private Integer responsivenessScore;

    @Min(value = 1)
    @Max(value = 5)
    private Integer executionScore;

    @Lob
    private String feedback;

    @NotNull
    private Instant createdDate;

    @NotNull
    private WardTenureDTO wardTenure;

    @NotNull
    private UserDTO citizen;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Integer getRatingScore() {
        return ratingScore;
    }

    public void setRatingScore(Integer ratingScore) {
        this.ratingScore = ratingScore;
    }

    public Integer getResponsivenessScore() {
        return responsivenessScore;
    }

    public void setResponsivenessScore(Integer responsivenessScore) {
        this.responsivenessScore = responsivenessScore;
    }

    public Integer getExecutionScore() {
        return executionScore;
    }

    public void setExecutionScore(Integer executionScore) {
        this.executionScore = executionScore;
    }

    public String getFeedback() {
        return feedback;
    }

    public void setFeedback(String feedback) {
        this.feedback = feedback;
    }

    public Instant getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(Instant createdDate) {
        this.createdDate = createdDate;
    }

    public WardTenureDTO getWardTenure() {
        return wardTenure;
    }

    public void setWardTenure(WardTenureDTO wardTenure) {
        this.wardTenure = wardTenure;
    }

    public UserDTO getCitizen() {
        return citizen;
    }

    public void setCitizen(UserDTO citizen) {
        this.citizen = citizen;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof WardMemberRatingDTO)) {
            return false;
        }

        WardMemberRatingDTO wardMemberRatingDTO = (WardMemberRatingDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, wardMemberRatingDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WardMemberRatingDTO{" +
            "id=" + getId() +
            ", ratingScore=" + getRatingScore() +
            ", responsivenessScore=" + getResponsivenessScore() +
            ", executionScore=" + getExecutionScore() +
            ", feedback='" + getFeedback() + "'" +
            ", createdDate='" + getCreatedDate() + "'" +
            ", wardTenure=" + getWardTenure() +
            ", citizen=" + getCitizen() +
            "}";
    }
}
