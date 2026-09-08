package com.divisosoft.spotfix.service.dto;

import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.time.Instant;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.WorkAssignment} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WorkAssignmentDTO implements Serializable {

    private Long id;

    @NotNull
    private Instant assignedDate;

    @Size(max = 200)
    private String roleDescription;

    @NotNull
    private WorkPlanDTO workPlan;

    @NotNull
    private UserDTO member;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Instant getAssignedDate() {
        return assignedDate;
    }

    public void setAssignedDate(Instant assignedDate) {
        this.assignedDate = assignedDate;
    }

    public String getRoleDescription() {
        return roleDescription;
    }

    public void setRoleDescription(String roleDescription) {
        this.roleDescription = roleDescription;
    }

    public WorkPlanDTO getWorkPlan() {
        return workPlan;
    }

    public void setWorkPlan(WorkPlanDTO workPlan) {
        this.workPlan = workPlan;
    }

    public UserDTO getMember() {
        return member;
    }

    public void setMember(UserDTO member) {
        this.member = member;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof WorkAssignmentDTO)) {
            return false;
        }

        WorkAssignmentDTO workAssignmentDTO = (WorkAssignmentDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, workAssignmentDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WorkAssignmentDTO{" +
            "id=" + getId() +
            ", assignedDate='" + getAssignedDate() + "'" +
            ", roleDescription='" + getRoleDescription() + "'" +
            ", workPlan=" + getWorkPlan() +
            ", member=" + getMember() +
            "}";
    }
}
