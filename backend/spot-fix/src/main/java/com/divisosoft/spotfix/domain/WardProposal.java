package com.divisosoft.spotfix.domain;

import com.divisosoft.spotfix.domain.enumeration.ProposalStatus;
import com.divisosoft.spotfix.domain.enumeration.TicketCategory;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serial;
import java.io.Serializable;
import java.math.BigDecimal;
import java.time.Instant;

/**
 * A WardProposal.
 */
@Entity
@Table(name = "ward_proposal")
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WardProposal implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Size(max = 200)
    @Column(name = "title", length = 200, nullable = false)
    private String title;

    @Lob
    @Column(name = "description", nullable = false)
    private String description;

    @NotNull
    @Enumerated(EnumType.STRING)
    @Column(name = "category", nullable = false)
    private TicketCategory category;

    @DecimalMin(value = "0")
    @Column(name = "estimated_cost", precision = 21, scale = 2)
    private BigDecimal estimatedCost;

    @NotNull
    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false)
    private ProposalStatus status;

    @NotNull
    @Column(name = "ward_sabha_eligible", nullable = false)
    private Boolean wardSabhaEligible;

    @NotNull
    @Min(value = 0)
    @Column(name = "support_count", nullable = false)
    private Integer supportCount;

    @NotNull
    @Column(name = "created_date", nullable = false)
    private Instant createdDate;

    @Column(name = "deadline")
    private Instant deadline;

    @ManyToOne(optional = false)
    @NotNull
    @JsonIgnoreProperties(value = { "panchayat" }, allowSetters = true)
    private Ward ward;

    @ManyToOne(optional = false)
    @NotNull
    private User proposer;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public WardProposal id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTitle() {
        return this.title;
    }

    public WardProposal title(String title) {
        this.setTitle(title);
        return this;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return this.description;
    }

    public WardProposal description(String description) {
        this.setDescription(description);
        return this;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public TicketCategory getCategory() {
        return this.category;
    }

    public WardProposal category(TicketCategory category) {
        this.setCategory(category);
        return this;
    }

    public void setCategory(TicketCategory category) {
        this.category = category;
    }

    public BigDecimal getEstimatedCost() {
        return this.estimatedCost;
    }

    public WardProposal estimatedCost(BigDecimal estimatedCost) {
        this.setEstimatedCost(estimatedCost);
        return this;
    }

    public void setEstimatedCost(BigDecimal estimatedCost) {
        this.estimatedCost = estimatedCost;
    }

    public ProposalStatus getStatus() {
        return this.status;
    }

    public WardProposal status(ProposalStatus status) {
        this.setStatus(status);
        return this;
    }

    public void setStatus(ProposalStatus status) {
        this.status = status;
    }

    public Boolean getWardSabhaEligible() {
        return this.wardSabhaEligible;
    }

    public WardProposal wardSabhaEligible(Boolean wardSabhaEligible) {
        this.setWardSabhaEligible(wardSabhaEligible);
        return this;
    }

    public void setWardSabhaEligible(Boolean wardSabhaEligible) {
        this.wardSabhaEligible = wardSabhaEligible;
    }

    public Integer getSupportCount() {
        return this.supportCount;
    }

    public WardProposal supportCount(Integer supportCount) {
        this.setSupportCount(supportCount);
        return this;
    }

    public void setSupportCount(Integer supportCount) {
        this.supportCount = supportCount;
    }

    public Instant getCreatedDate() {
        return this.createdDate;
    }

    public WardProposal createdDate(Instant createdDate) {
        this.setCreatedDate(createdDate);
        return this;
    }

    public void setCreatedDate(Instant createdDate) {
        this.createdDate = createdDate;
    }

    public Instant getDeadline() {
        return this.deadline;
    }

    public WardProposal deadline(Instant deadline) {
        this.setDeadline(deadline);
        return this;
    }

    public void setDeadline(Instant deadline) {
        this.deadline = deadline;
    }

    public Ward getWard() {
        return this.ward;
    }

    public void setWard(Ward ward) {
        this.ward = ward;
    }

    public WardProposal ward(Ward ward) {
        this.setWard(ward);
        return this;
    }

    public User getProposer() {
        return this.proposer;
    }

    public void setProposer(User user) {
        this.proposer = user;
    }

    public WardProposal proposer(User user) {
        this.setProposer(user);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof WardProposal)) {
            return false;
        }
        return getId() != null && getId().equals(((WardProposal) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WardProposal{" +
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
            "}";
    }
}
