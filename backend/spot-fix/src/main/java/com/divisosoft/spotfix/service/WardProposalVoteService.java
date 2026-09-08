package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.service.dto.WardProposalVoteDTO;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service Interface for managing {@link com.divisosoft.spotfix.domain.WardProposalVote}.
 */
public interface WardProposalVoteService {
    /**
     * Save a wardProposalVote.
     *
     * @param wardProposalVoteDTO the entity to save.
     * @return the persisted entity.
     */
    WardProposalVoteDTO save(WardProposalVoteDTO wardProposalVoteDTO);

    /**
     * Updates a wardProposalVote.
     *
     * @param wardProposalVoteDTO the entity to update.
     * @return the persisted entity.
     */
    WardProposalVoteDTO update(WardProposalVoteDTO wardProposalVoteDTO);

    /**
     * Partially updates a wardProposalVote.
     *
     * @param wardProposalVoteDTO the entity to update partially.
     * @return the persisted entity.
     */
    Optional<WardProposalVoteDTO> partialUpdate(WardProposalVoteDTO wardProposalVoteDTO);

    /**
     * Get all the wardProposalVotes.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<WardProposalVoteDTO> findAll(Pageable pageable);

    /**
     * Get all the wardProposalVotes with eager load of many-to-many relationships.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<WardProposalVoteDTO> findAllWithEagerRelationships(Pageable pageable);

    /**
     * Get the "id" wardProposalVote.
     *
     * @param id the id of the entity.
     * @return the entity.
     */
    Optional<WardProposalVoteDTO> findOne(Long id);

    /**
     * Delete the "id" wardProposalVote.
     *
     * @param id the id of the entity.
     */
    void delete(Long id);
}
