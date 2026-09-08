package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.service.dto.WorkAssignmentDTO;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service Interface for managing {@link com.divisosoft.spotfix.domain.WorkAssignment}.
 */
public interface WorkAssignmentService {
    /**
     * Save a workAssignment.
     *
     * @param workAssignmentDTO the entity to save.
     * @return the persisted entity.
     */
    WorkAssignmentDTO save(WorkAssignmentDTO workAssignmentDTO);

    /**
     * Updates a workAssignment.
     *
     * @param workAssignmentDTO the entity to update.
     * @return the persisted entity.
     */
    WorkAssignmentDTO update(WorkAssignmentDTO workAssignmentDTO);

    /**
     * Partially updates a workAssignment.
     *
     * @param workAssignmentDTO the entity to update partially.
     * @return the persisted entity.
     */
    Optional<WorkAssignmentDTO> partialUpdate(WorkAssignmentDTO workAssignmentDTO);

    /**
     * Get all the workAssignments.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<WorkAssignmentDTO> findAll(Pageable pageable);

    /**
     * Get all the workAssignments with eager load of many-to-many relationships.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<WorkAssignmentDTO> findAllWithEagerRelationships(Pageable pageable);

    /**
     * Get the "id" workAssignment.
     *
     * @param id the id of the entity.
     * @return the entity.
     */
    Optional<WorkAssignmentDTO> findOne(Long id);

    /**
     * Delete the "id" workAssignment.
     *
     * @param id the id of the entity.
     */
    void delete(Long id);
}
