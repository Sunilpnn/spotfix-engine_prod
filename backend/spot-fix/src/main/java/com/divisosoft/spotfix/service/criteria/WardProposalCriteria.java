package com.divisosoft.spotfix.service.criteria;

import com.divisosoft.spotfix.domain.enumeration.ProposalStatus;
import com.divisosoft.spotfix.domain.enumeration.TicketCategory;
import java.io.Serial;
import java.io.Serializable;
import java.util.Objects;
import java.util.Optional;
import org.springdoc.core.annotations.ParameterObject;
import tech.jhipster.service.Criteria;
import tech.jhipster.service.filter.*;

/**
 * Criteria class for the {@link com.divisosoft.spotfix.domain.WardProposal} entity. This class is used
 * in {@link com.divisosoft.spotfix.web.rest.WardProposalResource} to receive all the possible filtering options from
 * the Http GET request parameters.
 * For example the following could be a valid request:
 * {@code /ward-proposals?id.greaterThan=5&attr1.contains=something&attr2.specified=false}
 * As Spring is unable to properly convert the types, unless specific {@link Filter} class are used, we need to use
 * fix type specific filters.
 */
@ParameterObject
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WardProposalCriteria implements Serializable, Criteria {

    /**
     * Class for filtering TicketCategory
     */
    public static class TicketCategoryFilter extends Filter<TicketCategory> {

        public TicketCategoryFilter() {}

        public TicketCategoryFilter(TicketCategoryFilter filter) {
            super(filter);
        }

        @Override
        public TicketCategoryFilter copy() {
            return new TicketCategoryFilter(this);
        }
    }

    /**
     * Class for filtering ProposalStatus
     */
    public static class ProposalStatusFilter extends Filter<ProposalStatus> {

        public ProposalStatusFilter() {}

        public ProposalStatusFilter(ProposalStatusFilter filter) {
            super(filter);
        }

        @Override
        public ProposalStatusFilter copy() {
            return new ProposalStatusFilter(this);
        }
    }

    @Serial
    private static final long serialVersionUID = 1L;

    private LongFilter id;

    private StringFilter title;

    private TicketCategoryFilter category;

    private BigDecimalFilter estimatedCost;

    private ProposalStatusFilter status;

    private BooleanFilter wardSabhaEligible;

    private IntegerFilter supportCount;

    private InstantFilter createdDate;

    private InstantFilter deadline;

    private LongFilter wardId;

    private LongFilter proposerId;

    private Boolean distinct;

    public WardProposalCriteria() {}

    public WardProposalCriteria(WardProposalCriteria other) {
        this.id = other.optionalId().map(LongFilter::copy).orElse(null);
        this.title = other.optionalTitle().map(StringFilter::copy).orElse(null);
        this.category = other.optionalCategory().map(TicketCategoryFilter::copy).orElse(null);
        this.estimatedCost = other.optionalEstimatedCost().map(BigDecimalFilter::copy).orElse(null);
        this.status = other.optionalStatus().map(ProposalStatusFilter::copy).orElse(null);
        this.wardSabhaEligible = other.optionalWardSabhaEligible().map(BooleanFilter::copy).orElse(null);
        this.supportCount = other.optionalSupportCount().map(IntegerFilter::copy).orElse(null);
        this.createdDate = other.optionalCreatedDate().map(InstantFilter::copy).orElse(null);
        this.deadline = other.optionalDeadline().map(InstantFilter::copy).orElse(null);
        this.wardId = other.optionalWardId().map(LongFilter::copy).orElse(null);
        this.proposerId = other.optionalProposerId().map(LongFilter::copy).orElse(null);
        this.distinct = other.distinct;
    }

    @Override
    public WardProposalCriteria copy() {
        return new WardProposalCriteria(this);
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

    public StringFilter getTitle() {
        return title;
    }

    public Optional<StringFilter> optionalTitle() {
        return Optional.ofNullable(title);
    }

    public StringFilter title() {
        if (title == null) {
            setTitle(new StringFilter());
        }
        return title;
    }

    public void setTitle(StringFilter title) {
        this.title = title;
    }

    public TicketCategoryFilter getCategory() {
        return category;
    }

    public Optional<TicketCategoryFilter> optionalCategory() {
        return Optional.ofNullable(category);
    }

    public TicketCategoryFilter category() {
        if (category == null) {
            setCategory(new TicketCategoryFilter());
        }
        return category;
    }

    public void setCategory(TicketCategoryFilter category) {
        this.category = category;
    }

    public BigDecimalFilter getEstimatedCost() {
        return estimatedCost;
    }

    public Optional<BigDecimalFilter> optionalEstimatedCost() {
        return Optional.ofNullable(estimatedCost);
    }

    public BigDecimalFilter estimatedCost() {
        if (estimatedCost == null) {
            setEstimatedCost(new BigDecimalFilter());
        }
        return estimatedCost;
    }

    public void setEstimatedCost(BigDecimalFilter estimatedCost) {
        this.estimatedCost = estimatedCost;
    }

    public ProposalStatusFilter getStatus() {
        return status;
    }

    public Optional<ProposalStatusFilter> optionalStatus() {
        return Optional.ofNullable(status);
    }

    public ProposalStatusFilter status() {
        if (status == null) {
            setStatus(new ProposalStatusFilter());
        }
        return status;
    }

    public void setStatus(ProposalStatusFilter status) {
        this.status = status;
    }

    public BooleanFilter getWardSabhaEligible() {
        return wardSabhaEligible;
    }

    public Optional<BooleanFilter> optionalWardSabhaEligible() {
        return Optional.ofNullable(wardSabhaEligible);
    }

    public BooleanFilter wardSabhaEligible() {
        if (wardSabhaEligible == null) {
            setWardSabhaEligible(new BooleanFilter());
        }
        return wardSabhaEligible;
    }

    public void setWardSabhaEligible(BooleanFilter wardSabhaEligible) {
        this.wardSabhaEligible = wardSabhaEligible;
    }

    public IntegerFilter getSupportCount() {
        return supportCount;
    }

    public Optional<IntegerFilter> optionalSupportCount() {
        return Optional.ofNullable(supportCount);
    }

    public IntegerFilter supportCount() {
        if (supportCount == null) {
            setSupportCount(new IntegerFilter());
        }
        return supportCount;
    }

    public void setSupportCount(IntegerFilter supportCount) {
        this.supportCount = supportCount;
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

    public InstantFilter getDeadline() {
        return deadline;
    }

    public Optional<InstantFilter> optionalDeadline() {
        return Optional.ofNullable(deadline);
    }

    public InstantFilter deadline() {
        if (deadline == null) {
            setDeadline(new InstantFilter());
        }
        return deadline;
    }

    public void setDeadline(InstantFilter deadline) {
        this.deadline = deadline;
    }

    public LongFilter getWardId() {
        return wardId;
    }

    public Optional<LongFilter> optionalWardId() {
        return Optional.ofNullable(wardId);
    }

    public LongFilter wardId() {
        if (wardId == null) {
            setWardId(new LongFilter());
        }
        return wardId;
    }

    public void setWardId(LongFilter wardId) {
        this.wardId = wardId;
    }

    public LongFilter getProposerId() {
        return proposerId;
    }

    public Optional<LongFilter> optionalProposerId() {
        return Optional.ofNullable(proposerId);
    }

    public LongFilter proposerId() {
        if (proposerId == null) {
            setProposerId(new LongFilter());
        }
        return proposerId;
    }

    public void setProposerId(LongFilter proposerId) {
        this.proposerId = proposerId;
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
        final WardProposalCriteria that = (WardProposalCriteria) o;
        return (
            Objects.equals(id, that.id) &&
            Objects.equals(title, that.title) &&
            Objects.equals(category, that.category) &&
            Objects.equals(estimatedCost, that.estimatedCost) &&
            Objects.equals(status, that.status) &&
            Objects.equals(wardSabhaEligible, that.wardSabhaEligible) &&
            Objects.equals(supportCount, that.supportCount) &&
            Objects.equals(createdDate, that.createdDate) &&
            Objects.equals(deadline, that.deadline) &&
            Objects.equals(wardId, that.wardId) &&
            Objects.equals(proposerId, that.proposerId) &&
            Objects.equals(distinct, that.distinct)
        );
    }

    @Override
    public int hashCode() {
        return Objects.hash(
            id,
            title,
            category,
            estimatedCost,
            status,
            wardSabhaEligible,
            supportCount,
            createdDate,
            deadline,
            wardId,
            proposerId,
            distinct
        );
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WardProposalCriteria{" +
            optionalId().map(f -> "id=" + f + ", ").orElse("") +
            optionalTitle().map(f -> "title=" + f + ", ").orElse("") +
            optionalCategory().map(f -> "category=" + f + ", ").orElse("") +
            optionalEstimatedCost().map(f -> "estimatedCost=" + f + ", ").orElse("") +
            optionalStatus().map(f -> "status=" + f + ", ").orElse("") +
            optionalWardSabhaEligible().map(f -> "wardSabhaEligible=" + f + ", ").orElse("") +
            optionalSupportCount().map(f -> "supportCount=" + f + ", ").orElse("") +
            optionalCreatedDate().map(f -> "createdDate=" + f + ", ").orElse("") +
            optionalDeadline().map(f -> "deadline=" + f + ", ").orElse("") +
            optionalWardId().map(f -> "wardId=" + f + ", ").orElse("") +
            optionalProposerId().map(f -> "proposerId=" + f + ", ").orElse("") +
            optionalDistinct().map(f -> "distinct=" + f + ", ").orElse("") +
        "}";
    }
}
