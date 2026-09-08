package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.service.dto.MilestoneAuditDTO;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service Interface for managing {@link com.divisosoft.spotfix.domain.MilestoneAudit}.
 */
public interface MilestoneAuditService {
    /**
     * Save a milestoneAudit.
     *
     * @param milestoneAuditDTO the entity to save.
     * @return the persisted entity.
     */
    MilestoneAuditDTO save(MilestoneAuditDTO milestoneAuditDTO);

    /**
     * Updates a milestoneAudit.
     *
     * @param milestoneAuditDTO the entity to update.
     * @return the persisted entity.
     */
    MilestoneAuditDTO update(MilestoneAuditDTO milestoneAuditDTO);

    /**
     * Partially updates a milestoneAudit.
     *
     * @param milestoneAuditDTO the entity to update partially.
     * @return the persisted entity.
     */
    Optional<MilestoneAuditDTO> partialUpdate(MilestoneAuditDTO milestoneAuditDTO);

    /**
     * Get all the milestoneAudits with eager load of many-to-many relationships.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<MilestoneAuditDTO> findAllWithEagerRelationships(Pageable pageable);

    /**
     * Get the "id" milestoneAudit.
     *
     * @param id the id of the entity.
     * @return the entity.
     */
    Optional<MilestoneAuditDTO> findOne(Long id);

    /**
     * Delete the "id" milestoneAudit.
     *
     * @param id the id of the entity.
     */
    void delete(Long id);
}
