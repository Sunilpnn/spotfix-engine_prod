package com.divisosoft.spotfix.domain;

import com.divisosoft.spotfix.domain.enumeration.DelegationScope;
import com.divisosoft.spotfix.domain.enumeration.TicketCategory;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serial;
import java.io.Serializable;
import java.time.Instant;

/**
 * A ProxyDelegation.
 */
@Entity
@Table(name = "proxy_delegation")
@SuppressWarnings("common-java:DuplicatedBlocks")
public class ProxyDelegation implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Enumerated(EnumType.STRING)
    @Column(name = "scope", nullable = false)
    private DelegationScope scope;

    @Enumerated(EnumType.STRING)
    @Column(name = "category")
    private TicketCategory category;

    @NotNull
    @Column(name = "delegated_date", nullable = false)
    private Instant delegatedDate;

    @Column(name = "expiry_date")
    private Instant expiryDate;

    @NotNull
    @Column(name = "active", nullable = false)
    private Boolean active;

    @ManyToOne(optional = false)
    @NotNull
    @JsonIgnoreProperties(value = { "panchayat" }, allowSetters = true)
    private Ward ward;

    @ManyToOne(optional = false)
    @NotNull
    private User delegator;

    @ManyToOne(optional = false)
    @NotNull
    private User delegatee;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public ProxyDelegation id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public DelegationScope getScope() {
        return this.scope;
    }

    public ProxyDelegation scope(DelegationScope scope) {
        this.setScope(scope);
        return this;
    }

    public void setScope(DelegationScope scope) {
        this.scope = scope;
    }

    public TicketCategory getCategory() {
        return this.category;
    }

    public ProxyDelegation category(TicketCategory category) {
        this.setCategory(category);
        return this;
    }

    public void setCategory(TicketCategory category) {
        this.category = category;
    }

    public Instant getDelegatedDate() {
        return this.delegatedDate;
    }

    public ProxyDelegation delegatedDate(Instant delegatedDate) {
        this.setDelegatedDate(delegatedDate);
        return this;
    }

    public void setDelegatedDate(Instant delegatedDate) {
        this.delegatedDate = delegatedDate;
    }

    public Instant getExpiryDate() {
        return this.expiryDate;
    }

    public ProxyDelegation expiryDate(Instant expiryDate) {
        this.setExpiryDate(expiryDate);
        return this;
    }

    public void setExpiryDate(Instant expiryDate) {
        this.expiryDate = expiryDate;
    }

    public Boolean getActive() {
        return this.active;
    }

    public ProxyDelegation active(Boolean active) {
        this.setActive(active);
        return this;
    }

    public void setActive(Boolean active) {
        this.active = active;
    }

    public Ward getWard() {
        return this.ward;
    }

    public void setWard(Ward ward) {
        this.ward = ward;
    }

    public ProxyDelegation ward(Ward ward) {
        this.setWard(ward);
        return this;
    }

    public User getDelegator() {
        return this.delegator;
    }

    public void setDelegator(User user) {
        this.delegator = user;
    }

    public ProxyDelegation delegator(User user) {
        this.setDelegator(user);
        return this;
    }

    public User getDelegatee() {
        return this.delegatee;
    }

    public void setDelegatee(User user) {
        this.delegatee = user;
    }

    public ProxyDelegation delegatee(User user) {
        this.setDelegatee(user);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof ProxyDelegation)) {
            return false;
        }
        return getId() != null && getId().equals(((ProxyDelegation) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "ProxyDelegation{" +
            "id=" + getId() +
            ", scope='" + getScope() + "'" +
            ", category='" + getCategory() + "'" +
            ", delegatedDate='" + getDelegatedDate() + "'" +
            ", expiryDate='" + getExpiryDate() + "'" +
            ", active='" + getActive() + "'" +
            "}";
    }
}
