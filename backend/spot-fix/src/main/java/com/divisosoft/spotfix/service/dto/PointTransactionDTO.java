package com.divisosoft.spotfix.service.dto;

import com.divisosoft.spotfix.domain.enumeration.PointReason;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.time.Instant;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.PointTransaction} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class PointTransactionDTO implements Serializable {

    private Long id;

    @NotNull
    private Integer points;

    @NotNull
    private PointReason reason;

    @NotNull
    private Instant earnedDate;

    private Long referenceId;

    @NotNull
    private UserDTO user;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Integer getPoints() {
        return points;
    }

    public void setPoints(Integer points) {
        this.points = points;
    }

    public PointReason getReason() {
        return reason;
    }

    public void setReason(PointReason reason) {
        this.reason = reason;
    }

    public Instant getEarnedDate() {
        return earnedDate;
    }

    public void setEarnedDate(Instant earnedDate) {
        this.earnedDate = earnedDate;
    }

    public Long getReferenceId() {
        return referenceId;
    }

    public void setReferenceId(Long referenceId) {
        this.referenceId = referenceId;
    }

    public UserDTO getUser() {
        return user;
    }

    public void setUser(UserDTO user) {
        this.user = user;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof PointTransactionDTO)) {
            return false;
        }

        PointTransactionDTO pointTransactionDTO = (PointTransactionDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, pointTransactionDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "PointTransactionDTO{" +
            "id=" + getId() +
            ", points=" + getPoints() +
            ", reason='" + getReason() + "'" +
            ", earnedDate='" + getEarnedDate() + "'" +
            ", referenceId=" + getReferenceId() +
            ", user=" + getUser() +
            "}";
    }
}
