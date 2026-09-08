package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.service.dto.PointTransactionDTO;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service Interface for managing {@link com.divisosoft.spotfix.domain.PointTransaction}.
 */
public interface PointTransactionService {
    /**
     * Save a pointTransaction.
     *
     * @param pointTransactionDTO the entity to save.
     * @return the persisted entity.
     */
    PointTransactionDTO save(PointTransactionDTO pointTransactionDTO);

    /**
     * Updates a pointTransaction.
     *
     * @param pointTransactionDTO the entity to update.
     * @return the persisted entity.
     */
    PointTransactionDTO update(PointTransactionDTO pointTransactionDTO);

    /**
     * Partially updates a pointTransaction.
     *
     * @param pointTransactionDTO the entity to update partially.
     * @return the persisted entity.
     */
    Optional<PointTransactionDTO> partialUpdate(PointTransactionDTO pointTransactionDTO);

    /**
     * Get all the pointTransactions.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<PointTransactionDTO> findAll(Pageable pageable);

    /**
     * Get all the pointTransactions with eager load of many-to-many relationships.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<PointTransactionDTO> findAllWithEagerRelationships(Pageable pageable);

    /**
     * Get the "id" pointTransaction.
     *
     * @param id the id of the entity.
     * @return the entity.
     */
    Optional<PointTransactionDTO> findOne(Long id);

    /**
     * Delete the "id" pointTransaction.
     *
     * @param id the id of the entity.
     */
    void delete(Long id);
}
