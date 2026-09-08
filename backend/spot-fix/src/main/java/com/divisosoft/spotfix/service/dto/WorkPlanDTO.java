package com.divisosoft.spotfix.service.dto;

import com.divisosoft.spotfix.domain.enumeration.WorkStatus;
import jakarta.persistence.Lob;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.math.BigDecimal;
import java.time.Instant;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.WorkPlan} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WorkPlanDTO implements Serializable {

    private Long id;

    @NotNull
    @Size(max = 200)
    private String title;

    @DecimalMin(value = "0")
    private BigDecimal estimatedCost;

    private Instant startedDate;

    private Instant expectedCompletionDate;

    private Instant actualCompletionDate;

    @Min(value = 0)
    @Max(value = 100)
    private Integer completionPercentage;

    @NotNull
    private WorkStatus status;

    @Lob
    private String remarks;

    @NotNull
    private Boolean deleted;

    private Instant deletedDate;

    private TicketDTO ticket;

    private WardProposalDTO wardProposal;

    @NotNull
    private DepartmentDTO department;

    private WardBudgetAllocationDTO wardBudgetAllocation;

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

    public BigDecimal getEstimatedCost() {
        return estimatedCost;
    }

    public void setEstimatedCost(BigDecimal estimatedCost) {
        this.estimatedCost = estimatedCost;
    }

    public Instant getStartedDate() {
        return startedDate;
    }

    public void setStartedDate(Instant startedDate) {
        this.startedDate = startedDate;
    }

    public Instant getExpectedCompletionDate() {
        return expectedCompletionDate;
    }

    public void setExpectedCompletionDate(Instant expectedCompletionDate) {
        this.expectedCompletionDate = expectedCompletionDate;
    }

    public Instant getActualCompletionDate() {
        return actualCompletionDate;
    }

    public void setActualCompletionDate(Instant actualCompletionDate) {
        this.actualCompletionDate = actualCompletionDate;
    }

    public Integer getCompletionPercentage() {
        return completionPercentage;
    }

    public void setCompletionPercentage(Integer completionPercentage) {
        this.completionPercentage = completionPercentage;
    }

    public WorkStatus getStatus() {
        return status;
    }

    public void setStatus(WorkStatus status) {
        this.status = status;
    }

    public String getRemarks() {
        return remarks;
    }

    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }

    public Boolean getDeleted() {
        return deleted;
    }

    public void setDeleted(Boolean deleted) {
        this.deleted = deleted;
    }

    public Instant getDeletedDate() {
        return deletedDate;
    }

    public void setDeletedDate(Instant deletedDate) {
        this.deletedDate = deletedDate;
    }

    public TicketDTO getTicket() {
        return ticket;
    }

    public void setTicket(TicketDTO ticket) {
        this.ticket = ticket;
    }

    public WardProposalDTO getWardProposal() {
        return wardProposal;
    }

    public void setWardProposal(WardProposalDTO wardProposal) {
        this.wardProposal = wardProposal;
    }

    public DepartmentDTO getDepartment() {
        return department;
    }

    public void setDepartment(DepartmentDTO department) {
        this.department = department;
    }

    public WardBudgetAllocationDTO getWardBudgetAllocation() {
        return wardBudgetAllocation;
    }

    public void setWardBudgetAllocation(WardBudgetAllocationDTO wardBudgetAllocation) {
        this.wardBudgetAllocation = wardBudgetAllocation;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof WorkPlanDTO)) {
            return false;
        }

        WorkPlanDTO workPlanDTO = (WorkPlanDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, workPlanDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WorkPlanDTO{" +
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
            ", ticket=" + getTicket() +
            ", wardProposal=" + getWardProposal() +
            ", department=" + getDepartment() +
            ", wardBudgetAllocation=" + getWardBudgetAllocation() +
            "}";
    }
}
