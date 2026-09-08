package com.divisosoft.spotfix.service.impl;

import com.divisosoft.spotfix.domain.WardProposal;
import com.divisosoft.spotfix.repository.WardProposalRepository;
import com.divisosoft.spotfix.service.WardProposalService;
import com.divisosoft.spotfix.service.dto.WardProposalDTO;
import com.divisosoft.spotfix.service.mapper.WardProposalMapper;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service Implementation for managing {@link com.divisosoft.spotfix.domain.WardProposal}.
 */
@Service
@Transactional
public class WardProposalServiceImpl implements WardProposalService {

    private static final Logger LOG = LoggerFactory.getLogger(WardProposalServiceImpl.class);

    private final WardProposalRepository wardProposalRepository;

    private final WardProposalMapper wardProposalMapper;

    public WardProposalServiceImpl(WardProposalRepository wardProposalRepository, WardProposalMapper wardProposalMapper) {
        this.wardProposalRepository = wardProposalRepository;
        this.wardProposalMapper = wardProposalMapper;
    }

    @Override
    public WardProposalDTO save(WardProposalDTO wardProposalDTO) {
        LOG.debug("Request to save WardProposal : {}", wardProposalDTO);
        WardProposal wardProposal = wardProposalMapper.toEntity(wardProposalDTO);
        wardProposal = wardProposalRepository.save(wardProposal);
        return wardProposalMapper.toDto(wardProposal);
    }

    @Override
    public WardProposalDTO update(WardProposalDTO wardProposalDTO) {
        LOG.debug("Request to update WardProposal : {}", wardProposalDTO);
        WardProposal wardProposal = wardProposalMapper.toEntity(wardProposalDTO);
        wardProposal = wardProposalRepository.save(wardProposal);
        return wardProposalMapper.toDto(wardProposal);
    }

    @Override
    public Optional<WardProposalDTO> partialUpdate(WardProposalDTO wardProposalDTO) {
        LOG.debug("Request to partially update WardProposal : {}", wardProposalDTO);

        return wardProposalRepository
            .findById(wardProposalDTO.getId())
            .map(existingWardProposal -> {
                wardProposalMapper.partialUpdate(existingWardProposal, wardProposalDTO);

                return existingWardProposal;
            })
            .map(wardProposalRepository::save)
            .map(wardProposalMapper::toDto);
    }

    public Page<WardProposalDTO> findAllWithEagerRelationships(Pageable pageable) {
        return wardProposalRepository.findAllWithEagerRelationships(pageable).map(wardProposalMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<WardProposalDTO> findOne(Long id) {
        LOG.debug("Request to get WardProposal : {}", id);
        return wardProposalRepository.findOneWithEagerRelationships(id).map(wardProposalMapper::toDto);
    }

    @Override
    public void delete(Long id) {
        LOG.debug("Request to delete WardProposal : {}", id);
        wardProposalRepository.deleteById(id);
    }
}
