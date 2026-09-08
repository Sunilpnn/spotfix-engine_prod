package com.divisosoft.spotfix.service.dto;

import jakarta.persistence.Lob;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.Ward} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WardDTO implements Serializable {

    private Long id;

    @NotNull
    @Min(value = 1)
    @Max(value = 50)
    private Integer wardNumber;

    @NotNull
    @Size(max = 100)
    private String name;

    @NotNull
    private Integer delimitationYear;

    @Min(value = 0)
    private Integer totalVoters;

    @Lob
    private String description;

    @NotNull
    private GramaPanchayatDTO panchayat;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Integer getWardNumber() {
        return wardNumber;
    }

    public void setWardNumber(Integer wardNumber) {
        this.wardNumber = wardNumber;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public Integer getDelimitationYear() {
        return delimitationYear;
    }

    public void setDelimitationYear(Integer delimitationYear) {
        this.delimitationYear = delimitationYear;
    }

    public Integer getTotalVoters() {
        return totalVoters;
    }

    public void setTotalVoters(Integer totalVoters) {
        this.totalVoters = totalVoters;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public GramaPanchayatDTO getPanchayat() {
        return panchayat;
    }

    public void setPanchayat(GramaPanchayatDTO panchayat) {
        this.panchayat = panchayat;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof WardDTO)) {
            return false;
        }

        WardDTO wardDTO = (WardDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, wardDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WardDTO{" +
            "id=" + getId() +
            ", wardNumber=" + getWardNumber() +
            ", name='" + getName() + "'" +
            ", delimitationYear=" + getDelimitationYear() +
            ", totalVoters=" + getTotalVoters() +
            ", description='" + getDescription() + "'" +
            ", panchayat=" + getPanchayat() +
            "}";
    }
}
