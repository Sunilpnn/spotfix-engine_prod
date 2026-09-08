package com.divisosoft.spotfix.domain;

import com.divisosoft.spotfix.domain.enumeration.FundSource;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serial;
import java.io.Serializable;
import java.math.BigDecimal;

/**
 * A WardBudgetAllocation.
 */
@Entity
@Table(name = "ward_budget_allocation")
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WardBudgetAllocation implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Size(max = 10)
    @Column(name = "financial_year", length = 10, nullable = false)
    private String financialYear;

    @NotNull
    @Size(max = 150)
    @Column(name = "scheme_name", length = 150, nullable = false)
    private String schemeName;

    @NotNull
    @DecimalMin(value = "0")
    @Column(name = "allocated_amount", precision = 21, scale = 2, nullable = false)
    private BigDecimal allocatedAmount;

    @DecimalMin(value = "0")
    @Column(name = "expended_amount", precision = 21, scale = 2)
    private BigDecimal expendedAmount;

    @NotNull
    @Enumerated(EnumType.STRING)
    @Column(name = "fund_source", nullable = false)
    private FundSource fundSource;

    @ManyToOne(optional = false)
    @NotNull
    @JsonIgnoreProperties(value = { "panchayat" }, allowSetters = true)
    private Ward ward;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public WardBudgetAllocation id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getFinancialYear() {
        return this.financialYear;
    }

    public WardBudgetAllocation financialYear(String financialYear) {
        this.setFinancialYear(financialYear);
        return this;
    }

    public void setFinancialYear(String financialYear) {
        this.financialYear = financialYear;
    }

    public String getSchemeName() {
        return this.schemeName;
    }

    public WardBudgetAllocation schemeName(String schemeName) {
        this.setSchemeName(schemeName);
        return this;
    }

    public void setSchemeName(String schemeName) {
        this.schemeName = schemeName;
    }

    public BigDecimal getAllocatedAmount() {
        return this.allocatedAmount;
    }

    public WardBudgetAllocation allocatedAmount(BigDecimal allocatedAmount) {
        this.setAllocatedAmount(allocatedAmount);
        return this;
    }

    public void setAllocatedAmount(BigDecimal allocatedAmount) {
        this.allocatedAmount = allocatedAmount;
    }

    public BigDecimal getExpendedAmount() {
        return this.expendedAmount;
    }

    public WardBudgetAllocation expendedAmount(BigDecimal expendedAmount) {
        this.setExpendedAmount(expendedAmount);
        return this;
    }

    public void setExpendedAmount(BigDecimal expendedAmount) {
        this.expendedAmount = expendedAmount;
    }

    public FundSource getFundSource() {
        return this.fundSource;
    }

    public WardBudgetAllocation fundSource(FundSource fundSource) {
        this.setFundSource(fundSource);
        return this;
    }

    public void setFundSource(FundSource fundSource) {
        this.fundSource = fundSource;
    }

    public Ward getWard() {
        return this.ward;
    }

    public void setWard(Ward ward) {
        this.ward = ward;
    }

    public WardBudgetAllocation ward(Ward ward) {
        this.setWard(ward);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof WardBudgetAllocation)) {
            return false;
        }
        return getId() != null && getId().equals(((WardBudgetAllocation) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WardBudgetAllocation{" +
            "id=" + getId() +
            ", financialYear='" + getFinancialYear() + "'" +
            ", schemeName='" + getSchemeName() + "'" +
            ", allocatedAmount=" + getAllocatedAmount() +
            ", expendedAmount=" + getExpendedAmount() +
            ", fundSource='" + getFundSource() + "'" +
            "}";
    }
}
