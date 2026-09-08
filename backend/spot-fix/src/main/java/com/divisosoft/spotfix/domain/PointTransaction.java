package com.divisosoft.spotfix.domain;

import com.divisosoft.spotfix.domain.enumeration.PointReason;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serial;
import java.io.Serializable;
import java.time.Instant;

/**
 * A PointTransaction.
 */
@Entity
@Table(name = "point_transaction")
@SuppressWarnings("common-java:DuplicatedBlocks")
public class PointTransaction implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Column(name = "points", nullable = false)
    private Integer points;

    @NotNull
    @Enumerated(EnumType.STRING)
    @Column(name = "reason", nullable = false)
    private PointReason reason;

    @NotNull
    @Column(name = "earned_date", nullable = false)
    private Instant earnedDate;

    @Column(name = "reference_id")
    private Long referenceId;

    @ManyToOne(optional = false)
    @NotNull
    private User user;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public PointTransaction id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Integer getPoints() {
        return this.points;
    }

    public PointTransaction points(Integer points) {
        this.setPoints(points);
        return this;
    }

    public void setPoints(Integer points) {
        this.points = points;
    }

    public PointReason getReason() {
        return this.reason;
    }

    public PointTransaction reason(PointReason reason) {
        this.setReason(reason);
        return this;
    }

    public void setReason(PointReason reason) {
        this.reason = reason;
    }

    public Instant getEarnedDate() {
        return this.earnedDate;
    }

    public PointTransaction earnedDate(Instant earnedDate) {
        this.setEarnedDate(earnedDate);
        return this;
    }

    public void setEarnedDate(Instant earnedDate) {
        this.earnedDate = earnedDate;
    }

    public Long getReferenceId() {
        return this.referenceId;
    }

    public PointTransaction referenceId(Long referenceId) {
        this.setReferenceId(referenceId);
        return this;
    }

    public void setReferenceId(Long referenceId) {
        this.referenceId = referenceId;
    }

    public User getUser() {
        return this.user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public PointTransaction user(User user) {
        this.setUser(user);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof PointTransaction)) {
            return false;
        }
        return getId() != null && getId().equals(((PointTransaction) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "PointTransaction{" +
            "id=" + getId() +
            ", points=" + getPoints() +
            ", reason='" + getReason() + "'" +
            ", earnedDate='" + getEarnedDate() + "'" +
            ", referenceId=" + getReferenceId() +
            "}";
    }
}
