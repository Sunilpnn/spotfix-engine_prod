package com.divisosoft.spotfix.domain;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serial;
import java.io.Serializable;

/**
 * A Ward.
 */
@Entity
@Table(name = "ward")
@SuppressWarnings("common-java:DuplicatedBlocks")
public class Ward implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Min(value = 1)
    @Max(value = 50)
    @Column(name = "ward_number", nullable = false)
    private Integer wardNumber;

    @NotNull
    @Size(max = 100)
    @Column(name = "name", length = 100, nullable = false)
    private String name;

    @NotNull
    @Column(name = "delimitation_year", nullable = false)
    private Integer delimitationYear;

    @Min(value = 0)
    @Column(name = "total_voters")
    private Integer totalVoters;

    @Size(max = 5000)
    @Column(name = "description", columnDefinition = "text")

    private String description;

    @ManyToOne(optional = false)
    @NotNull
    private GramaPanchayat panchayat;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public Ward id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Integer getWardNumber() {
        return this.wardNumber;
    }

    public Ward wardNumber(Integer wardNumber) {
        this.setWardNumber(wardNumber);
        return this;
    }

    public void setWardNumber(Integer wardNumber) {
        this.wardNumber = wardNumber;
    }

    public String getName() {
        return this.name;
    }

    public Ward name(String name) {
        this.setName(name);
        return this;
    }

    public void setName(String name) {
        this.name = name;
    }

    public Integer getDelimitationYear() {
        return this.delimitationYear;
    }

    public Ward delimitationYear(Integer delimitationYear) {
        this.setDelimitationYear(delimitationYear);
        return this;
    }

    public void setDelimitationYear(Integer delimitationYear) {
        this.delimitationYear = delimitationYear;
    }

    public Integer getTotalVoters() {
        return this.totalVoters;
    }

    public Ward totalVoters(Integer totalVoters) {
        this.setTotalVoters(totalVoters);
        return this;
    }

    public void setTotalVoters(Integer totalVoters) {
        this.totalVoters = totalVoters;
    }

    public String getDescription() {
        return this.description;
    }

    public Ward description(String description) {
        this.setDescription(description);
        return this;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public GramaPanchayat getPanchayat() {
        return this.panchayat;
    }

    public void setPanchayat(GramaPanchayat gramaPanchayat) {
        this.panchayat = gramaPanchayat;
    }

    public Ward panchayat(GramaPanchayat gramaPanchayat) {
        this.setPanchayat(gramaPanchayat);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof Ward)) {
            return false;
        }
        return getId() != null && getId().equals(((Ward) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "Ward{" +
            "id=" + getId() +
            ", wardNumber=" + getWardNumber() +
            ", name='" + getName() + "'" +
            ", delimitationYear=" + getDelimitationYear() +
            ", totalVoters=" + getTotalVoters() +
            ", description='" + getDescription() + "'" +
            "}";
    }
}
