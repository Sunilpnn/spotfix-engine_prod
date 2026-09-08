package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.service.dto.WardBudgetAllocationDTO;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service Interface for managing {@link com.divisosoft.spotfix.domain.WardBudgetAllocation}.
 */
public interface WardBudgetAllocationService {
    /**
     * Save a wardBudgetAllocation.
     *
     * @param wardBudgetAllocationDTO the entity to save.
     * @return the persisted entity.
     */
    WardBudgetAllocationDTO save(WardBudgetAllocationDTO wardBudgetAllocationDTO);

    /**
     * Updates a wardBudgetAllocation.
     *
     * @param wardBudgetAllocationDTO the entity to update.
     * @return the persisted entity.
     */
    WardBudgetAllocationDTO update(WardBudgetAllocationDTO wardBudgetAllocationDTO);

    /**
     * Partially updates a wardBudgetAllocation.
     *
     * @param wardBudgetAllocationDTO the entity to update partially.
     * @return the persisted entity.
     */
    Optional<WardBudgetAllocationDTO> partialUpdate(WardBudgetAllocationDTO wardBudgetAllocationDTO);

    /**
     * Get all the wardBudgetAllocations.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<WardBudgetAllocationDTO> findAll(Pageable pageable);

    /**
     * Get the "id" wardBudgetAllocation.
     *
     * @param id the id of the entity.
     * @return the entity.
     */
    Optional<WardBudgetAllocationDTO> findOne(Long id);

    /**
     * Delete the "id" wardBudgetAllocation.
     *
     * @param id the id of the entity.
     */
    void delete(Long id);
}
