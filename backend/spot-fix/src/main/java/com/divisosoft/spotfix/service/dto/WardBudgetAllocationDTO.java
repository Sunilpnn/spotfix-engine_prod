package com.divisosoft.spotfix.service.dto;

import com.divisosoft.spotfix.domain.enumeration.FundSource;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.WardBudgetAllocation} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class WardBudgetAllocationDTO implements Serializable {

    private Long id;

    @NotNull
    @Size(max = 10)
    private String financialYear;

    @NotNull
    @Size(max = 150)
    private String schemeName;

    @NotNull
    @DecimalMin(value = "0")
    private BigDecimal allocatedAmount;

    @DecimalMin(value = "0")
    private BigDecimal expendedAmount;

    @NotNull
    private FundSource fundSource;

    @NotNull
    private WardDTO ward;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getFinancialYear() {
        return financialYear;
    }

    public void setFinancialYear(String financialYear) {
        this.financialYear = financialYear;
    }

    public String getSchemeName() {
        return schemeName;
    }

    public void setSchemeName(String schemeName) {
        this.schemeName = schemeName;
    }

    public BigDecimal getAllocatedAmount() {
        return allocatedAmount;
    }

    public void setAllocatedAmount(BigDecimal allocatedAmount) {
        this.allocatedAmount = allocatedAmount;
    }

    public BigDecimal getExpendedAmount() {
        return expendedAmount;
    }

    public void setExpendedAmount(BigDecimal expendedAmount) {
        this.expendedAmount = expendedAmount;
    }

    public FundSource getFundSource() {
        return fundSource;
    }

    public void setFundSource(FundSource fundSource) {
        this.fundSource = fundSource;
    }

    public WardDTO getWard() {
        return ward;
    }

    public void setWard(WardDTO ward) {
        this.ward = ward;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof WardBudgetAllocationDTO)) {
            return false;
        }

        WardBudgetAllocationDTO wardBudgetAllocationDTO = (WardBudgetAllocationDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, wardBudgetAllocationDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "WardBudgetAllocationDTO{" +
            "id=" + getId() +
            ", financialYear='" + getFinancialYear() + "'" +
            ", schemeName='" + getSchemeName() + "'" +
            ", allocatedAmount=" + getAllocatedAmount() +
            ", expendedAmount=" + getExpendedAmount() +
            ", fundSource='" + getFundSource() + "'" +
            ", ward=" + getWard() +
            "}";
    }
}
