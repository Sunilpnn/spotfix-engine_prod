package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.service.dto.BudgetLedgerDTO;
import java.util.Optional;

/**
 * Service Interface for managing {@link com.divisosoft.spotfix.domain.BudgetLedger}.
 */
public interface BudgetLedgerService {
    /**
     * Save a budgetLedger.
     *
     * @param budgetLedgerDTO the entity to save.
     * @return the persisted entity.
     */
    BudgetLedgerDTO save(BudgetLedgerDTO budgetLedgerDTO);

    /**
     * Updates a budgetLedger.
     *
     * @param budgetLedgerDTO the entity to update.
     * @return the persisted entity.
     */
    BudgetLedgerDTO update(BudgetLedgerDTO budgetLedgerDTO);

    /**
     * Partially updates a budgetLedger.
     *
     * @param budgetLedgerDTO the entity to update partially.
     * @return the persisted entity.
     */
    Optional<BudgetLedgerDTO> partialUpdate(BudgetLedgerDTO budgetLedgerDTO);

    /**
     * Get the "id" budgetLedger.
     *
     * @param id the id of the entity.
     * @return the entity.
     */
    Optional<BudgetLedgerDTO> findOne(Long id);

    /**
     * Delete the "id" budgetLedger.
     *
     * @param id the id of the entity.
     */
    void delete(Long id);
}
