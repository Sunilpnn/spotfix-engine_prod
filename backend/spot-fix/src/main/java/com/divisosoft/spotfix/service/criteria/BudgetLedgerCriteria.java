package com.divisosoft.spotfix.service.criteria;

import com.divisosoft.spotfix.domain.enumeration.FundSource;
import java.io.Serial;
import java.io.Serializable;
import java.util.Objects;
import java.util.Optional;
import org.springdoc.core.annotations.ParameterObject;
import tech.jhipster.service.Criteria;
import tech.jhipster.service.filter.*;

/**
 * Criteria class for the {@link com.divisosoft.spotfix.domain.BudgetLedger} entity. This class is used
 * in {@link com.divisosoft.spotfix.web.rest.BudgetLedgerResource} to receive all the possible filtering options from
 * the Http GET request parameters.
 * For example the following could be a valid request:
 * {@code /budget-ledgers?id.greaterThan=5&attr1.contains=something&attr2.specified=false}
 * As Spring is unable to properly convert the types, unless specific {@link Filter} class are used, we need to use
 * fix type specific filters.
 */
@ParameterObject
@SuppressWarnings("common-java:DuplicatedBlocks")
public class BudgetLedgerCriteria implements Serializable, Criteria {

    /**
     * Class for filtering FundSource
     */
    public static class FundSourceFilter extends Filter<FundSource> {

        public FundSourceFilter() {}

        public FundSourceFilter(FundSourceFilter filter) {
            super(filter);
        }

        @Override
        public FundSourceFilter copy() {
            return new FundSourceFilter(this);
        }
    }

    @Serial
    private static final long serialVersionUID = 1L;

    private LongFilter id;

    private FundSourceFilter fundSource;

    private StringFilter sanctionOrderNumber;

    private BigDecimalFilter allocatedAmount;

    private BigDecimalFilter disbursedAmount;

    private InstantFilter transactionDate;

    private StringFilter contractorName;

    private StringFilter contractorPanOrGstin;

    private StringFilter invoiceUrl;

    private LongFilter workPlanId;

    private Boolean distinct;

    public BudgetLedgerCriteria() {}

    public BudgetLedgerCriteria(BudgetLedgerCriteria other) {
        this.id = other.optionalId().map(LongFilter::copy).orElse(null);
        this.fundSource = other.optionalFundSource().map(FundSourceFilter::copy).orElse(null);
        this.sanctionOrderNumber = other.optionalSanctionOrderNumber().map(StringFilter::copy).orElse(null);
        this.allocatedAmount = other.optionalAllocatedAmount().map(BigDecimalFilter::copy).orElse(null);
        this.disbursedAmount = other.optionalDisbursedAmount().map(BigDecimalFilter::copy).orElse(null);
        this.transactionDate = other.optionalTransactionDate().map(InstantFilter::copy).orElse(null);
        this.contractorName = other.optionalContractorName().map(StringFilter::copy).orElse(null);
        this.contractorPanOrGstin = other.optionalContractorPanOrGstin().map(StringFilter::copy).orElse(null);
        this.invoiceUrl = other.optionalInvoiceUrl().map(StringFilter::copy).orElse(null);
        this.workPlanId = other.optionalWorkPlanId().map(LongFilter::copy).orElse(null);
        this.distinct = other.distinct;
    }

    @Override
    public BudgetLedgerCriteria copy() {
        return new BudgetLedgerCriteria(this);
    }

    public LongFilter getId() {
        return id;
    }

    public Optional<LongFilter> optionalId() {
        return Optional.ofNullable(id);
    }

    public LongFilter id() {
        if (id == null) {
            setId(new LongFilter());
        }
        return id;
    }

    public void setId(LongFilter id) {
        this.id = id;
    }

    public FundSourceFilter getFundSource() {
        return fundSource;
    }

    public Optional<FundSourceFilter> optionalFundSource() {
        return Optional.ofNullable(fundSource);
    }

    public FundSourceFilter fundSource() {
        if (fundSource == null) {
            setFundSource(new FundSourceFilter());
        }
        return fundSource;
    }

    public void setFundSource(FundSourceFilter fundSource) {
        this.fundSource = fundSource;
    }

    public StringFilter getSanctionOrderNumber() {
        return sanctionOrderNumber;
    }

    public Optional<StringFilter> optionalSanctionOrderNumber() {
        return Optional.ofNullable(sanctionOrderNumber);
    }

    public StringFilter sanctionOrderNumber() {
        if (sanctionOrderNumber == null) {
            setSanctionOrderNumber(new StringFilter());
        }
        return sanctionOrderNumber;
    }

    public void setSanctionOrderNumber(StringFilter sanctionOrderNumber) {
        this.sanctionOrderNumber = sanctionOrderNumber;
    }

    public BigDecimalFilter getAllocatedAmount() {
        return allocatedAmount;
    }

    public Optional<BigDecimalFilter> optionalAllocatedAmount() {
        return Optional.ofNullable(allocatedAmount);
    }

    public BigDecimalFilter allocatedAmount() {
        if (allocatedAmount == null) {
            setAllocatedAmount(new BigDecimalFilter());
        }
        return allocatedAmount;
    }

    public void setAllocatedAmount(BigDecimalFilter allocatedAmount) {
        this.allocatedAmount = allocatedAmount;
    }

    public BigDecimalFilter getDisbursedAmount() {
        return disbursedAmount;
    }

    public Optional<BigDecimalFilter> optionalDisbursedAmount() {
        return Optional.ofNullable(disbursedAmount);
    }

    public BigDecimalFilter disbursedAmount() {
        if (disbursedAmount == null) {
            setDisbursedAmount(new BigDecimalFilter());
        }
        return disbursedAmount;
    }

    public void setDisbursedAmount(BigDecimalFilter disbursedAmount) {
        this.disbursedAmount = disbursedAmount;
    }

    public InstantFilter getTransactionDate() {
        return transactionDate;
    }

    public Optional<InstantFilter> optionalTransactionDate() {
        return Optional.ofNullable(transactionDate);
    }

    public InstantFilter transactionDate() {
        if (transactionDate == null) {
            setTransactionDate(new InstantFilter());
        }
        return transactionDate;
    }

    public void setTransactionDate(InstantFilter transactionDate) {
        this.transactionDate = transactionDate;
    }

    public StringFilter getContractorName() {
        return contractorName;
    }

    public Optional<StringFilter> optionalContractorName() {
        return Optional.ofNullable(contractorName);
    }

    public StringFilter contractorName() {
        if (contractorName == null) {
            setContractorName(new StringFilter());
        }
        return contractorName;
    }

    public void setContractorName(StringFilter contractorName) {
        this.contractorName = contractorName;
    }

    public StringFilter getContractorPanOrGstin() {
        return contractorPanOrGstin;
    }

    public Optional<StringFilter> optionalContractorPanOrGstin() {
        return Optional.ofNullable(contractorPanOrGstin);
    }

    public StringFilter contractorPanOrGstin() {
        if (contractorPanOrGstin == null) {
            setContractorPanOrGstin(new StringFilter());
        }
        return contractorPanOrGstin;
    }

    public void setContractorPanOrGstin(StringFilter contractorPanOrGstin) {
        this.contractorPanOrGstin = contractorPanOrGstin;
    }

    public StringFilter getInvoiceUrl() {
        return invoiceUrl;
    }

    public Optional<StringFilter> optionalInvoiceUrl() {
        return Optional.ofNullable(invoiceUrl);
    }

    public StringFilter invoiceUrl() {
        if (invoiceUrl == null) {
            setInvoiceUrl(new StringFilter());
        }
        return invoiceUrl;
    }

    public void setInvoiceUrl(StringFilter invoiceUrl) {
        this.invoiceUrl = invoiceUrl;
    }

    public LongFilter getWorkPlanId() {
        return workPlanId;
    }

    public Optional<LongFilter> optionalWorkPlanId() {
        return Optional.ofNullable(workPlanId);
    }

    public LongFilter workPlanId() {
        if (workPlanId == null) {
            setWorkPlanId(new LongFilter());
        }
        return workPlanId;
    }

    public void setWorkPlanId(LongFilter workPlanId) {
        this.workPlanId = workPlanId;
    }

    public Boolean getDistinct() {
        return distinct;
    }

    public Optional<Boolean> optionalDistinct() {
        return Optional.ofNullable(distinct);
    }

    public Boolean distinct() {
        if (distinct == null) {
            setDistinct(true);
        }
        return distinct;
    }

    public void setDistinct(Boolean distinct) {
        this.distinct = distinct;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (o == null || getClass() != o.getClass()) {
            return false;
        }
        final BudgetLedgerCriteria that = (BudgetLedgerCriteria) o;
        return (
            Objects.equals(id, that.id) &&
            Objects.equals(fundSource, that.fundSource) &&
            Objects.equals(sanctionOrderNumber, that.sanctionOrderNumber) &&
            Objects.equals(allocatedAmount, that.allocatedAmount) &&
            Objects.equals(disbursedAmount, that.disbursedAmount) &&
            Objects.equals(transactionDate, that.transactionDate) &&
            Objects.equals(contractorName, that.contractorName) &&
            Objects.equals(contractorPanOrGstin, that.contractorPanOrGstin) &&
            Objects.equals(invoiceUrl, that.invoiceUrl) &&
            Objects.equals(workPlanId, that.workPlanId) &&
            Objects.equals(distinct, that.distinct)
        );
    }

    @Override
    public int hashCode() {
        return Objects.hash(
            id,
            fundSource,
            sanctionOrderNumber,
            allocatedAmount,
            disbursedAmount,
            transactionDate,
            contractorName,
            contractorPanOrGstin,
            invoiceUrl,
            workPlanId,
            distinct
        );
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "BudgetLedgerCriteria{" +
            optionalId().map(f -> "id=" + f + ", ").orElse("") +
            optionalFundSource().map(f -> "fundSource=" + f + ", ").orElse("") +
            optionalSanctionOrderNumber().map(f -> "sanctionOrderNumber=" + f + ", ").orElse("") +
            optionalAllocatedAmount().map(f -> "allocatedAmount=" + f + ", ").orElse("") +
            optionalDisbursedAmount().map(f -> "disbursedAmount=" + f + ", ").orElse("") +
            optionalTransactionDate().map(f -> "transactionDate=" + f + ", ").orElse("") +
            optionalContractorName().map(f -> "contractorName=" + f + ", ").orElse("") +
            optionalContractorPanOrGstin().map(f -> "contractorPanOrGstin=" + f + ", ").orElse("") +
            optionalInvoiceUrl().map(f -> "invoiceUrl=" + f + ", ").orElse("") +
            optionalWorkPlanId().map(f -> "workPlanId=" + f + ", ").orElse("") +
            optionalDistinct().map(f -> "distinct=" + f + ", ").orElse("") +
        "}";
    }
}
