package com.divisosoft.spotfix.service.impl;

import com.divisosoft.spotfix.domain.WardMemberRating;
import com.divisosoft.spotfix.repository.WardMemberRatingRepository;
import com.divisosoft.spotfix.service.WardMemberRatingService;
import com.divisosoft.spotfix.service.dto.WardMemberRatingDTO;
import com.divisosoft.spotfix.service.mapper.WardMemberRatingMapper;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service Implementation for managing {@link com.divisosoft.spotfix.domain.WardMemberRating}.
 */
@Service
@Transactional
public class WardMemberRatingServiceImpl implements WardMemberRatingService {

    private static final Logger LOG = LoggerFactory.getLogger(WardMemberRatingServiceImpl.class);

    private final WardMemberRatingRepository wardMemberRatingRepository;

    private final WardMemberRatingMapper wardMemberRatingMapper;

    public WardMemberRatingServiceImpl(
        WardMemberRatingRepository wardMemberRatingRepository,
        WardMemberRatingMapper wardMemberRatingMapper
    ) {
        this.wardMemberRatingRepository = wardMemberRatingRepository;
        this.wardMemberRatingMapper = wardMemberRatingMapper;
    }

    @Override
    public WardMemberRatingDTO save(WardMemberRatingDTO wardMemberRatingDTO) {
        LOG.debug("Request to save WardMemberRating : {}", wardMemberRatingDTO);
        WardMemberRating wardMemberRating = wardMemberRatingMapper.toEntity(wardMemberRatingDTO);
        wardMemberRating = wardMemberRatingRepository.save(wardMemberRating);
        return wardMemberRatingMapper.toDto(wardMemberRating);
    }

    @Override
    public WardMemberRatingDTO update(WardMemberRatingDTO wardMemberRatingDTO) {
        LOG.debug("Request to update WardMemberRating : {}", wardMemberRatingDTO);
        WardMemberRating wardMemberRating = wardMemberRatingMapper.toEntity(wardMemberRatingDTO);
        wardMemberRating = wardMemberRatingRepository.save(wardMemberRating);
        return wardMemberRatingMapper.toDto(wardMemberRating);
    }

    @Override
    public Optional<WardMemberRatingDTO> partialUpdate(WardMemberRatingDTO wardMemberRatingDTO) {
        LOG.debug("Request to partially update WardMemberRating : {}", wardMemberRatingDTO);

        return wardMemberRatingRepository
            .findById(wardMemberRatingDTO.getId())
            .map(existingWardMemberRating -> {
                wardMemberRatingMapper.partialUpdate(existingWardMemberRating, wardMemberRatingDTO);

                return existingWardMemberRating;
            })
            .map(wardMemberRatingRepository::save)
            .map(wardMemberRatingMapper::toDto);
    }

    public Page<WardMemberRatingDTO> findAllWithEagerRelationships(Pageable pageable) {
        return wardMemberRatingRepository.findAllWithEagerRelationships(pageable).map(wardMemberRatingMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<WardMemberRatingDTO> findOne(Long id) {
        LOG.debug("Request to get WardMemberRating : {}", id);
        return wardMemberRatingRepository.findOneWithEagerRelationships(id).map(wardMemberRatingMapper::toDto);
    }

    @Override
    public void delete(Long id) {
        LOG.debug("Request to delete WardMemberRating : {}", id);
        wardMemberRatingRepository.deleteById(id);
    }
}
