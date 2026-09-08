package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.domain.*; // for static metamodels
import com.divisosoft.spotfix.domain.BudgetLedger;
import com.divisosoft.spotfix.repository.BudgetLedgerRepository;
import com.divisosoft.spotfix.service.criteria.BudgetLedgerCriteria;
import com.divisosoft.spotfix.service.dto.BudgetLedgerDTO;
import com.divisosoft.spotfix.service.mapper.BudgetLedgerMapper;
import jakarta.persistence.criteria.JoinType;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tech.jhipster.service.QueryService;

/**
 * Service for executing complex queries for {@link BudgetLedger} entities in the database.
 * The main input is a {@link BudgetLedgerCriteria} which gets converted to {@link Specification},
 * in a way that all the filters must apply.
 * It returns a {@link Page} of {@link BudgetLedgerDTO} which fulfills the criteria.
 */
@Service
@Transactional(readOnly = true)
public class BudgetLedgerQueryService extends QueryService<BudgetLedger> {

    private static final Logger LOG = LoggerFactory.getLogger(BudgetLedgerQueryService.class);

    private final BudgetLedgerRepository budgetLedgerRepository;

    private final BudgetLedgerMapper budgetLedgerMapper;

    public BudgetLedgerQueryService(BudgetLedgerRepository budgetLedgerRepository, BudgetLedgerMapper budgetLedgerMapper) {
        this.budgetLedgerRepository = budgetLedgerRepository;
        this.budgetLedgerMapper = budgetLedgerMapper;
    }

    /**
     * Return a {@link Page} of {@link BudgetLedgerDTO} which matches the criteria from the database.
     * @param criteria The object which holds all the filters, which the entities should match.
     * @param page The page, which should be returned.
     * @return the matching entities.
     */
    @Transactional(readOnly = true)
    public Page<BudgetLedgerDTO> findByCriteria(BudgetLedgerCriteria criteria, Pageable page) {
        LOG.debug("find by criteria : {}, page: {}", criteria, page);
        final Specification<BudgetLedger> specification = createSpecification(criteria);
        return budgetLedgerRepository.findAll(specification, page).map(budgetLedgerMapper::toDto);
    }

    /**
     * Return the number of matching entities in the database.
     * @param criteria The object which holds all the filters, which the entities should match.
     * @return the number of matching entities.
     */
    @Transactional(readOnly = true)
    public long countByCriteria(BudgetLedgerCriteria criteria) {
        LOG.debug("count by criteria : {}", criteria);
        final Specification<BudgetLedger> specification = createSpecification(criteria);
        return budgetLedgerRepository.count(specification);
    }

    /**
     * Function to convert {@link BudgetLedgerCriteria} to a {@link Specification}
     * @param criteria The object which holds all the filters, which the entities should match.
     * @return the matching {@link Specification} of the entity.
     */
    protected Specification<BudgetLedger> createSpecification(BudgetLedgerCriteria criteria) {
        Specification<BudgetLedger> specification = Specification.unrestricted();
        specification = specification.and((root, query, builder) -> {
            if (Long.class != query.getResultType()) {
                root.fetch(BudgetLedger_.workPlan, JoinType.LEFT);
            }
            return null;
        });
        if (criteria != null) {
            // This has to be called first, because the distinct method returns null
            specification = specification.and(
                Specification.allOf(
                    Boolean.TRUE.equals(criteria.getDistinct()) ? distinct(criteria.getDistinct()) : Specification.unrestricted(),
                    buildRangeSpecification(criteria.getId(), BudgetLedger_.id),
                    buildSpecification(criteria.getFundSource(), BudgetLedger_.fundSource),
                    buildStringSpecification(criteria.getSanctionOrderNumber(), BudgetLedger_.sanctionOrderNumber),
                    buildRangeSpecification(criteria.getAllocatedAmount(), BudgetLedger_.allocatedAmount),
                    buildRangeSpecification(criteria.getDisbursedAmount(), BudgetLedger_.disbursedAmount),
                    buildRangeSpecification(criteria.getTransactionDate(), BudgetLedger_.transactionDate),
                    buildStringSpecification(criteria.getContractorName(), BudgetLedger_.contractorName),
                    buildStringSpecification(criteria.getContractorPanOrGstin(), BudgetLedger_.contractorPanOrGstin),
                    buildStringSpecification(criteria.getInvoiceUrl(), BudgetLedger_.invoiceUrl),
                    buildSpecification(criteria.getWorkPlanId(), root -> root.join(BudgetLedger_.workPlan, JoinType.LEFT).get(WorkPlan_.id))
                )
            );
        }
        return specification;
    }
}
