package com.divisosoft.spotfix.service.dto;

import jakarta.persistence.Lob;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.time.Instant;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.MilestoneAudit} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class MilestoneAuditDTO implements Serializable {

    private Long id;

    @NotNull
    @Size(max = 100)
    private String verifiedMilestone;

    @NotNull
    private Boolean isSatisfactory;

    @NotNull
    private Instant auditDate;

    @Lob
    private String remarks;

    @DecimalMin(value = "-90")
    @DecimalMax(value = "90")
    private Double latitude;

    @DecimalMin(value = "-180")
    @DecimalMax(value = "180")
    private Double longitude;

    @NotNull
    private WorkPlanDTO workPlan;

    @NotNull
    private UserDTO auditor;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getVerifiedMilestone() {
        return verifiedMilestone;
    }

    public void setVerifiedMilestone(String verifiedMilestone) {
        this.verifiedMilestone = verifiedMilestone;
    }

    public Boolean getIsSatisfactory() {
        return isSatisfactory;
    }

    public void setIsSatisfactory(Boolean isSatisfactory) {
        this.isSatisfactory = isSatisfactory;
    }

    public Instant getAuditDate() {
        return auditDate;
    }

    public void setAuditDate(Instant auditDate) {
        this.auditDate = auditDate;
    }

    public String getRemarks() {
        return remarks;
    }

    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }

    public Double getLatitude() {
        return latitude;
    }

    public void setLatitude(Double latitude) {
        this.latitude = latitude;
    }

    public Double getLongitude() {
        return longitude;
    }

    public void setLongitude(Double longitude) {
        this.longitude = longitude;
    }

    public WorkPlanDTO getWorkPlan() {
        return workPlan;
    }

    public void setWorkPlan(WorkPlanDTO workPlan) {
        this.workPlan = workPlan;
    }

    public UserDTO getAuditor() {
        return auditor;
    }

    public void setAuditor(UserDTO auditor) {
        this.auditor = auditor;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof MilestoneAuditDTO)) {
            return false;
        }

        MilestoneAuditDTO milestoneAuditDTO = (MilestoneAuditDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, milestoneAuditDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "MilestoneAuditDTO{" +
            "id=" + getId() +
            ", verifiedMilestone='" + getVerifiedMilestone() + "'" +
            ", isSatisfactory='" + getIsSatisfactory() + "'" +
            ", auditDate='" + getAuditDate() + "'" +
            ", remarks='" + getRemarks() + "'" +
            ", latitude=" + getLatitude() +
            ", longitude=" + getLongitude() +
            ", workPlan=" + getWorkPlan() +
            ", auditor=" + getAuditor() +
            "}";
    }
}
