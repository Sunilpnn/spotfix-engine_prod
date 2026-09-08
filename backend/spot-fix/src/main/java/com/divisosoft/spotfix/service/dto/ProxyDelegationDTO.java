package com.divisosoft.spotfix.service.dto;

import com.divisosoft.spotfix.domain.enumeration.DelegationScope;
import com.divisosoft.spotfix.domain.enumeration.TicketCategory;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.time.Instant;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.ProxyDelegation} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class ProxyDelegationDTO implements Serializable {

    private Long id;

    @NotNull
    private DelegationScope scope;

    private TicketCategory category;

    @NotNull
    private Instant delegatedDate;

    private Instant expiryDate;

    @NotNull
    private Boolean active;

    @NotNull
    private WardDTO ward;

    @NotNull
    private UserDTO delegator;

    @NotNull
    private UserDTO delegatee;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public DelegationScope getScope() {
        return scope;
    }

    public void setScope(DelegationScope scope) {
        this.scope = scope;
    }

    public TicketCategory getCategory() {
        return category;
    }

    public void setCategory(TicketCategory category) {
        this.category = category;
    }

    public Instant getDelegatedDate() {
        return delegatedDate;
    }

    public void setDelegatedDate(Instant delegatedDate) {
        this.delegatedDate = delegatedDate;
    }

    public Instant getExpiryDate() {
        return expiryDate;
    }

    public void setExpiryDate(Instant expiryDate) {
        this.expiryDate = expiryDate;
    }

    public Boolean getActive() {
        return active;
    }

    public void setActive(Boolean active) {
        this.active = active;
    }

    public WardDTO getWard() {
        return ward;
    }

    public void setWard(WardDTO ward) {
        this.ward = ward;
    }

    public UserDTO getDelegator() {
        return delegator;
    }

    public void setDelegator(UserDTO delegator) {
        this.delegator = delegator;
    }

    public UserDTO getDelegatee() {
        return delegatee;
    }

    public void setDelegatee(UserDTO delegatee) {
        this.delegatee = delegatee;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof ProxyDelegationDTO)) {
            return false;
        }

        ProxyDelegationDTO proxyDelegationDTO = (ProxyDelegationDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, proxyDelegationDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "ProxyDelegationDTO{" +
            "id=" + getId() +
            ", scope='" + getScope() + "'" +
            ", category='" + getCategory() + "'" +
            ", delegatedDate='" + getDelegatedDate() + "'" +
            ", expiryDate='" + getExpiryDate() + "'" +
            ", active='" + getActive() + "'" +
            ", ward=" + getWard() +
            ", delegator=" + getDelegator() +
            ", delegatee=" + getDelegatee() +
            "}";
    }
}
