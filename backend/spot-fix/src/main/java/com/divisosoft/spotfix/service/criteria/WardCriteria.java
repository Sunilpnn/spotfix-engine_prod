package com.divisosoft.spotfix.service.criteria;

import java.io.Serial;
import java.io.Serializable;
import java.util.Objects;
import java.util.Optional;
import org.springdoc.core.annotations.ParameterObject;
import tech.jhipster.service.Criteria;
import tech.jhipster.service.filter.*;

/**
 * Criteria class for the {@link com.divisosoft.spotfix.domain.Ward} entity. This class is used
 * in {@link com.divisosoft.spotfix.web.rest.WardResource} to receive all the possible filtering options from
 * the Http GET request parameters.
 * For example the following could be a valid request:
 * {@code /wards?id.greaterThan=5&attr1.contains=something&attr2.specified=false}
 * As Spring is unable to properly convert the types, unless specific {@link Filter} class are used, we need to use
 * fix type specific filters.
 */
@ParameterObject
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WardCriteria implements Serializable, Criteria {

    @Serial
    private static final long serialVersionUID = 1L;

    private LongFilter id;

    private IntegerFilter wardNumber;

    private StringFilter name;

    private IntegerFilter delimitationYear;

    private IntegerFilter totalVoters;

    private LongFilter panchayatId;

    private Boolean distinct;

    public WardCriteria() {}

    public WardCriteria(WardCriteria other) {
        this.id = other.optionalId().map(LongFilter::copy).orElse(null);
        this.wardNumber = other.optionalWardNumber().map(IntegerFilter::copy).orElse(null);
        this.name = other.optionalName().map(StringFilter::copy).orElse(null);
        this.delimitationYear = other.optionalDelimitationYear().map(IntegerFilter::copy).orElse(null);
        this.totalVoters = other.optionalTotalVoters().map(IntegerFilter::copy).orElse(null);
        this.panchayatId = other.optionalPanchayatId().map(LongFilter::copy).orElse(null);
        this.distinct = other.distinct;
    }

    @Override
    public WardCriteria copy() {
        return new WardCriteria(this);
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

    public IntegerFilter getWardNumber() {
        return wardNumber;
    }

    public Optional<IntegerFilter> optionalWardNumber() {
        return Optional.ofNullable(wardNumber);
    }

    public IntegerFilter wardNumber() {
        if (wardNumber == null) {
            setWardNumber(new IntegerFilter());
        }
        return wardNumber;
    }

    public void setWardNumber(IntegerFilter wardNumber) {
        this.wardNumber = wardNumber;
    }

    public StringFilter getName() {
        return name;
    }

    public Optional<StringFilter> optionalName() {
        return Optional.ofNullable(name);
    }

    public StringFilter name() {
        if (name == null) {
            setName(new StringFilter());
        }
        return name;
    }

    public void setName(StringFilter name) {
        this.name = name;
    }

    public IntegerFilter getDelimitationYear() {
        return delimitationYear;
    }

    public Optional<IntegerFilter> optionalDelimitationYear() {
        return Optional.ofNullable(delimitationYear);
    }

    public IntegerFilter delimitationYear() {
        if (delimitationYear == null) {
            setDelimitationYear(new IntegerFilter());
        }
        return delimitationYear;
    }

    public void setDelimitationYear(IntegerFilter delimitationYear) {
        this.delimitationYear = delimitationYear;
    }

    public IntegerFilter getTotalVoters() {
        return totalVoters;
    }

    public Optional<IntegerFilter> optionalTotalVoters() {
        return Optional.ofNullable(totalVoters);
    }

    public IntegerFilter totalVoters() {
        if (totalVoters == null) {
            setTotalVoters(new IntegerFilter());
        }
        return totalVoters;
    }

    public void setTotalVoters(IntegerFilter totalVoters) {
        this.totalVoters = totalVoters;
    }

    public LongFilter getPanchayatId() {
        return panchayatId;
    }

    public Optional<LongFilter> optionalPanchayatId() {
        return Optional.ofNullable(panchayatId);
    }

    public LongFilter panchayatId() {
        if (panchayatId == null) {
            setPanchayatId(new LongFilter());
        }
        return panchayatId;
    }

    public void setPanchayatId(LongFilter panchayatId) {
        this.panchayatId = panchayatId;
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
        final WardCriteria that = (WardCriteria) o;
        return (
            Objects.equals(id, that.id) &&
            Objects.equals(wardNumber, that.wardNumber) &&
            Objects.equals(name, that.name) &&
            Objects.equals(delimitationYear, that.delimitationYear) &&
            Objects.equals(totalVoters, that.totalVoters) &&
            Objects.equals(panchayatId, that.panchayatId) &&
            Objects.equals(distinct, that.distinct)
        );
    }

    @Override
    public int hashCode() {
        return Objects.hash(id, wardNumber, name, delimitationYear, totalVoters, panchayatId, distinct);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WardCriteria{" +
            optionalId().map(f -> "id=" + f + ", ").orElse("") +
            optionalWardNumber().map(f -> "wardNumber=" + f + ", ").orElse("") +
            optionalName().map(f -> "name=" + f + ", ").orElse("") +
            optionalDelimitationYear().map(f -> "delimitationYear=" + f + ", ").orElse("") +
            optionalTotalVoters().map(f -> "totalVoters=" + f + ", ").orElse("") +
            optionalPanchayatId().map(f -> "panchayatId=" + f + ", ").orElse("") +
            optionalDistinct().map(f -> "distinct=" + f + ", ").orElse("") +
        "}";
    }
}
