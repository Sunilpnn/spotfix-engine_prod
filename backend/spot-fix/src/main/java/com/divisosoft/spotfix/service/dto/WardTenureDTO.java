package com.divisosoft.spotfix.service.dto;

import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.time.LocalDate;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.WardTenure} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WardTenureDTO implements Serializable {

    private Long id;

    @NotNull
    private LocalDate startDate;

    private LocalDate endDate;

    @NotNull
    private Integer electionYear;

    @NotNull
    private Boolean active;

    @NotNull
    private WardDTO ward;

    @NotNull
    private UserDTO member;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public LocalDate getStartDate() {
        return startDate;
    }

    public void setStartDate(LocalDate startDate) {
        this.startDate = startDate;
    }

    public LocalDate getEndDate() {
        return endDate;
    }

    public void setEndDate(LocalDate endDate) {
        this.endDate = endDate;
    }

    public Integer getElectionYear() {
        return electionYear;
    }

    public void setElectionYear(Integer electionYear) {
        this.electionYear = electionYear;
    }

    public Boolean getActive() {
        return active;
    }

    public void setActive(Boolean active) {
        this.active = active;
    }

    public WardDTO getWard() {
        return ward;
    }

    public void setWard(WardDTO ward) {
        this.ward = ward;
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
        if (!(o instanceof WardTenureDTO)) {
            return false;
        }

        WardTenureDTO wardTenureDTO = (WardTenureDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, wardTenureDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WardTenureDTO{" +
            "id=" + getId() +
            ", startDate='" + getStartDate() + "'" +
            ", endDate='" + getEndDate() + "'" +
            ", electionYear=" + getElectionYear() +
            ", active='" + getActive() + "'" +
            ", ward=" + getWard() +
            ", member=" + getMember() +
            "}";
    }
}
