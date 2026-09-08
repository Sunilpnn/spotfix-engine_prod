package com.divisosoft.spotfix.service.impl;

import com.divisosoft.spotfix.domain.WardTenure;
import com.divisosoft.spotfix.repository.WardTenureRepository;
import com.divisosoft.spotfix.service.WardTenureService;
import com.divisosoft.spotfix.service.dto.WardTenureDTO;
import com.divisosoft.spotfix.service.mapper.WardTenureMapper;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service Implementation for managing {@link com.divisosoft.spotfix.domain.WardTenure}.
 */
@Service
@Transactional
public class WardTenureServiceImpl implements WardTenureService {

    private static final Logger LOG = LoggerFactory.getLogger(WardTenureServiceImpl.class);

    private final WardTenureRepository wardTenureRepository;

    private final WardTenureMapper wardTenureMapper;

    public WardTenureServiceImpl(WardTenureRepository wardTenureRepository, WardTenureMapper wardTenureMapper) {
        this.wardTenureRepository = wardTenureRepository;
        this.wardTenureMapper = wardTenureMapper;
    }

    @Override
    public WardTenureDTO save(WardTenureDTO wardTenureDTO) {
        LOG.debug("Request to save WardTenure : {}", wardTenureDTO);
        WardTenure wardTenure = wardTenureMapper.toEntity(wardTenureDTO);
        wardTenure = wardTenureRepository.save(wardTenure);
        return wardTenureMapper.toDto(wardTenure);
    }

    @Override
    public WardTenureDTO update(WardTenureDTO wardTenureDTO) {
        LOG.debug("Request to update WardTenure : {}", wardTenureDTO);
        WardTenure wardTenure = wardTenureMapper.toEntity(wardTenureDTO);
        wardTenure = wardTenureRepository.save(wardTenure);
        return wardTenureMapper.toDto(wardTenure);
    }

    @Override
    public Optional<WardTenureDTO> partialUpdate(WardTenureDTO wardTenureDTO) {
        LOG.debug("Request to partially update WardTenure : {}", wardTenureDTO);

        return wardTenureRepository
            .findById(wardTenureDTO.getId())
            .map(existingWardTenure -> {
                wardTenureMapper.partialUpdate(existingWardTenure, wardTenureDTO);

                return existingWardTenure;
            })
            .map(wardTenureRepository::save)
            .map(wardTenureMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<WardTenureDTO> findAll(Pageable pageable) {
        LOG.debug("Request to get all WardTenures");
        return wardTenureRepository.findAll(pageable).map(wardTenureMapper::toDto);
    }

    public Page<WardTenureDTO> findAllWithEagerRelationships(Pageable pageable) {
        return wardTenureRepository.findAllWithEagerRelationships(pageable).map(wardTenureMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<WardTenureDTO> findOne(Long id) {
        LOG.debug("Request to get WardTenure : {}", id);
        return wardTenureRepository.findOneWithEagerRelationships(id).map(wardTenureMapper::toDto);
    }

    @Override
    public void delete(Long id) {
        LOG.debug("Request to delete WardTenure : {}", id);
        wardTenureRepository.deleteById(id);
    }
}
