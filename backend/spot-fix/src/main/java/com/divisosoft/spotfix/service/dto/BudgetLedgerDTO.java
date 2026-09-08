package com.divisosoft.spotfix.service.dto;

import com.divisosoft.spotfix.domain.enumeration.FundSource;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.math.BigDecimal;
import java.time.Instant;
import java.util.Objects;

/**
 * A DTO for the {@link com.divisosoft.spotfix.domain.BudgetLedger} entity.
 */
@SuppressWarnings("common-java:DuplicatedBlocks")
public class BudgetLedgerDTO implements Serializable {

    private Long id;

    @NotNull
    private FundSource fundSource;

    @NotNull
    @Size(max = 100)
    private String sanctionOrderNumber;

    @NotNull
    @DecimalMin(value = "0")
    private BigDecimal allocatedAmount;

    @DecimalMin(value = "0")
    private BigDecimal disbursedAmount;

    @NotNull
    private Instant transactionDate;

    @Size(max = 150)
    private String contractorName;

    @Size(max = 20)
    private String contractorPanOrGstin;

    @Size(max = 500)
    private String invoiceUrl;

    @NotNull
    private WorkPlanDTO workPlan;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public FundSource getFundSource() {
        return fundSource;
    }

    public void setFundSource(FundSource fundSource) {
        this.fundSource = fundSource;
    }

    public String getSanctionOrderNumber() {
        return sanctionOrderNumber;
    }

    public void setSanctionOrderNumber(String sanctionOrderNumber) {
        this.sanctionOrderNumber = sanctionOrderNumber;
    }

    public BigDecimal getAllocatedAmount() {
        return allocatedAmount;
    }

    public void setAllocatedAmount(BigDecimal allocatedAmount) {
        this.allocatedAmount = allocatedAmount;
    }

    public BigDecimal getDisbursedAmount() {
        return disbursedAmount;
    }

    public void setDisbursedAmount(BigDecimal disbursedAmount) {
        this.disbursedAmount = disbursedAmount;
    }

    public Instant getTransactionDate() {
        return transactionDate;
    }

    public void setTransactionDate(Instant transactionDate) {
        this.transactionDate = transactionDate;
    }

    public String getContractorName() {
        return contractorName;
    }

    public void setContractorName(String contractorName) {
        this.contractorName = contractorName;
    }

    public String getContractorPanOrGstin() {
        return contractorPanOrGstin;
    }

    public void setContractorPanOrGstin(String contractorPanOrGstin) {
        this.contractorPanOrGstin = contractorPanOrGstin;
    }

    public String getInvoiceUrl() {
        return invoiceUrl;
    }

    public void setInvoiceUrl(String invoiceUrl) {
        this.invoiceUrl = invoiceUrl;
    }

    public WorkPlanDTO getWorkPlan() {
        return workPlan;
    }

    public void setWorkPlan(WorkPlanDTO workPlan) {
        this.workPlan = workPlan;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof BudgetLedgerDTO)) {
            return false;
        }

        BudgetLedgerDTO budgetLedgerDTO = (BudgetLedgerDTO) o;
        if (this.id == null) {
            return false;
        }
        return Objects.equals(this.id, budgetLedgerDTO.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(this.id);
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "BudgetLedgerDTO{" +
            "id=" + getId() +
            ", fundSource='" + getFundSource() + "'" +
            ", sanctionOrderNumber='" + getSanctionOrderNumber() + "'" +
            ", allocatedAmount=" + getAllocatedAmount() +
            ", disbursedAmount=" + getDisbursedAmount() +
            ", transactionDate='" + getTransactionDate() + "'" +
            ", contractorName='" + getContractorName() + "'" +
            ", contractorPanOrGstin='" + getContractorPanOrGstin() + "'" +
            ", invoiceUrl='" + getInvoiceUrl() + "'" +
            ", workPlan=" + getWorkPlan() +
            "}";
    }
}
