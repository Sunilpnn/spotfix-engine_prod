package com.divisosoft.spotfix.domain;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serial;
import java.io.Serializable;
import java.time.Instant;

/**
 * A WorkAssignment.
 */
@Entity
@Table(name = "work_assignment")
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WorkAssignment implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Column(name = "assigned_date", nullable = false)
    private Instant assignedDate;

    @Size(max = 200)
    @Column(name = "role_description", length = 200)
    private String roleDescription;

    @ManyToOne(optional = false)
    @NotNull
    @JsonIgnoreProperties(value = { "ticket", "wardProposal", "department", "wardBudgetAllocation" }, allowSetters = true)
    private WorkPlan workPlan;

    @ManyToOne(optional = false)
    @NotNull
    private User member;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public WorkAssignment id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Instant getAssignedDate() {
        return this.assignedDate;
    }

    public WorkAssignment assignedDate(Instant assignedDate) {
        this.setAssignedDate(assignedDate);
        return this;
    }

    public void setAssignedDate(Instant assignedDate) {
        this.assignedDate = assignedDate;
    }

    public String getRoleDescription() {
        return this.roleDescription;
    }

    public WorkAssignment roleDescription(String roleDescription) {
        this.setRoleDescription(roleDescription);
        return this;
    }

    public void setRoleDescription(String roleDescription) {
        this.roleDescription = roleDescription;
    }

    public WorkPlan getWorkPlan() {
        return this.workPlan;
    }

    public void setWorkPlan(WorkPlan workPlan) {
        this.workPlan = workPlan;
    }

    public WorkAssignment workPlan(WorkPlan workPlan) {
        this.setWorkPlan(workPlan);
        return this;
    }

    public User getMember() {
        return this.member;
    }

    public void setMember(User user) {
        this.member = user;
    }

    public WorkAssignment member(User user) {
        this.setMember(user);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof WorkAssignment)) {
            return false;
        }
        return getId() != null && getId().equals(((WorkAssignment) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WorkAssignment{" +
            "id=" + getId() +
            ", assignedDate='" + getAssignedDate() + "'" +
            ", roleDescription='" + getRoleDescription() + "'" +
            "}";
    }
}
