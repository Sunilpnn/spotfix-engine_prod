package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.service.dto.WardProposalDTO;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service Interface for managing {@link com.divisosoft.spotfix.domain.WardProposal}.
 */
public interface WardProposalService {
    /**
     * Save a wardProposal.
     *
     * @param wardProposalDTO the entity to save.
     * @return the persisted entity.
     */
    WardProposalDTO save(WardProposalDTO wardProposalDTO);

    /**
     * Updates a wardProposal.
     *
     * @param wardProposalDTO the entity to update.
     * @return the persisted entity.
     */
    WardProposalDTO update(WardProposalDTO wardProposalDTO);

    /**
     * Partially updates a wardProposal.
     *
     * @param wardProposalDTO the entity to update partially.
     * @return the persisted entity.
     */
    Optional<WardProposalDTO> partialUpdate(WardProposalDTO wardProposalDTO);

    /**
     * Get all the wardProposals with eager load of many-to-many relationships.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<WardProposalDTO> findAllWithEagerRelationships(Pageable pageable);

    /**
     * Get the "id" wardProposal.
     *
     * @param id the id of the entity.
     * @return the entity.
     */
    Optional<WardProposalDTO> findOne(Long id);

    /**
     * Delete the "id" wardProposal.
     *
     * @param id the id of the entity.
     */
    void delete(Long id);
}
