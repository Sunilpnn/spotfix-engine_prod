package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.service.dto.ProxyDelegationDTO;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service Interface for managing {@link com.divisosoft.spotfix.domain.ProxyDelegation}.
 */
public interface ProxyDelegationService {
    /**
     * Save a proxyDelegation.
     *
     * @param proxyDelegationDTO the entity to save.
     * @return the persisted entity.
     */
    ProxyDelegationDTO save(ProxyDelegationDTO proxyDelegationDTO);

    /**
     * Updates a proxyDelegation.
     *
     * @param proxyDelegationDTO the entity to update.
     * @return the persisted entity.
     */
    ProxyDelegationDTO update(ProxyDelegationDTO proxyDelegationDTO);

    /**
     * Partially updates a proxyDelegation.
     *
     * @param proxyDelegationDTO the entity to update partially.
     * @return the persisted entity.
     */
    Optional<ProxyDelegationDTO> partialUpdate(ProxyDelegationDTO proxyDelegationDTO);

    /**
     * Get all the proxyDelegations with eager load of many-to-many relationships.
     *
     * @param pageable the pagination information.
     * @return the list of entities.
     */
    Page<ProxyDelegationDTO> findAllWithEagerRelationships(Pageable pageable);

    /**
     * Get the "id" proxyDelegation.
     *
     * @param id the id of the entity.
     * @return the entity.
     */
    Optional<ProxyDelegationDTO> findOne(Long id);

    /**
     * Delete the "id" proxyDelegation.
     *
     * @param id the id of the entity.
     */
    void delete(Long id);
}
