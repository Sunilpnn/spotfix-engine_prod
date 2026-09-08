package com.divisosoft.spotfix.service.impl;

import com.divisosoft.spotfix.domain.ProxyDelegation;
import com.divisosoft.spotfix.repository.ProxyDelegationRepository;
import com.divisosoft.spotfix.service.ProxyDelegationService;
import com.divisosoft.spotfix.service.dto.ProxyDelegationDTO;
import com.divisosoft.spotfix.service.mapper.ProxyDelegationMapper;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service Implementation for managing {@link com.divisosoft.spotfix.domain.ProxyDelegation}.
 */
@Service
@Transactional
public class ProxyDelegationServiceImpl implements ProxyDelegationService {

    private static final Logger LOG = LoggerFactory.getLogger(ProxyDelegationServiceImpl.class);

    private final ProxyDelegationRepository proxyDelegationRepository;

    private final ProxyDelegationMapper proxyDelegationMapper;

    public ProxyDelegationServiceImpl(ProxyDelegationRepository proxyDelegationRepository, ProxyDelegationMapper proxyDelegationMapper) {
        this.proxyDelegationRepository = proxyDelegationRepository;
        this.proxyDelegationMapper = proxyDelegationMapper;
    }

    @Override
    public ProxyDelegationDTO save(ProxyDelegationDTO proxyDelegationDTO) {
        LOG.debug("Request to save ProxyDelegation : {}", proxyDelegationDTO);
        ProxyDelegation proxyDelegation = proxyDelegationMapper.toEntity(proxyDelegationDTO);
        proxyDelegation = proxyDelegationRepository.save(proxyDelegation);
        return proxyDelegationMapper.toDto(proxyDelegation);
    }

    @Override
    public ProxyDelegationDTO update(ProxyDelegationDTO proxyDelegationDTO) {
        LOG.debug("Request to update ProxyDelegation : {}", proxyDelegationDTO);
        ProxyDelegation proxyDelegation = proxyDelegationMapper.toEntity(proxyDelegationDTO);
        proxyDelegation = proxyDelegationRepository.save(proxyDelegation);
        return proxyDelegationMapper.toDto(proxyDelegation);
    }

    @Override
    public Optional<ProxyDelegationDTO> partialUpdate(ProxyDelegationDTO proxyDelegationDTO) {
        LOG.debug("Request to partially update ProxyDelegation : {}", proxyDelegationDTO);

        return proxyDelegationRepository
            .findById(proxyDelegationDTO.getId())
            .map(existingProxyDelegation -> {
                proxyDelegationMapper.partialUpdate(existingProxyDelegation, proxyDelegationDTO);

                return existingProxyDelegation;
            })
            .map(proxyDelegationRepository::save)
            .map(proxyDelegationMapper::toDto);
    }

    public Page<ProxyDelegationDTO> findAllWithEagerRelationships(Pageable pageable) {
        return proxyDelegationRepository.findAllWithEagerRelationships(pageable).map(proxyDelegationMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<ProxyDelegationDTO> findOne(Long id) {
        LOG.debug("Request to get ProxyDelegation : {}", id);
        return proxyDelegationRepository.findOneWithEagerRelationships(id).map(proxyDelegationMapper::toDto);
    }

    @Override
    public void delete(Long id) {
        LOG.debug("Request to delete ProxyDelegation : {}", id);
        proxyDelegationRepository.deleteById(id);
    }
}
