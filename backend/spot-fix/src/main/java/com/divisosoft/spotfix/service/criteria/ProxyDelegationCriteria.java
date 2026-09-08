package com.divisosoft.spotfix.service.criteria;

import com.divisosoft.spotfix.domain.enumeration.DelegationScope;
import com.divisosoft.spotfix.domain.enumeration.TicketCategory;
import java.io.Serial;
import java.io.Serializable;
import java.util.Objects;
import java.util.Optional;
import org.springdoc.core.annotations.ParameterObject;
import tech.jhipster.service.Criteria;
import tech.jhipster.service.filter.*;

/**
 * Criteria class for the {@link com.divisosoft.spotfix.domain.ProxyDelegation} entity. This class is used
 * in {@link com.divisosoft.spotfix.web.rest.ProxyDelegationResource} to receive all the possible filtering options from
 * the Http GET request parameters.
 * For example the following could be a valid request:
 * {@code /proxy-delegations?id.greaterThan=5&attr1.contains=something&attr2.specified=false}
 * As Spring is unable to properly convert the types, unless specific {@link Filter} class are used, we need to use
 * fix type specific filters.
 */
@ParameterObject
@SuppressWarnings("common-java:DuplicatedBlocks")
public class ProxyDelegationCriteria implements Serializable, Criteria {

    /**
     * Class for filtering DelegationScope
     */
    public static class DelegationScopeFilter extends Filter<DelegationScope> {

        public DelegationScopeFilter() {}

        public DelegationScopeFilter(DelegationScopeFilter filter) {
            super(filter);
        }

        @Override
        public DelegationScopeFilter copy() {
            return new DelegationScopeFilter(this);
        }
    }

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

    @Serial
    private static final long serialVersionUID = 1L;

    private LongFilter id;

    private DelegationScopeFilter scope;

    private TicketCategoryFilter category;

    private InstantFilter delegatedDate;

    private InstantFilter expiryDate;

    private BooleanFilter active;

    private LongFilter wardId;

    private LongFilter delegatorId;

    private LongFilter delegateeId;

    private Boolean distinct;

    public ProxyDelegationCriteria() {}

    public ProxyDelegationCriteria(ProxyDelegationCriteria other) {
        this.id = other.optionalId().map(LongFilter::copy).orElse(null);
        this.scope = other.optionalScope().map(DelegationScopeFilter::copy).orElse(null);
        this.category = other.optionalCategory().map(TicketCategoryFilter::copy).orElse(null);
        this.delegatedDate = other.optionalDelegatedDate().map(InstantFilter::copy).orElse(null);
        this.expiryDate = other.optionalExpiryDate().map(InstantFilter::copy).orElse(null);
        this.active = other.optionalActive().map(BooleanFilter::copy).orElse(null);
        this.wardId = other.optionalWardId().map(LongFilter::copy).orElse(null);
        this.delegatorId = other.optionalDelegatorId().map(LongFilter::copy).orElse(null);
        this.delegateeId = other.optionalDelegateeId().map(LongFilter::copy).orElse(null);
        this.distinct = other.distinct;
    }

    @Override
    public ProxyDelegationCriteria copy() {
        return new ProxyDelegationCriteria(this);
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

    public DelegationScopeFilter getScope() {
        return scope;
    }

    public Optional<DelegationScopeFilter> optionalScope() {
        return Optional.ofNullable(scope);
    }

    public DelegationScopeFilter scope() {
        if (scope == null) {
            setScope(new DelegationScopeFilter());
        }
        return scope;
    }

    public void setScope(DelegationScopeFilter scope) {
        this.scope = scope;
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

    public InstantFilter getDelegatedDate() {
        return delegatedDate;
    }

    public Optional<InstantFilter> optionalDelegatedDate() {
        return Optional.ofNullable(delegatedDate);
    }

    public InstantFilter delegatedDate() {
        if (delegatedDate == null) {
            setDelegatedDate(new InstantFilter());
        }
        return delegatedDate;
    }

    public void setDelegatedDate(InstantFilter delegatedDate) {
        this.delegatedDate = delegatedDate;
    }

    public InstantFilter getExpiryDate() {
        return expiryDate;
    }

    public Optional<InstantFilter> optionalExpiryDate() {
        return Optional.ofNullable(expiryDate);
    }

    public InstantFilter expiryDate() {
        if (expiryDate == null) {
            setExpiryDate(new InstantFilter());
        }
        return expiryDate;
    }

    public void setExpiryDate(InstantFilter expiryDate) {
        this.expiryDate = expiryDate;
    }

    public BooleanFilter getActive() {
        return active;
    }

    public Optional<BooleanFilter> optionalActive() {
        return Optional.ofNullable(active);
    }

    public BooleanFilter active() {
        if (active == null) {
            setActive(new BooleanFilter());
        }
        return active;
    }

    public void setActive(BooleanFilter active) {
        this.active = active;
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

    public LongFilter getDelegatorId() {
        return delegatorId;
    }

    public Optional<LongFilter> optionalDelegatorId() {
        return Optional.ofNullable(delegatorId);
    }

    public LongFilter delegatorId() {
        if (delegatorId == null) {
            setDelegatorId(new LongFilter());
        }
        return delegatorId;
    }

    public void setDelegatorId(LongFilter delegatorId) {
        this.delegatorId = delegatorId;
    }

    public LongFilter getDelegateeId() {
        return delegateeId;
    }

    public Optional<LongFilter> optionalDelegateeId() {
        return Optional.ofNullable(delegateeId);
    }

    public LongFilter delegateeId() {
        if (delegateeId == null) {
            setDelegateeId(new LongFilter());
        }
        return delegateeId;
    }

    public void setDelegateeId(LongFilter delegateeId) {
        this.delegateeId = delegateeId;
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
        final ProxyDelegationCriteria that = (ProxyDelegationCriteria) o;
        return (
            Objects.equals(id, that.id) &&
            Objects.equals(scope, that.scope) &&
            Objects.equals(category, that.category) &&
            Objects.equals(delegatedDate, that.delegatedDate) &&
            Objects.equals(expiryDate, that.expiryDate) &&
            Objects.equals(active, that.active) &&
            Objects.equals(wardId, that.wardId) &&
            Objects.equals(delegatorId, that.delegatorId) &&
            Objects.equals(delegateeId, that.delegateeId) &&
            Objects.equals(distinct, that.distinct)
        );
    }

    @Override
    public int hashCode() {
        return Objects.hash(id, scope, category, delegatedDate, expiryDate, active, wardId, delegatorId, delegateeId, distinct);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "ProxyDelegationCriteria{" +
            optionalId().map(f -> "id=" + f + ", ").orElse("") +
            optionalScope().map(f -> "scope=" + f + ", ").orElse("") +
            optionalCategory().map(f -> "category=" + f + ", ").orElse("") +
            optionalDelegatedDate().map(f -> "delegatedDate=" + f + ", ").orElse("") +
            optionalExpiryDate().map(f -> "expiryDate=" + f + ", ").orElse("") +
            optionalActive().map(f -> "active=" + f + ", ").orElse("") +
            optionalWardId().map(f -> "wardId=" + f + ", ").orElse("") +
            optionalDelegatorId().map(f -> "delegatorId=" + f + ", ").orElse("") +
            optionalDelegateeId().map(f -> "delegateeId=" + f + ", ").orElse("") +
            optionalDistinct().map(f -> "distinct=" + f + ", ").orElse("") +
        "}";
    }
}
