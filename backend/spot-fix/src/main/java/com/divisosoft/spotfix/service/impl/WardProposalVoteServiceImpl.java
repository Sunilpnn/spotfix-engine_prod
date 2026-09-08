package com.divisosoft.spotfix.service.impl;

import com.divisosoft.spotfix.domain.WardProposalVote;
import com.divisosoft.spotfix.repository.WardProposalVoteRepository;
import com.divisosoft.spotfix.service.WardProposalVoteService;
import com.divisosoft.spotfix.service.dto.WardProposalVoteDTO;
import com.divisosoft.spotfix.service.mapper.WardProposalVoteMapper;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service Implementation for managing {@link com.divisosoft.spotfix.domain.WardProposalVote}.
 */
@Service
@Transactional
public class WardProposalVoteServiceImpl implements WardProposalVoteService {

    private static final Logger LOG = LoggerFactory.getLogger(WardProposalVoteServiceImpl.class);

    private final WardProposalVoteRepository wardProposalVoteRepository;

    private final WardProposalVoteMapper wardProposalVoteMapper;

    public WardProposalVoteServiceImpl(
        WardProposalVoteRepository wardProposalVoteRepository,
        WardProposalVoteMapper wardProposalVoteMapper
    ) {
        this.wardProposalVoteRepository = wardProposalVoteRepository;
        this.wardProposalVoteMapper = wardProposalVoteMapper;
    }

    @Override
    public WardProposalVoteDTO save(WardProposalVoteDTO wardProposalVoteDTO) {
        LOG.debug("Request to save WardProposalVote : {}", wardProposalVoteDTO);
        WardProposalVote wardProposalVote = wardProposalVoteMapper.toEntity(wardProposalVoteDTO);
        wardProposalVote = wardProposalVoteRepository.save(wardProposalVote);
        return wardProposalVoteMapper.toDto(wardProposalVote);
    }

    @Override
    public WardProposalVoteDTO update(WardProposalVoteDTO wardProposalVoteDTO) {
        LOG.debug("Request to update WardProposalVote : {}", wardProposalVoteDTO);
        WardProposalVote wardProposalVote = wardProposalVoteMapper.toEntity(wardProposalVoteDTO);
        wardProposalVote = wardProposalVoteRepository.save(wardProposalVote);
        return wardProposalVoteMapper.toDto(wardProposalVote);
    }

    @Override
    public Optional<WardProposalVoteDTO> partialUpdate(WardProposalVoteDTO wardProposalVoteDTO) {
        LOG.debug("Request to partially update WardProposalVote : {}", wardProposalVoteDTO);

        return wardProposalVoteRepository
            .findById(wardProposalVoteDTO.getId())
            .map(existingWardProposalVote -> {
                wardProposalVoteMapper.partialUpdate(existingWardProposalVote, wardProposalVoteDTO);

                return existingWardProposalVote;
            })
            .map(wardProposalVoteRepository::save)
            .map(wardProposalVoteMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<WardProposalVoteDTO> findAll(Pageable pageable) {
        LOG.debug("Request to get all WardProposalVotes");
        return wardProposalVoteRepository.findAll(pageable).map(wardProposalVoteMapper::toDto);
    }

    public Page<WardProposalVoteDTO> findAllWithEagerRelationships(Pageable pageable) {
        return wardProposalVoteRepository.findAllWithEagerRelationships(pageable).map(wardProposalVoteMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<WardProposalVoteDTO> findOne(Long id) {
        LOG.debug("Request to get WardProposalVote : {}", id);
        return wardProposalVoteRepository.findOneWithEagerRelationships(id).map(wardProposalVoteMapper::toDto);
    }

    @Override
    public void delete(Long id) {
        LOG.debug("Request to delete WardProposalVote : {}", id);
        wardProposalVoteRepository.deleteById(id);
    }
}
