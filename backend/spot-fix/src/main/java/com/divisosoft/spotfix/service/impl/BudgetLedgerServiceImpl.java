package com.divisosoft.spotfix.service.impl;

import com.divisosoft.spotfix.domain.BudgetLedger;
import com.divisosoft.spotfix.repository.BudgetLedgerRepository;
import com.divisosoft.spotfix.service.BudgetLedgerService;
import com.divisosoft.spotfix.service.dto.BudgetLedgerDTO;
import com.divisosoft.spotfix.service.mapper.BudgetLedgerMapper;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service Implementation for managing {@link com.divisosoft.spotfix.domain.BudgetLedger}.
 */
@Service
@Transactional
public class BudgetLedgerServiceImpl implements BudgetLedgerService {

    private static final Logger LOG = LoggerFactory.getLogger(BudgetLedgerServiceImpl.class);

    private final BudgetLedgerRepository budgetLedgerRepository;

    private final BudgetLedgerMapper budgetLedgerMapper;

    public BudgetLedgerServiceImpl(BudgetLedgerRepository budgetLedgerRepository, BudgetLedgerMapper budgetLedgerMapper) {
        this.budgetLedgerRepository = budgetLedgerRepository;
        this.budgetLedgerMapper = budgetLedgerMapper;
    }

    @Override
    public BudgetLedgerDTO save(BudgetLedgerDTO budgetLedgerDTO) {
        LOG.debug("Request to save BudgetLedger : {}", budgetLedgerDTO);
        BudgetLedger budgetLedger = budgetLedgerMapper.toEntity(budgetLedgerDTO);
        budgetLedger = budgetLedgerRepository.save(budgetLedger);
        return budgetLedgerMapper.toDto(budgetLedger);
    }

    @Override
    public BudgetLedgerDTO update(BudgetLedgerDTO budgetLedgerDTO) {
        LOG.debug("Request to update BudgetLedger : {}", budgetLedgerDTO);
        BudgetLedger budgetLedger = budgetLedgerMapper.toEntity(budgetLedgerDTO);
        budgetLedger = budgetLedgerRepository.save(budgetLedger);
        return budgetLedgerMapper.toDto(budgetLedger);
    }

    @Override
    public Optional<BudgetLedgerDTO> partialUpdate(BudgetLedgerDTO budgetLedgerDTO) {
        LOG.debug("Request to partially update BudgetLedger : {}", budgetLedgerDTO);

        return budgetLedgerRepository
            .findById(budgetLedgerDTO.getId())
            .map(existingBudgetLedger -> {
                budgetLedgerMapper.partialUpdate(existingBudgetLedger, budgetLedgerDTO);

                return existingBudgetLedger;
            })
            .map(budgetLedgerRepository::save)
            .map(budgetLedgerMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<BudgetLedgerDTO> findOne(Long id) {
        LOG.debug("Request to get BudgetLedger : {}", id);
        return budgetLedgerRepository.findById(id).map(budgetLedgerMapper::toDto);
    }

    @Override
    public void delete(Long id) {
        LOG.debug("Request to delete BudgetLedger : {}", id);
        budgetLedgerRepository.deleteById(id);
    }
}
