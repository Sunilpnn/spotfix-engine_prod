package com.divisosoft.spotfix.domain;

import com.divisosoft.spotfix.domain.enumeration.FundSource;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serial;
import java.io.Serializable;
import java.math.BigDecimal;
import java.time.Instant;

/**
 * A BudgetLedger.
 */
@Entity
@Table(name = "budget_ledger")
@SuppressWarnings("common-java:DuplicatedBlocks")
public class BudgetLedger implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Enumerated(EnumType.STRING)
    @Column(name = "fund_source", nullable = false)
    private FundSource fundSource;

    @NotNull
    @Size(max = 100)
    @Column(name = "sanction_order_number", length = 100, nullable = false)
    private String sanctionOrderNumber;

    @NotNull
    @DecimalMin(value = "0")
    @Column(name = "allocated_amount", precision = 21, scale = 2, nullable = false)
    private BigDecimal allocatedAmount;

    @DecimalMin(value = "0")
    @Column(name = "disbursed_amount", precision = 21, scale = 2)
    private BigDecimal disbursedAmount;

    @NotNull
    @Column(name = "transaction_date", nullable = false)
    private Instant transactionDate;

    @Size(max = 150)
    @Column(name = "contractor_name", length = 150)
    private String contractorName;

    @Size(max = 20)
    @Column(name = "contractor_pan_or_gstin", length = 20)
    private String contractorPanOrGstin;

    @Size(max = 500)
    @Column(name = "invoice_url", length = 500)
    private String invoiceUrl;

    @ManyToOne(optional = false)
    @NotNull
    @JsonIgnoreProperties(value = { "ticket", "wardProposal", "department", "wardBudgetAllocation" }, allowSetters = true)
    private WorkPlan workPlan;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public BudgetLedger id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public FundSource getFundSource() {
        return this.fundSource;
    }

    public BudgetLedger fundSource(FundSource fundSource) {
        this.setFundSource(fundSource);
        return this;
    }

    public void setFundSource(FundSource fundSource) {
        this.fundSource = fundSource;
    }

    public String getSanctionOrderNumber() {
        return this.sanctionOrderNumber;
    }

    public BudgetLedger sanctionOrderNumber(String sanctionOrderNumber) {
        this.setSanctionOrderNumber(sanctionOrderNumber);
        return this;
    }

    public void setSanctionOrderNumber(String sanctionOrderNumber) {
        this.sanctionOrderNumber = sanctionOrderNumber;
    }

    public BigDecimal getAllocatedAmount() {
        return this.allocatedAmount;
    }

    public BudgetLedger allocatedAmount(BigDecimal allocatedAmount) {
        this.setAllocatedAmount(allocatedAmount);
        return this;
    }

    public void setAllocatedAmount(BigDecimal allocatedAmount) {
        this.allocatedAmount = allocatedAmount;
    }

    public BigDecimal getDisbursedAmount() {
        return this.disbursedAmount;
    }

    public BudgetLedger disbursedAmount(BigDecimal disbursedAmount) {
        this.setDisbursedAmount(disbursedAmount);
        return this;
    }

    public void setDisbursedAmount(BigDecimal disbursedAmount) {
        this.disbursedAmount = disbursedAmount;
    }

    public Instant getTransactionDate() {
        return this.transactionDate;
    }

    public BudgetLedger transactionDate(Instant transactionDate) {
        this.setTransactionDate(transactionDate);
        return this;
    }

    public void setTransactionDate(Instant transactionDate) {
        this.transactionDate = transactionDate;
    }

    public String getContractorName() {
        return this.contractorName;
    }

    public BudgetLedger contractorName(String contractorName) {
        this.setContractorName(contractorName);
        return this;
    }

    public void setContractorName(String contractorName) {
        this.contractorName = contractorName;
    }

    public String getContractorPanOrGstin() {
        return this.contractorPanOrGstin;
    }

    public BudgetLedger contractorPanOrGstin(String contractorPanOrGstin) {
        this.setContractorPanOrGstin(contractorPanOrGstin);
        return this;
    }

    public void setContractorPanOrGstin(String contractorPanOrGstin) {
        this.contractorPanOrGstin = contractorPanOrGstin;
    }

    public String getInvoiceUrl() {
        return this.invoiceUrl;
    }

    public BudgetLedger invoiceUrl(String invoiceUrl) {
        this.setInvoiceUrl(invoiceUrl);
        return this;
    }

    public void setInvoiceUrl(String invoiceUrl) {
        this.invoiceUrl = invoiceUrl;
    }

    public WorkPlan getWorkPlan() {
        return this.workPlan;
    }

    public void setWorkPlan(WorkPlan workPlan) {
        this.workPlan = workPlan;
    }

    public BudgetLedger workPlan(WorkPlan workPlan) {
        this.setWorkPlan(workPlan);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof BudgetLedger)) {
            return false;
        }
        return getId() != null && getId().equals(((BudgetLedger) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "BudgetLedger{" +
            "id=" + getId() +
            ", fundSource='" + getFundSource() + "'" +
            ", sanctionOrderNumber='" + getSanctionOrderNumber() + "'" +
            ", allocatedAmount=" + getAllocatedAmount() +
            ", disbursedAmount=" + getDisbursedAmount() +
            ", transactionDate='" + getTransactionDate() + "'" +
            ", contractorName='" + getContractorName() + "'" +
            ", contractorPanOrGstin='" + getContractorPanOrGstin() + "'" +
            ", invoiceUrl='" + getInvoiceUrl() + "'" +
            "}";
    }
}
