package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.domain.*; // for static metamodels
import com.divisosoft.spotfix.domain.ProxyDelegation;
import com.divisosoft.spotfix.repository.ProxyDelegationRepository;
import com.divisosoft.spotfix.service.criteria.ProxyDelegationCriteria;
import com.divisosoft.spotfix.service.dto.ProxyDelegationDTO;
import com.divisosoft.spotfix.service.mapper.ProxyDelegationMapper;
import jakarta.persistence.criteria.JoinType;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tech.jhipster.service.QueryService;

/**
 * Service for executing complex queries for {@link ProxyDelegation} entities in the database.
 * The main input is a {@link ProxyDelegationCriteria} which gets converted to {@link Specification},
 * in a way that all the filters must apply.
 * It returns a {@link Page} of {@link ProxyDelegationDTO} which fulfills the criteria.
 */
@Service
@Transactional(readOnly = true)
public class ProxyDelegationQueryService extends QueryService<ProxyDelegation> {

    private static final Logger LOG = LoggerFactory.getLogger(ProxyDelegationQueryService.class);

    private final ProxyDelegationRepository proxyDelegationRepository;

    private final ProxyDelegationMapper proxyDelegationMapper;

    public ProxyDelegationQueryService(ProxyDelegationRepository proxyDelegationRepository, ProxyDelegationMapper proxyDelegationMapper) {
        this.proxyDelegationRepository = proxyDelegationRepository;
        this.proxyDelegationMapper = proxyDelegationMapper;
    }

    /**
     * Return a {@link Page} of {@link ProxyDelegationDTO} which matches the criteria from the database.
     * @param criteria The object which holds all the filters, which the entities should match.
     * @param page The page, which should be returned.
     * @return the matching entities.
     */
    @Transactional(readOnly = true)
    public Page<ProxyDelegationDTO> findByCriteria(ProxyDelegationCriteria criteria, Pageable page) {
        LOG.debug("find by criteria : {}, page: {}", criteria, page);
        final Specification<ProxyDelegation> specification = createSpecification(criteria);
        return proxyDelegationRepository.findAll(specification, page).map(proxyDelegationMapper::toDto);
    }

    /**
     * Return the number of matching entities in the database.
     * @param criteria The object which holds all the filters, which the entities should match.
     * @return the number of matching entities.
     */
    @Transactional(readOnly = true)
    public long countByCriteria(ProxyDelegationCriteria criteria) {
        LOG.debug("count by criteria : {}", criteria);
        final Specification<ProxyDelegation> specification = createSpecification(criteria);
        return proxyDelegationRepository.count(specification);
    }

    /**
     * Function to convert {@link ProxyDelegationCriteria} to a {@link Specification}
     * @param criteria The object which holds all the filters, which the entities should match.
     * @return the matching {@link Specification} of the entity.
     */
    protected Specification<ProxyDelegation> createSpecification(ProxyDelegationCriteria criteria) {
        Specification<ProxyDelegation> specification = Specification.unrestricted();
        specification = specification.and((root, query, builder) -> {
            if (Long.class != query.getResultType()) {
                root.fetch(ProxyDelegation_.ward, JoinType.LEFT);
                root.fetch(ProxyDelegation_.delegator, JoinType.LEFT);
                root.fetch(ProxyDelegation_.delegatee, JoinType.LEFT);
            }
            return null;
        });
        if (criteria != null) {
            // This has to be called first, because the distinct method returns null
            specification = specification.and(
                Specification.allOf(
                    Boolean.TRUE.equals(criteria.getDistinct()) ? distinct(criteria.getDistinct()) : Specification.unrestricted(),
                    buildRangeSpecification(criteria.getId(), ProxyDelegation_.id),
                    buildSpecification(criteria.getScope(), ProxyDelegation_.scope),
                    buildSpecification(criteria.getCategory(), ProxyDelegation_.category),
                    buildRangeSpecification(criteria.getDelegatedDate(), ProxyDelegation_.delegatedDate),
                    buildRangeSpecification(criteria.getExpiryDate(), ProxyDelegation_.expiryDate),
                    buildSpecification(criteria.getActive(), ProxyDelegation_.active),
                    buildSpecification(criteria.getWardId(), root -> root.join(ProxyDelegation_.ward, JoinType.LEFT).get(Ward_.id)),
                    buildSpecification(criteria.getDelegatorId(), root ->
                        root.join(ProxyDelegation_.delegator, JoinType.LEFT).get(User_.id)
                    ),
                    buildSpecification(criteria.getDelegateeId(), root ->
                        root.join(ProxyDelegation_.delegatee, JoinType.LEFT).get(User_.id)
                    )
                )
            );
        }
        return specification;
    }
}
