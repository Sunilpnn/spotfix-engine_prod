package com.divisosoft.spotfix.service.dto;

import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.GramaPanchayat} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class GramaPanchayatDTO implements Serializable {

    private Long id;

    @NotNull
    @Size(max = 100)
    private String name;

    @NotNull
    @Size(max = 20)
    private String lsgdCode;

    @NotNull
    @Size(max = 50)
    private String district;

    @Size(max = 50)
    private String block;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getLsgdCode() {
        return lsgdCode;
    }

    public void setLsgdCode(String lsgdCode) {
        this.lsgdCode = lsgdCode;
    }

    public String getDistrict() {
        return district;
    }

    public void setDistrict(String district) {
        this.district = district;
    }

    public String getBlock() {
        return block;
    }

    public void setBlock(String block) {
        this.block = block;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof GramaPanchayatDTO)) {
            return false;
        }

        GramaPanchayatDTO gramaPanchayatDTO = (GramaPanchayatDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, gramaPanchayatDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "GramaPanchayatDTO{" +
            "id=" + getId() +
            ", name='" + getName() + "'" +
            ", lsgdCode='" + getLsgdCode() + "'" +
            ", district='" + getDistrict() + "'" +
            ", block='" + getBlock() + "'" +
            "}";
    }
}
