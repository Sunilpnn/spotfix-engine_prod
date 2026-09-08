package com.divisosoft.spotfix.domain;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serial;
import java.io.Serializable;

/**
 * A GramaPanchayat.
 */
@Entity
@Table(name = "grama_panchayat")
@SuppressWarnings("common-java:DuplicatedBlocks")
public class GramaPanchayat implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Size(max = 100)
    @Column(name = "name", length = 100, nullable = false)
    private String name;

    @NotNull
    @Size(max = 20)
    @Column(name = "lsgd_code", length = 20, nullable = false, unique = true)
    private String lsgdCode;

    @NotNull
    @Size(max = 50)
    @Column(name = "district", length = 50, nullable = false)
    private String district;

    @Size(max = 50)
    @Column(name = "block", length = 50)
    private String block;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public GramaPanchayat id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return this.name;
    }

    public GramaPanchayat name(String name) {
        this.setName(name);
        return this;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getLsgdCode() {
        return this.lsgdCode;
    }

    public GramaPanchayat lsgdCode(String lsgdCode) {
        this.setLsgdCode(lsgdCode);
        return this;
    }

    public void setLsgdCode(String lsgdCode) {
        this.lsgdCode = lsgdCode;
    }

    public String getDistrict() {
        return this.district;
    }

    public GramaPanchayat district(String district) {
        this.setDistrict(district);
        return this;
    }

    public void setDistrict(String district) {
        this.district = district;
    }

    public String getBlock() {
        return this.block;
    }

    public GramaPanchayat block(String block) {
        this.setBlock(block);
        return this;
    }

    public void setBlock(String block) {
        this.block = block;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof GramaPanchayat)) {
            return false;
        }
        return getId() != null && getId().equals(((GramaPanchayat) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "GramaPanchayat{" +
            "id=" + getId() +
            ", name='" + getName() + "'" +
            ", lsgdCode='" + getLsgdCode() + "'" +
            ", district='" + getDistrict() + "'" +
            ", block='" + getBlock() + "'" +
            "}";
    }
}
