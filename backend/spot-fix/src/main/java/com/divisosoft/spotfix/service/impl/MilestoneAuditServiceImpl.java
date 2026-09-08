package com.divisosoft.spotfix.service.impl;

import com.divisosoft.spotfix.domain.MilestoneAudit;
import com.divisosoft.spotfix.repository.MilestoneAuditRepository;
import com.divisosoft.spotfix.service.MilestoneAuditService;
import com.divisosoft.spotfix.service.dto.MilestoneAuditDTO;
import com.divisosoft.spotfix.service.mapper.MilestoneAuditMapper;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service Implementation for managing {@link com.divisosoft.spotfix.domain.MilestoneAudit}.
 */
@Service
@Transactional
public class MilestoneAuditServiceImpl implements MilestoneAuditService {

    private static final Logger LOG = LoggerFactory.getLogger(MilestoneAuditServiceImpl.class);

    private final MilestoneAuditRepository milestoneAuditRepository;

    private final MilestoneAuditMapper milestoneAuditMapper;

    public MilestoneAuditServiceImpl(MilestoneAuditRepository milestoneAuditRepository, MilestoneAuditMapper milestoneAuditMapper) {
        this.milestoneAuditRepository = milestoneAuditRepository;
        this.milestoneAuditMapper = milestoneAuditMapper;
    }

    @Override
    public MilestoneAuditDTO save(MilestoneAuditDTO milestoneAuditDTO) {
        LOG.debug("Request to save MilestoneAudit : {}", milestoneAuditDTO);
        MilestoneAudit milestoneAudit = milestoneAuditMapper.toEntity(milestoneAuditDTO);
        milestoneAudit = milestoneAuditRepository.save(milestoneAudit);
        return milestoneAuditMapper.toDto(milestoneAudit);
    }

    @Override
    public MilestoneAuditDTO update(MilestoneAuditDTO milestoneAuditDTO) {
        LOG.debug("Request to update MilestoneAudit : {}", milestoneAuditDTO);
        MilestoneAudit milestoneAudit = milestoneAuditMapper.toEntity(milestoneAuditDTO);
        milestoneAudit = milestoneAuditRepository.save(milestoneAudit);
        return milestoneAuditMapper.toDto(milestoneAudit);
    }

    @Override
    public Optional<MilestoneAuditDTO> partialUpdate(MilestoneAuditDTO milestoneAuditDTO) {
        LOG.debug("Request to partially update MilestoneAudit : {}", milestoneAuditDTO);

        return milestoneAuditRepository
            .findById(milestoneAuditDTO.getId())
            .map(existingMilestoneAudit -> {
                milestoneAuditMapper.partialUpdate(existingMilestoneAudit, milestoneAuditDTO);

                return existingMilestoneAudit;
            })
            .map(milestoneAuditRepository::save)
            .map(milestoneAuditMapper::toDto);
    }

    public Page<MilestoneAuditDTO> findAllWithEagerRelationships(Pageable pageable) {
        return milestoneAuditRepository.findAllWithEagerRelationships(pageable).map(milestoneAuditMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<MilestoneAuditDTO> findOne(Long id) {
        LOG.debug("Request to get MilestoneAudit : {}", id);
        return milestoneAuditRepository.findOneWithEagerRelationships(id).map(milestoneAuditMapper::toDto);
    }

    @Override
    public void delete(Long id) {
        LOG.debug("Request to delete MilestoneAudit : {}", id);
        milestoneAuditRepository.deleteById(id);
    }
}
