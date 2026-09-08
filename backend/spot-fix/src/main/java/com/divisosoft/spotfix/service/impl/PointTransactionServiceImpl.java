package com.divisosoft.spotfix.service.impl;

import com.divisosoft.spotfix.domain.PointTransaction;
import com.divisosoft.spotfix.repository.PointTransactionRepository;
import com.divisosoft.spotfix.service.PointTransactionService;
import com.divisosoft.spotfix.service.dto.PointTransactionDTO;
import com.divisosoft.spotfix.service.mapper.PointTransactionMapper;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service Implementation for managing {@link com.divisosoft.spotfix.domain.PointTransaction}.
 */
@Service
@Transactional
public class PointTransactionServiceImpl implements PointTransactionService {

    private static final Logger LOG = LoggerFactory.getLogger(PointTransactionServiceImpl.class);

    private final PointTransactionRepository pointTransactionRepository;

    private final PointTransactionMapper pointTransactionMapper;

    public PointTransactionServiceImpl(
        PointTransactionRepository pointTransactionRepository,
        PointTransactionMapper pointTransactionMapper
    ) {
        this.pointTransactionRepository = pointTransactionRepository;
        this.pointTransactionMapper = pointTransactionMapper;
    }

    @Override
    public PointTransactionDTO save(PointTransactionDTO pointTransactionDTO) {
        LOG.debug("Request to save PointTransaction : {}", pointTransactionDTO);
        PointTransaction pointTransaction = pointTransactionMapper.toEntity(pointTransactionDTO);
        pointTransaction = pointTransactionRepository.save(pointTransaction);
        return pointTransactionMapper.toDto(pointTransaction);
    }

    @Override
    public PointTransactionDTO update(PointTransactionDTO pointTransactionDTO) {
        LOG.debug("Request to update PointTransaction : {}", pointTransactionDTO);
        PointTransaction pointTransaction = pointTransactionMapper.toEntity(pointTransactionDTO);
        pointTransaction = pointTransactionRepository.save(pointTransaction);
        return pointTransactionMapper.toDto(pointTransaction);
    }

    @Override
    public Optional<PointTransactionDTO> partialUpdate(PointTransactionDTO pointTransactionDTO) {
        LOG.debug("Request to partially update PointTransaction : {}", pointTransactionDTO);

        return pointTransactionRepository
            .findById(pointTransactionDTO.getId())
            .map(existingPointTransaction -> {
                pointTransactionMapper.partialUpdate(existingPointTransaction, pointTransactionDTO);

                return existingPointTransaction;
            })
            .map(pointTransactionRepository::save)
            .map(pointTransactionMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<PointTransactionDTO> findAll(Pageable pageable) {
        LOG.debug("Request to get all PointTransactions");
        return pointTransactionRepository.findAll(pageable).map(pointTransactionMapper::toDto);
    }

    public Page<PointTransactionDTO> findAllWithEagerRelationships(Pageable pageable) {
        return pointTransactionRepository.findAllWithEagerRelationships(pageable).map(pointTransactionMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<PointTransactionDTO> findOne(Long id) {
        LOG.debug("Request to get PointTransaction : {}", id);
        return pointTransactionRepository.findOneWithEagerRelationships(id).map(pointTransactionMapper::toDto);
    }

    @Override
    public void delete(Long id) {
        LOG.debug("Request to delete PointTransaction : {}", id);
        pointTransactionRepository.deleteById(id);
    }
}
