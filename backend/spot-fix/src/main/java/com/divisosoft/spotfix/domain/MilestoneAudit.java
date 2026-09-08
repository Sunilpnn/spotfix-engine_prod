package com.divisosoft.spotfix.domain;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serial;
import java.io.Serializable;
import java.time.Instant;

/**
 * A MilestoneAudit.
 */
@Entity
@Table(name = "milestone_audit")
@SuppressWarnings("common-java:DuplicatedBlocks")
public class MilestoneAudit implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Size(max = 100)
    @Column(name = "verified_milestone", length = 100, nullable = false)
    private String verifiedMilestone;

    @NotNull
    @Column(name = "is_satisfactory", nullable = false)
    private Boolean isSatisfactory;

    @NotNull
    @Column(name = "audit_date", nullable = false)
    private Instant auditDate;

    @Lob
    @Column(name = "remarks")
    private String remarks;

    @DecimalMin(value = "-90")
    @DecimalMax(value = "90")
    @Column(name = "latitude")
    private Double latitude;

    @DecimalMin(value = "-180")
    @DecimalMax(value = "180")
    @Column(name = "longitude")
    private Double longitude;

    @ManyToOne(optional = false)
    @NotNull
    @JsonIgnoreProperties(value = { "ticket", "wardProposal", "department", "wardBudgetAllocation" }, allowSetters = true)
    private WorkPlan workPlan;

    @ManyToOne(optional = false)
    @NotNull
    private User auditor;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public MilestoneAudit id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getVerifiedMilestone() {
        return this.verifiedMilestone;
    }

    public MilestoneAudit verifiedMilestone(String verifiedMilestone) {
        this.setVerifiedMilestone(verifiedMilestone);
        return this;
    }

    public void setVerifiedMilestone(String verifiedMilestone) {
        this.verifiedMilestone = verifiedMilestone;
    }

    public Boolean getIsSatisfactory() {
        return this.isSatisfactory;
    }

    public MilestoneAudit isSatisfactory(Boolean isSatisfactory) {
        this.setIsSatisfactory(isSatisfactory);
        return this;
    }

    public void setIsSatisfactory(Boolean isSatisfactory) {
        this.isSatisfactory = isSatisfactory;
    }

    public Instant getAuditDate() {
        return this.auditDate;
    }

    public MilestoneAudit auditDate(Instant auditDate) {
        this.setAuditDate(auditDate);
        return this;
    }

    public void setAuditDate(Instant auditDate) {
        this.auditDate = auditDate;
    }

    public String getRemarks() {
        return this.remarks;
    }

    public MilestoneAudit remarks(String remarks) {
        this.setRemarks(remarks);
        return this;
    }

    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }

    public Double getLatitude() {
        return this.latitude;
    }

    public MilestoneAudit latitude(Double latitude) {
        this.setLatitude(latitude);
        return this;
    }

    public void setLatitude(Double latitude) {
        this.latitude = latitude;
    }

    public Double getLongitude() {
        return this.longitude;
    }

    public MilestoneAudit longitude(Double longitude) {
        this.setLongitude(longitude);
        return this;
    }

    public void setLongitude(Double longitude) {
        this.longitude = longitude;
    }

    public WorkPlan getWorkPlan() {
        return this.workPlan;
    }

    public void setWorkPlan(WorkPlan workPlan) {
        this.workPlan = workPlan;
    }

    public MilestoneAudit workPlan(WorkPlan workPlan) {
        this.setWorkPlan(workPlan);
        return this;
    }

    public User getAuditor() {
        return this.auditor;
    }

    public void setAuditor(User user) {
        this.auditor = user;
    }

    public MilestoneAudit auditor(User user) {
        this.setAuditor(user);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof MilestoneAudit)) {
            return false;
        }
        return getId() != null && getId().equals(((MilestoneAudit) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "MilestoneAudit{" +
            "id=" + getId() +
            ", verifiedMilestone='" + getVerifiedMilestone() + "'" +
            ", isSatisfactory='" + getIsSatisfactory() + "'" +
            ", auditDate='" + getAuditDate() + "'" +
            ", remarks='" + getRemarks() + "'" +
            ", latitude=" + getLatitude() +
            ", longitude=" + getLongitude() +
            "}";
    }
}
