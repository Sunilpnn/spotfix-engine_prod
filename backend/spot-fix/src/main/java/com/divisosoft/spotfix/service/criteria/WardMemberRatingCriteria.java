package com.divisosoft.spotfix.service.criteria;

import java.io.Serial;
import java.io.Serializable;
import java.util.Objects;
import java.util.Optional;
import org.springdoc.core.annotations.ParameterObject;
import tech.jhipster.service.Criteria;
import tech.jhipster.service.filter.*;

/**
 * Criteria class for the {@link com.divisosoft.spotfix.domain.WardMemberRating} entity. This class is used
 * in {@link com.divisosoft.spotfix.web.rest.WardMemberRatingResource} to receive all the possible filtering options from
 * the Http GET request parameters.
 * For example the following could be a valid request:
 * {@code /ward-member-ratings?id.greaterThan=5&attr1.contains=something&attr2.specified=false}
 * As Spring is unable to properly convert the types, unless specific {@link Filter} class are used, we need to use
 * fix type specific filters.
 */
@ParameterObject
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WardMemberRatingCriteria implements Serializable, Criteria {

    @Serial
    private static final long serialVersionUID = 1L;

    private LongFilter id;

    private IntegerFilter ratingScore;

    private IntegerFilter responsivenessScore;

    private IntegerFilter executionScore;

    private InstantFilter createdDate;

    private LongFilter wardTenureId;

    private LongFilter citizenId;

    private Boolean distinct;

    public WardMemberRatingCriteria() {}

    public WardMemberRatingCriteria(WardMemberRatingCriteria other) {
        this.id = other.optionalId().map(LongFilter::copy).orElse(null);
        this.ratingScore = other.optionalRatingScore().map(IntegerFilter::copy).orElse(null);
        this.responsivenessScore = other.optionalResponsivenessScore().map(IntegerFilter::copy).orElse(null);
        this.executionScore = other.optionalExecutionScore().map(IntegerFilter::copy).orElse(null);
        this.createdDate = other.optionalCreatedDate().map(InstantFilter::copy).orElse(null);
        this.wardTenureId = other.optionalWardTenureId().map(LongFilter::copy).orElse(null);
        this.citizenId = other.optionalCitizenId().map(LongFilter::copy).orElse(null);
        this.distinct = other.distinct;
    }

    @Override
    public WardMemberRatingCriteria copy() {
        return new WardMemberRatingCriteria(this);
    }

    public LongFilter getId() {
        return id;
    }

    public Optional<LongFilter> optionalId() {
        return Optional.ofNullable(id);
    }

    public LongFilter id() {
        if (id == null) {
            setId(new LongFilter());
        }
        return id;
    }

    public void setId(LongFilter id) {
        this.id = id;
    }

    public IntegerFilter getRatingScore() {
        return ratingScore;
    }

    public Optional<IntegerFilter> optionalRatingScore() {
        return Optional.ofNullable(ratingScore);
    }

    public IntegerFilter ratingScore() {
        if (ratingScore == null) {
            setRatingScore(new IntegerFilter());
        }
        return ratingScore;
    }

    public void setRatingScore(IntegerFilter ratingScore) {
        this.ratingScore = ratingScore;
    }

    public IntegerFilter getResponsivenessScore() {
        return responsivenessScore;
    }

    public Optional<IntegerFilter> optionalResponsivenessScore() {
        return Optional.ofNullable(responsivenessScore);
    }

    public IntegerFilter responsivenessScore() {
        if (responsivenessScore == null) {
            setResponsivenessScore(new IntegerFilter());
        }
        return responsivenessScore;
    }

    public void setResponsivenessScore(IntegerFilter responsivenessScore) {
        this.responsivenessScore = responsivenessScore;
    }

    public IntegerFilter getExecutionScore() {
        return executionScore;
    }

    public Optional<IntegerFilter> optionalExecutionScore() {
        return Optional.ofNullable(executionScore);
    }

    public IntegerFilter executionScore() {
        if (executionScore == null) {
            setExecutionScore(new IntegerFilter());
        }
        return executionScore;
    }

    public void setExecutionScore(IntegerFilter executionScore) {
        this.executionScore = executionScore;
    }

    public InstantFilter getCreatedDate() {
        return createdDate;
    }

    public Optional<InstantFilter> optionalCreatedDate() {
        return Optional.ofNullable(createdDate);
    }

    public InstantFilter createdDate() {
        if (createdDate == null) {
            setCreatedDate(new InstantFilter());
        }
        return createdDate;
    }

    public void setCreatedDate(InstantFilter createdDate) {
        this.createdDate = createdDate;
    }

    public LongFilter getWardTenureId() {
        return wardTenureId;
    }

    public Optional<LongFilter> optionalWardTenureId() {
        return Optional.ofNullable(wardTenureId);
    }

    public LongFilter wardTenureId() {
        if (wardTenureId == null) {
            setWardTenureId(new LongFilter());
        }
        return wardTenureId;
    }

    public void setWardTenureId(LongFilter wardTenureId) {
        this.wardTenureId = wardTenureId;
    }

    public LongFilter getCitizenId() {
        return citizenId;
    }

    public Optional<LongFilter> optionalCitizenId() {
        return Optional.ofNullable(citizenId);
    }

    public LongFilter citizenId() {
        if (citizenId == null) {
            setCitizenId(new LongFilter());
        }
        return citizenId;
    }

    public void setCitizenId(LongFilter citizenId) {
        this.citizenId = citizenId;
    }

    public Boolean getDistinct() {
        return distinct;
    }

    public Optional<Boolean> optionalDistinct() {
        return Optional.ofNullable(distinct);
    }

    public Boolean distinct() {
        if (distinct == null) {
            setDistinct(true);
        }
        return distinct;
    }

    public void setDistinct(Boolean distinct) {
        this.distinct = distinct;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (o == null || getClass() != o.getClass()) {
            return false;
        }
        final WardMemberRatingCriteria that = (WardMemberRatingCriteria) o;
        return (
            Objects.equals(id, that.id) &&
            Objects.equals(ratingScore, that.ratingScore) &&
            Objects.equals(responsivenessScore, that.responsivenessScore) &&
            Objects.equals(executionScore, that.executionScore) &&
            Objects.equals(createdDate, that.createdDate) &&
            Objects.equals(wardTenureId, that.wardTenureId) &&
            Objects.equals(citizenId, that.citizenId) &&
            Objects.equals(distinct, that.distinct)
        );
    }

    @Override
    public int hashCode() {
        return Objects.hash(id, ratingScore, responsivenessScore, executionScore, createdDate, wardTenureId, citizenId, distinct);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WardMemberRatingCriteria{" +
            optionalId().map(f -> "id=" + f + ", ").orElse("") +
            optionalRatingScore().map(f -> "ratingScore=" + f + ", ").orElse("") +
            optionalResponsivenessScore().map(f -> "responsivenessScore=" + f + ", ").orElse("") +
            optionalExecutionScore().map(f -> "executionScore=" + f + ", ").orElse("") +
            optionalCreatedDate().map(f -> "createdDate=" + f + ", ").orElse("") +
            optionalWardTenureId().map(f -> "wardTenureId=" + f + ", ").orElse("") +
            optionalCitizenId().map(f -> "citizenId=" + f + ", ").orElse("") +
            optionalDistinct().map(f -> "distinct=" + f + ", ").orElse("") +
        "}";
    }
}
