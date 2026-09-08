package com.divisosoft.spotfix.service.dto;

import com.divisosoft.spotfix.domain.enumeration.ProposalStatus;
import com.divisosoft.spotfix.domain.enumeration.TicketCategory;
import jakarta.persistence.Lob;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.math.BigDecimal;
import java.time.Instant;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.WardProposal} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WardProposalDTO implements Serializable {

    private Long id;

    @NotNull
    @Size(max = 200)
    private String title;

    @Lob
    private String description;

    @NotNull
    private TicketCategory category;

    @DecimalMin(value = "0")
    private BigDecimal estimatedCost;

    @NotNull
    private ProposalStatus status;

    @NotNull
    private Boolean wardSabhaEligible;

    @NotNull
    @Min(value = 0)
    private Integer supportCount;

    @NotNull
    private Instant createdDate;

    private Instant deadline;

    @NotNull
    private WardDTO ward;

    @NotNull
    private UserDTO proposer;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public TicketCategory getCategory() {
        return category;
    }

    public void setCategory(TicketCategory category) {
        this.category = category;
    }

    public BigDecimal getEstimatedCost() {
        return estimatedCost;
    }

    public void setEstimatedCost(BigDecimal estimatedCost) {
        this.estimatedCost = estimatedCost;
    }

    public ProposalStatus getStatus() {
        return status;
    }

    public void setStatus(ProposalStatus status) {
        this.status = status;
    }

    public Boolean getWardSabhaEligible() {
        return wardSabhaEligible;
    }

    public void setWardSabhaEligible(Boolean wardSabhaEligible) {
        this.wardSabhaEligible = wardSabhaEligible;
    }

    public Integer getSupportCount() {
        return supportCount;
    }

    public void setSupportCount(Integer supportCount) {
        this.supportCount = supportCount;
    }

    public Instant getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(Instant createdDate) {
        this.createdDate = createdDate;
    }

    public Instant getDeadline() {
        return deadline;
    }

    public void setDeadline(Instant deadline) {
        this.deadline = deadline;
    }

    public WardDTO getWard() {
        return ward;
    }

    public void setWard(WardDTO ward) {
        this.ward = ward;
    }

    public UserDTO getProposer() {
        return proposer;
    }

    public void setProposer(UserDTO proposer) {
        this.proposer = proposer;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof WardProposalDTO)) {
            return false;
        }

        WardProposalDTO wardProposalDTO = (WardProposalDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, wardProposalDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WardProposalDTO{" +
            "id=" + getId() +
            ", title='" + getTitle() + "'" +
            ", description='" + getDescription() + "'" +
            ", category='" + getCategory() + "'" +
            ", estimatedCost=" + getEstimatedCost() +
            ", status='" + getStatus() + "'" +
            ", wardSabhaEligible='" + getWardSabhaEligible() + "'" +
            ", supportCount=" + getSupportCount() +
            ", createdDate='" + getCreatedDate() + "'" +
            ", deadline='" + getDeadline() + "'" +
            ", ward=" + getWard() +
            ", proposer=" + getProposer() +
            "}";
    }
}
