package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.service.dto.WardMemberRatingDTO;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service Interface for managing {@link com.divisosoft.spotfix.domain.WardMemberRating}.
 */
public interface WardMemberRatingService {
    /**
     * Save a wardMemberRating.
     *
     * @param wardMemberRatingDTO the entity to save.
     * @return the persisted entity.
     */
    WardMemberRatingDTO save(WardMemberRatingDTO wardMemberRatingDTO);

    /**
     * Updates a wardMemberRating.
     *
     * @param wardMemberRatingDTO the entity to update.
     * @return the persisted entity.
     */
    WardMemberRatingDTO update(WardMemberRatingDTO wardMemberRatingDTO);

    /**
     * Partially updates a wardMemberRating.
     *
     * @param wardMemberRatingDTO the entity to update partially.
     * @return the persisted entity.
     */
    Optional<WardMemberRatingDTO> partialUpdate(WardMemberRatingDTO wardMemberRatingDTO);

    /**
     * Get all the wardMemberRatings with eager load of many-to-many relationships.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<WardMemberRatingDTO> findAllWithEagerRelationships(Pageable pageable);

    /**
     * Get the "id" wardMemberRating.
     *
     * @param id the id of the entity.
     * @return the entity.
     */
    Optional<WardMemberRatingDTO> findOne(Long id);

    /**
     * Delete the "id" wardMemberRating.
     *
     * @param id the id of the entity.
     */
    void delete(Long id);
}
