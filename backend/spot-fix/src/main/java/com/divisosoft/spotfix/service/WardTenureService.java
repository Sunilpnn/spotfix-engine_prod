package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.service.dto.WardTenureDTO;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service Interface for managing {@link com.divisosoft.spotfix.domain.WardTenure}.
 */
public interface WardTenureService {
    /**
     * Save a wardTenure.
     *
     * @param wardTenureDTO the entity to save.
     * @return the persisted entity.
     */
    WardTenureDTO save(WardTenureDTO wardTenureDTO);

    /**
     * Updates a wardTenure.
     *
     * @param wardTenureDTO the entity to update.
     * @return the persisted entity.
     */
    WardTenureDTO update(WardTenureDTO wardTenureDTO);

    /**
     * Partially updates a wardTenure.
     *
     * @param wardTenureDTO the entity to update partially.
     * @return the persisted entity.
     */
    Optional<WardTenureDTO> partialUpdate(WardTenureDTO wardTenureDTO);

    /**
     * Get all the wardTenures.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<WardTenureDTO> findAll(Pageable pageable);

    /**
     * Get all the wardTenures with eager load of many-to-many relationships.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<WardTenureDTO> findAllWithEagerRelationships(Pageable pageable);

    /**
     * Get the "id" wardTenure.
     *
     * @param id the id of the entity.
     * @return the entity.
     */
    Optional<WardTenureDTO> findOne(Long id);

    /**
     * Delete the "id" wardTenure.
     *
     * @param id the id of the entity.
     */
    void delete(Long id);
}
