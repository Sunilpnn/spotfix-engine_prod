package com.divisosoft.spotfix.domain;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serial;
import java.io.Serializable;
import java.time.Instant;

/**
 * A WardMemberRating.
 */
@Entity
@Table(name = "ward_member_rating")
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WardMemberRating implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Min(value = 1)
    @Max(value = 5)
    @Column(name = "rating_score", nullable = false)
    private Integer ratingScore;

    @Min(value = 1)
    @Max(value = 5)
    @Column(name = "responsiveness_score")
    private Integer responsivenessScore;

    @Min(value = 1)
    @Max(value = 5)
    @Column(name = "execution_score")
    private Integer executionScore;

    @Lob
    @Column(name = "feedback")
    private String feedback;

    @NotNull
    @Column(name = "created_date", nullable = false)
    private Instant createdDate;

    @ManyToOne(optional = false)
    @NotNull
    @JsonIgnoreProperties(value = { "ward", "member" }, allowSetters = true)
    private WardTenure wardTenure;

    @ManyToOne(optional = false)
    @NotNull
    private User citizen;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public WardMemberRating id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Integer getRatingScore() {
        return this.ratingScore;
    }

    public WardMemberRating ratingScore(Integer ratingScore) {
        this.setRatingScore(ratingScore);
        return this;
    }

    public void setRatingScore(Integer ratingScore) {
        this.ratingScore = ratingScore;
    }

    public Integer getResponsivenessScore() {
        return this.responsivenessScore;
    }

    public WardMemberRating responsivenessScore(Integer responsivenessScore) {
        this.setResponsivenessScore(responsivenessScore);
        return this;
    }

    public void setResponsivenessScore(Integer responsivenessScore) {
        this.responsivenessScore = responsivenessScore;
    }

    public Integer getExecutionScore() {
        return this.executionScore;
    }

    public WardMemberRating executionScore(Integer executionScore) {
        this.setExecutionScore(executionScore);
        return this;
    }

    public void setExecutionScore(Integer executionScore) {
        this.executionScore = executionScore;
    }

    public String getFeedback() {
        return this.feedback;
    }

    public WardMemberRating feedback(String feedback) {
        this.setFeedback(feedback);
        return this;
    }

    public void setFeedback(String feedback) {
        this.feedback = feedback;
    }

    public Instant getCreatedDate() {
        return this.createdDate;
    }

    public WardMemberRating createdDate(Instant createdDate) {
        this.setCreatedDate(createdDate);
        return this;
    }

    public void setCreatedDate(Instant createdDate) {
        this.createdDate = createdDate;
    }

    public WardTenure getWardTenure() {
        return this.wardTenure;
    }

    public void setWardTenure(WardTenure wardTenure) {
        this.wardTenure = wardTenure;
    }

    public WardMemberRating wardTenure(WardTenure wardTenure) {
        this.setWardTenure(wardTenure);
        return this;
    }

    public User getCitizen() {
        return this.citizen;
    }

    public void setCitizen(User user) {
        this.citizen = user;
    }

    public WardMemberRating citizen(User user) {
        this.setCitizen(user);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof WardMemberRating)) {
            return false;
        }
        return getId() != null && getId().equals(((WardMemberRating) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WardMemberRating{" +
            "id=" + getId() +
            ", ratingScore=" + getRatingScore() +
            ", responsivenessScore=" + getResponsivenessScore() +
            ", executionScore=" + getExecutionScore() +
            ", feedback='" + getFeedback() + "'" +
            ", createdDate='" + getCreatedDate() + "'" +
            "}";
    }
}
