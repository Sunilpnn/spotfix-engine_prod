package com.divisosoft.spotfix.service.impl;

import com.divisosoft.spotfix.domain.WardBudgetAllocation;
import com.divisosoft.spotfix.repository.WardBudgetAllocationRepository;
import com.divisosoft.spotfix.service.WardBudgetAllocationService;
import com.divisosoft.spotfix.service.dto.WardBudgetAllocationDTO;
import com.divisosoft.spotfix.service.mapper.WardBudgetAllocationMapper;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service Implementation for managing {@link com.divisosoft.spotfix.domain.WardBudgetAllocation}.
 */
@Service
@Transactional
public class WardBudgetAllocationServiceImpl implements WardBudgetAllocationService {

    private static final Logger LOG = LoggerFactory.getLogger(WardBudgetAllocationServiceImpl.class);

    private final WardBudgetAllocationRepository wardBudgetAllocationRepository;

    private final WardBudgetAllocationMapper wardBudgetAllocationMapper;

    public WardBudgetAllocationServiceImpl(
        WardBudgetAllocationRepository wardBudgetAllocationRepository,
        WardBudgetAllocationMapper wardBudgetAllocationMapper
    ) {
        this.wardBudgetAllocationRepository = wardBudgetAllocationRepository;
        this.wardBudgetAllocationMapper = wardBudgetAllocationMapper;
    }

    @Override
    public WardBudgetAllocationDTO save(WardBudgetAllocationDTO wardBudgetAllocationDTO) {
        LOG.debug("Request to save WardBudgetAllocation : {}", wardBudgetAllocationDTO);
        WardBudgetAllocation wardBudgetAllocation = wardBudgetAllocationMapper.toEntity(wardBudgetAllocationDTO);
        wardBudgetAllocation = wardBudgetAllocationRepository.save(wardBudgetAllocation);
        return wardBudgetAllocationMapper.toDto(wardBudgetAllocation);
    }

    @Override
    public WardBudgetAllocationDTO update(WardBudgetAllocationDTO wardBudgetAllocationDTO) {
        LOG.debug("Request to update WardBudgetAllocation : {}", wardBudgetAllocationDTO);
        WardBudgetAllocation wardBudgetAllocation = wardBudgetAllocationMapper.toEntity(wardBudgetAllocationDTO);
        wardBudgetAllocation = wardBudgetAllocationRepository.save(wardBudgetAllocation);
        return wardBudgetAllocationMapper.toDto(wardBudgetAllocation);
    }

    @Override
    public Optional<WardBudgetAllocationDTO> partialUpdate(WardBudgetAllocationDTO wardBudgetAllocationDTO) {
        LOG.debug("Request to partially update WardBudgetAllocation : {}", wardBudgetAllocationDTO);

        return wardBudgetAllocationRepository
            .findById(wardBudgetAllocationDTO.getId())
            .map(existingWardBudgetAllocation -> {
                wardBudgetAllocationMapper.partialUpdate(existingWardBudgetAllocation, wardBudgetAllocationDTO);

                return existingWardBudgetAllocation;
            })
            .map(wardBudgetAllocationRepository::save)
            .map(wardBudgetAllocationMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<WardBudgetAllocationDTO> findAll(Pageable pageable) {
        LOG.debug("Request to get all WardBudgetAllocations");
        return wardBudgetAllocationRepository.findAll(pageable).map(wardBudgetAllocationMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<WardBudgetAllocationDTO> findOne(Long id) {
        LOG.debug("Request to get WardBudgetAllocation : {}", id);
        return wardBudgetAllocationRepository.findById(id).map(wardBudgetAllocationMapper::toDto);
    }

    @Override
    public void delete(Long id) {
        LOG.debug("Request to delete WardBudgetAllocation : {}", id);
        wardBudgetAllocationRepository.deleteById(id);
    }
}
