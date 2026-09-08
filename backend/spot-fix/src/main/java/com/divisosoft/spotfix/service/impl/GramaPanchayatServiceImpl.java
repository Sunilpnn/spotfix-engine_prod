package com.divisosoft.spotfix.service.impl;

import com.divisosoft.spotfix.domain.GramaPanchayat;
import com.divisosoft.spotfix.repository.GramaPanchayatRepository;
import com.divisosoft.spotfix.service.GramaPanchayatService;
import com.divisosoft.spotfix.service.dto.GramaPanchayatDTO;
import com.divisosoft.spotfix.service.mapper.GramaPanchayatMapper;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service Implementation for managing {@link com.divisosoft.spotfix.domain.GramaPanchayat}.
 */
@Service
@Transactional
public class GramaPanchayatServiceImpl implements GramaPanchayatService {

    private static final Logger LOG = LoggerFactory.getLogger(GramaPanchayatServiceImpl.class);

    private final GramaPanchayatRepository gramaPanchayatRepository;

    private final GramaPanchayatMapper gramaPanchayatMapper;

    public GramaPanchayatServiceImpl(GramaPanchayatRepository gramaPanchayatRepository, GramaPanchayatMapper gramaPanchayatMapper) {
        this.gramaPanchayatRepository = gramaPanchayatRepository;
        this.gramaPanchayatMapper = gramaPanchayatMapper;
    }

    @Override
    public GramaPanchayatDTO save(GramaPanchayatDTO gramaPanchayatDTO) {
        LOG.debug("Request to save GramaPanchayat : {}", gramaPanchayatDTO);
        GramaPanchayat gramaPanchayat = gramaPanchayatMapper.toEntity(gramaPanchayatDTO);
        gramaPanchayat = gramaPanchayatRepository.save(gramaPanchayat);
        return gramaPanchayatMapper.toDto(gramaPanchayat);
    }

    @Override
    public GramaPanchayatDTO update(GramaPanchayatDTO gramaPanchayatDTO) {
        LOG.debug("Request to update GramaPanchayat : {}", gramaPanchayatDTO);
        GramaPanchayat gramaPanchayat = gramaPanchayatMapper.toEntity(gramaPanchayatDTO);
        gramaPanchayat = gramaPanchayatRepository.save(gramaPanchayat);
        return gramaPanchayatMapper.toDto(gramaPanchayat);
    }

    @Override
    public Optional<GramaPanchayatDTO> partialUpdate(GramaPanchayatDTO gramaPanchayatDTO) {
        LOG.debug("Request to partially update GramaPanchayat : {}", gramaPanchayatDTO);

        return gramaPanchayatRepository
            .findById(gramaPanchayatDTO.getId())
            .map(existingGramaPanchayat -> {
                gramaPanchayatMapper.partialUpdate(existingGramaPanchayat, gramaPanchayatDTO);

                return existingGramaPanchayat;
            })
            .map(gramaPanchayatRepository::save)
            .map(gramaPanchayatMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<GramaPanchayatDTO> findAll(Pageable pageable) {
        LOG.debug("Request to get all GramaPanchayats");
        return gramaPanchayatRepository.findAll(pageable).map(gramaPanchayatMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<GramaPanchayatDTO> findOne(Long id) {
        LOG.debug("Request to get GramaPanchayat : {}", id);
        return gramaPanchayatRepository.findById(id).map(gramaPanchayatMapper::toDto);
    }

    @Override
    public void delete(Long id) {
        LOG.debug("Request to delete GramaPanchayat : {}", id);
        gramaPanchayatRepository.deleteById(id);
    }
}
