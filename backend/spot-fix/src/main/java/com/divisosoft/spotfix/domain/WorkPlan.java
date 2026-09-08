package com.divisosoft.spotfix.domain;

import com.divisosoft.spotfix.domain.enumeration.WorkStatus;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serial;
import java.io.Serializable;
import java.math.BigDecimal;
import java.time.Instant;

/**
 * A WorkPlan.
 */
@Entity
@Table(name = "work_plan")
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WorkPlan implements Serializable {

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

    @DecimalMin(value = "0")
    @Column(name = "estimated_cost", precision = 21, scale = 2)
    private BigDecimal estimatedCost;

    @Column(name = "started_date")
    private Instant startedDate;

    @Column(name = "expected_completion_date")
    private Instant expectedCompletionDate;

    @Column(name = "actual_completion_date")
    private Instant actualCompletionDate;

    @Min(value = 0)
    @Max(value = 100)
    @Column(name = "completion_percentage")
    private Integer completionPercentage;

    @NotNull
    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false)
    private WorkStatus status;

    @Lob
    @Column(name = "remarks")
    private String remarks;

    @NotNull
    @Column(name = "deleted", nullable = false)
    private Boolean deleted;

    @Column(name = "deleted_date")
    private Instant deletedDate;

    @ManyToOne(fetch = FetchType.LAZY)
    @JsonIgnoreProperties(value = { "reportedBy", "location", "ward", "assignedDepartment", "duplicateTicket" }, allowSetters = true)
    private Ticket ticket;

    @ManyToOne(fetch = FetchType.LAZY)
    @JsonIgnoreProperties(value = { "ward", "proposer" }, allowSetters = true)
    private WardProposal wardProposal;

    @ManyToOne(optional = false)
    @NotNull
    private Department department;

    @ManyToOne(fetch = FetchType.LAZY)
    @JsonIgnoreProperties(value = { "ward" }, allowSetters = true)
    private WardBudgetAllocation wardBudgetAllocation;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public WorkPlan id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTitle() {
        return this.title;
    }

    public WorkPlan title(String title) {
        this.setTitle(title);
        return this;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public BigDecimal getEstimatedCost() {
        return this.estimatedCost;
    }

    public WorkPlan estimatedCost(BigDecimal estimatedCost) {
        this.setEstimatedCost(estimatedCost);
        return this;
    }

    public void setEstimatedCost(BigDecimal estimatedCost) {
        this.estimatedCost = estimatedCost;
    }

    public Instant getStartedDate() {
        return this.startedDate;
    }

    public WorkPlan startedDate(Instant startedDate) {
        this.setStartedDate(startedDate);
        return this;
    }

    public void setStartedDate(Instant startedDate) {
        this.startedDate = startedDate;
    }

    public Instant getExpectedCompletionDate() {
        return this.expectedCompletionDate;
    }

    public WorkPlan expectedCompletionDate(Instant expectedCompletionDate) {
        this.setExpectedCompletionDate(expectedCompletionDate);
        return this;
    }

    public void setExpectedCompletionDate(Instant expectedCompletionDate) {
        this.expectedCompletionDate = expectedCompletionDate;
    }

    public Instant getActualCompletionDate() {
        return this.actualCompletionDate;
    }

    public WorkPlan actualCompletionDate(Instant actualCompletionDate) {
        this.setActualCompletionDate(actualCompletionDate);
        return this;
    }

    public void setActualCompletionDate(Instant actualCompletionDate) {
        this.actualCompletionDate = actualCompletionDate;
    }

    public Integer getCompletionPercentage() {
        return this.completionPercentage;
    }

    public WorkPlan completionPercentage(Integer completionPercentage) {
        this.setCompletionPercentage(completionPercentage);
        return this;
    }

    public void setCompletionPercentage(Integer completionPercentage) {
        this.completionPercentage = completionPercentage;
    }

    public WorkStatus getStatus() {
        return this.status;
    }

    public WorkPlan status(WorkStatus status) {
        this.setStatus(status);
        return this;
    }

    public void setStatus(WorkStatus status) {
        this.status = status;
    }

    public String getRemarks() {
        return this.remarks;
    }

    public WorkPlan remarks(String remarks) {
        this.setRemarks(remarks);
        return this;
    }

    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }

    public Boolean getDeleted() {
        return this.deleted;
    }

    public WorkPlan deleted(Boolean deleted) {
        this.setDeleted(deleted);
        return this;
    }

    public void setDeleted(Boolean deleted) {
        this.deleted = deleted;
    }

    public Instant getDeletedDate() {
        return this.deletedDate;
    }

    public WorkPlan deletedDate(Instant deletedDate) {
        this.setDeletedDate(deletedDate);
        return this;
    }

    public void setDeletedDate(Instant deletedDate) {
        this.deletedDate = deletedDate;
    }

    public Ticket getTicket() {
        return this.ticket;
    }

    public void setTicket(Ticket ticket) {
        this.ticket = ticket;
    }

    public WorkPlan ticket(Ticket ticket) {
        this.setTicket(ticket);
        return this;
    }

    public WardProposal getWardProposal() {
        return this.wardProposal;
    }

    public void setWardProposal(WardProposal wardProposal) {
        this.wardProposal = wardProposal;
    }

    public WorkPlan wardProposal(WardProposal wardProposal) {
        this.setWardProposal(wardProposal);
        return this;
    }

    public Department getDepartment() {
        return this.department;
    }

    public void setDepartment(Department department) {
        this.department = department;
    }

    public WorkPlan department(Department department) {
        this.setDepartment(department);
        return this;
    }

    public WardBudgetAllocation getWardBudgetAllocation() {
        return this.wardBudgetAllocation;
    }

    public void setWardBudgetAllocation(WardBudgetAllocation wardBudgetAllocation) {
        this.wardBudgetAllocation = wardBudgetAllocation;
    }

    public WorkPlan wardBudgetAllocation(WardBudgetAllocation wardBudgetAllocation) {
        this.setWardBudgetAllocation(wardBudgetAllocation);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof WorkPlan)) {
            return false;
        }
        return getId() != null && getId().equals(((WorkPlan) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WorkPlan{" +
            "id=" + getId() +
            ", title='" + getTitle() + "'" +
            ", estimatedCost=" + getEstimatedCost() +
            ", startedDate='" + getStartedDate() + "'" +
            ", expectedCompletionDate='" + getExpectedCompletionDate() + "'" +
            ", actualCompletionDate='" + getActualCompletionDate() + "'" +
            ", completionPercentage=" + getCompletionPercentage() +
            ", status='" + getStatus() + "'" +
            ", remarks='" + getRemarks() + "'" +
            ", deleted='" + getDeleted() + "'" +
            ", deletedDate='" + getDeletedDate() + "'" +
            "}";
    }
}
