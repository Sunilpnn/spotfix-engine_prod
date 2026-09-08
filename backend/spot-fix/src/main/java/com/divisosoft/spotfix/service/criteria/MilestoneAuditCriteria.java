package com.divisosoft.spotfix.service.criteria;

import java.io.Serial;
import java.io.Serializable;
import java.util.Objects;
import java.util.Optional;
import org.springdoc.core.annotations.ParameterObject;
import tech.jhipster.service.Criteria;
import tech.jhipster.service.filter.*;

/**
 * Criteria class for the {@link com.divisosoft.spotfix.domain.MilestoneAudit} entity. This class is used
 * in {@link com.divisosoft.spotfix.web.rest.MilestoneAuditResource} to receive all the possible filtering options from
 * the Http GET request parameters.
 * For example the following could be a valid request:
 * {@code /milestone-audits?id.greaterThan=5&attr1.contains=something&attr2.specified=false}
 * As Spring is unable to properly convert the types, unless specific {@link Filter} class are used, we need to use
 * fix type specific filters.
 */
@ParameterObject
@SuppressWarnings("common-java:DuplicatedBlocks")
public class MilestoneAuditCriteria implements Serializable, Criteria {

    @Serial
    private static final long serialVersionUID = 1L;

    private LongFilter id;

    private StringFilter verifiedMilestone;

    private BooleanFilter isSatisfactory;

    private InstantFilter auditDate;

    private DoubleFilter latitude;

    private DoubleFilter longitude;

    private LongFilter workPlanId;

    private LongFilter auditorId;

    private Boolean distinct;

    public MilestoneAuditCriteria() {}

    public MilestoneAuditCriteria(MilestoneAuditCriteria other) {
        this.id = other.optionalId().map(LongFilter::copy).orElse(null);
        this.verifiedMilestone = other.optionalVerifiedMilestone().map(StringFilter::copy).orElse(null);
        this.isSatisfactory = other.optionalIsSatisfactory().map(BooleanFilter::copy).orElse(null);
        this.auditDate = other.optionalAuditDate().map(InstantFilter::copy).orElse(null);
        this.latitude = other.optionalLatitude().map(DoubleFilter::copy).orElse(null);
        this.longitude = other.optionalLongitude().map(DoubleFilter::copy).orElse(null);
        this.workPlanId = other.optionalWorkPlanId().map(LongFilter::copy).orElse(null);
        this.auditorId = other.optionalAuditorId().map(LongFilter::copy).orElse(null);
        this.distinct = other.distinct;
    }

    @Override
    public MilestoneAuditCriteria copy() {
        return new MilestoneAuditCriteria(this);
    }

    public LongFilter getId() {
        return id;
    }

    public Optional<LongFilter> optionalId() {
        return Optional.ofNullable(id);
    }

    public LongFilter id() {
        if (id == null) {
            setId(new LongFilter());
        }
        return id;
    }

    public void setId(LongFilter id) {
        this.id = id;
    }

    public StringFilter getVerifiedMilestone() {
        return verifiedMilestone;
    }

    public Optional<StringFilter> optionalVerifiedMilestone() {
        return Optional.ofNullable(verifiedMilestone);
    }

    public StringFilter verifiedMilestone() {
        if (verifiedMilestone == null) {
            setVerifiedMilestone(new StringFilter());
        }
        return verifiedMilestone;
    }

    public void setVerifiedMilestone(StringFilter verifiedMilestone) {
        this.verifiedMilestone = verifiedMilestone;
    }

    public BooleanFilter getIsSatisfactory() {
        return isSatisfactory;
    }

    public Optional<BooleanFilter> optionalIsSatisfactory() {
        return Optional.ofNullable(isSatisfactory);
    }

    public BooleanFilter isSatisfactory() {
        if (isSatisfactory == null) {
            setIsSatisfactory(new BooleanFilter());
        }
        return isSatisfactory;
    }

    public void setIsSatisfactory(BooleanFilter isSatisfactory) {
        this.isSatisfactory = isSatisfactory;
    }

    public InstantFilter getAuditDate() {
        return auditDate;
    }

    public Optional<InstantFilter> optionalAuditDate() {
        return Optional.ofNullable(auditDate);
    }

    public InstantFilter auditDate() {
        if (auditDate == null) {
            setAuditDate(new InstantFilter());
        }
        return auditDate;
    }

    public void setAuditDate(InstantFilter auditDate) {
        this.auditDate = auditDate;
    }

    public DoubleFilter getLatitude() {
        return latitude;
    }

    public Optional<DoubleFilter> optionalLatitude() {
        return Optional.ofNullable(latitude);
    }

    public DoubleFilter latitude() {
        if (latitude == null) {
            setLatitude(new DoubleFilter());
        }
        return latitude;
    }

    public void setLatitude(DoubleFilter latitude) {
        this.latitude = latitude;
    }

    public DoubleFilter getLongitude() {
        return longitude;
    }

    public Optional<DoubleFilter> optionalLongitude() {
        return Optional.ofNullable(longitude);
    }

    public DoubleFilter longitude() {
        if (longitude == null) {
            setLongitude(new DoubleFilter());
        }
        return longitude;
    }

    public void setLongitude(DoubleFilter longitude) {
        this.longitude = longitude;
    }

    public LongFilter getWorkPlanId() {
        return workPlanId;
    }

    public Optional<LongFilter> optionalWorkPlanId() {
        return Optional.ofNullable(workPlanId);
    }

    public LongFilter workPlanId() {
        if (workPlanId == null) {
            setWorkPlanId(new LongFilter());
        }
        return workPlanId;
    }

    public void setWorkPlanId(LongFilter workPlanId) {
        this.workPlanId = workPlanId;
    }

    public LongFilter getAuditorId() {
        return auditorId;
    }

    public Optional<LongFilter> optionalAuditorId() {
        return Optional.ofNullable(auditorId);
    }

    public LongFilter auditorId() {
        if (auditorId == null) {
            setAuditorId(new LongFilter());
        }
        return auditorId;
    }

    public void setAuditorId(LongFilter auditorId) {
        this.auditorId = auditorId;
    }

    public Boolean getDistinct() {
        return distinct;
    }

    public Optional<Boolean> optionalDistinct() {
        return Optional.ofNullable(distinct);
    }

    public Boolean distinct() {
        if (distinct == null) {
            setDistinct(true);
        }
        return distinct;
    }

    public void setDistinct(Boolean distinct) {
        this.distinct = distinct;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (o == null || getClass() != o.getClass()) {
            return false;
        }
        final MilestoneAuditCriteria that = (MilestoneAuditCriteria) o;
        return (
            Objects.equals(id, that.id) &&
            Objects.equals(verifiedMilestone, that.verifiedMilestone) &&
            Objects.equals(isSatisfactory, that.isSatisfactory) &&
            Objects.equals(auditDate, that.auditDate) &&
            Objects.equals(latitude, that.latitude) &&
            Objects.equals(longitude, that.longitude) &&
            Objects.equals(workPlanId, that.workPlanId) &&
            Objects.equals(auditorId, that.auditorId) &&
            Objects.equals(distinct, that.distinct)
        );
    }

    @Override
    public int hashCode() {
        return Objects.hash(id, verifiedMilestone, isSatisfactory, auditDate, latitude, longitude, workPlanId, auditorId, distinct);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "MilestoneAuditCriteria{" +
            optionalId().map(f -> "id=" + f + ", ").orElse("") +
            optionalVerifiedMilestone().map(f -> "verifiedMilestone=" + f + ", ").orElse("") +
            optionalIsSatisfactory().map(f -> "isSatisfactory=" + f + ", ").orElse("") +
            optionalAuditDate().map(f -> "auditDate=" + f + ", ").orElse("") +
            optionalLatitude().map(f -> "latitude=" + f + ", ").orElse("") +
            optionalLongitude().map(f -> "longitude=" + f + ", ").orElse("") +
            optionalWorkPlanId().map(f -> "workPlanId=" + f + ", ").orElse("") +
            optionalAuditorId().map(f -> "auditorId=" + f + ", ").orElse("") +
            optionalDistinct().map(f -> "distinct=" + f + ", ").orElse("") +
        "}";
    }
}
