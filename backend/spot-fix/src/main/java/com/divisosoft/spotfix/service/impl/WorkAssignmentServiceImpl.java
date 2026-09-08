package com.divisosoft.spotfix.service.impl;

import com.divisosoft.spotfix.domain.WorkAssignment;
import com.divisosoft.spotfix.repository.WorkAssignmentRepository;
import com.divisosoft.spotfix.service.WorkAssignmentService;
import com.divisosoft.spotfix.service.dto.WorkAssignmentDTO;
import com.divisosoft.spotfix.service.mapper.WorkAssignmentMapper;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service Implementation for managing {@link com.divisosoft.spotfix.domain.WorkAssignment}.
 */
@Service
@Transactional
public class WorkAssignmentServiceImpl implements WorkAssignmentService {

    private static final Logger LOG = LoggerFactory.getLogger(WorkAssignmentServiceImpl.class);

    private final WorkAssignmentRepository workAssignmentRepository;

    private final WorkAssignmentMapper workAssignmentMapper;

    public WorkAssignmentServiceImpl(WorkAssignmentRepository workAssignmentRepository, WorkAssignmentMapper workAssignmentMapper) {
        this.workAssignmentRepository = workAssignmentRepository;
        this.workAssignmentMapper = workAssignmentMapper;
    }

    @Override
    public WorkAssignmentDTO save(WorkAssignmentDTO workAssignmentDTO) {
        LOG.debug("Request to save WorkAssignment : {}", workAssignmentDTO);
        WorkAssignment workAssignment = workAssignmentMapper.toEntity(workAssignmentDTO);
        workAssignment = workAssignmentRepository.save(workAssignment);
        return workAssignmentMapper.toDto(workAssignment);
    }

    @Override
    public WorkAssignmentDTO update(WorkAssignmentDTO workAssignmentDTO) {
        LOG.debug("Request to update WorkAssignment : {}", workAssignmentDTO);
        WorkAssignment workAssignment = workAssignmentMapper.toEntity(workAssignmentDTO);
        workAssignment = workAssignmentRepository.save(workAssignment);
        return workAssignmentMapper.toDto(workAssignment);
    }

    @Override
    public Optional<WorkAssignmentDTO> partialUpdate(WorkAssignmentDTO workAssignmentDTO) {
        LOG.debug("Request to partially update WorkAssignment : {}", workAssignmentDTO);

        return workAssignmentRepository
            .findById(workAssignmentDTO.getId())
            .map(existingWorkAssignment -> {
                workAssignmentMapper.partialUpdate(existingWorkAssignment, workAssignmentDTO);

                return existingWorkAssignment;
            })
            .map(workAssignmentRepository::save)
            .map(workAssignmentMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<WorkAssignmentDTO> findAll(Pageable pageable) {
        LOG.debug("Request to get all WorkAssignments");
        return workAssignmentRepository.findAll(pageable).map(workAssignmentMapper::toDto);
    }

    public Page<WorkAssignmentDTO> findAllWithEagerRelationships(Pageable pageable) {
        return workAssignmentRepository.findAllWithEagerRelationships(pageable).map(workAssignmentMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<WorkAssignmentDTO> findOne(Long id) {
        LOG.debug("Request to get WorkAssignment : {}", id);
        return workAssignmentRepository.findOneWithEagerRelationships(id).map(workAssignmentMapper::toDto);
    }

    @Override
    public void delete(Long id) {
        LOG.debug("Request to delete WorkAssignment : {}", id);
        workAssignmentRepository.deleteById(id);
    }
}
