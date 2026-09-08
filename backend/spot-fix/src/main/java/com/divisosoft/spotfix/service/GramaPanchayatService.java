package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.service.dto.GramaPanchayatDTO;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service Interface for managing {@link com.divisosoft.spotfix.domain.GramaPanchayat}.
 */
public interface GramaPanchayatService {
    /**
     * Save a gramaPanchayat.
     *
     * @param gramaPanchayatDTO the entity to save.
     * @return the persisted entity.
     */
    GramaPanchayatDTO save(GramaPanchayatDTO gramaPanchayatDTO);

    /**
     * Updates a gramaPanchayat.
     *
     * @param gramaPanchayatDTO the entity to update.
     * @return the persisted entity.
     */
    GramaPanchayatDTO update(GramaPanchayatDTO gramaPanchayatDTO);

    /**
     * Partially updates a gramaPanchayat.
     *
     * @param gramaPanchayatDTO the entity to update partially.
     * @return the persisted entity.
     */
    Optional<GramaPanchayatDTO> partialUpdate(GramaPanchayatDTO gramaPanchayatDTO);

    /**
     * Get all the gramaPanchayats.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<GramaPanchayatDTO> findAll(Pageable pageable);

    /**
     * Get the "id" gramaPanchayat.
     *
     * @param id the id of the entity.
     * @return the entity.
     */
    Optional<GramaPanchayatDTO> findOne(Long id);

    /**
     * Delete the "id" gramaPanchayat.
     *
     * @param id the id of the entity.
     */
    void delete(Long id);
}
