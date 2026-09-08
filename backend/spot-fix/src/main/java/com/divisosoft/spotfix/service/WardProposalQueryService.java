package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.domain.*; // for static metamodels
import com.divisosoft.spotfix.domain.WardProposal;
import com.divisosoft.spotfix.repository.WardProposalRepository;
import com.divisosoft.spotfix.service.criteria.WardProposalCriteria;
import com.divisosoft.spotfix.service.dto.WardProposalDTO;
import com.divisosoft.spotfix.service.mapper.WardProposalMapper;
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
 * Service for executing complex queries for {@link WardProposal} entities in the database.
 * The main input is a {@link WardProposalCriteria} which gets converted to {@link Specification},
 * in a way that all the filters must apply.
 * It returns a {@link Page} of {@link WardProposalDTO} which fulfills the criteria.
 */
@Service
@Transactional(readOnly = true)
public class WardProposalQueryService extends QueryService<WardProposal> {

    private static final Logger LOG = LoggerFactory.getLogger(WardProposalQueryService.class);

    private final WardProposalRepository wardProposalRepository;

    private final WardProposalMapper wardProposalMapper;

    public WardProposalQueryService(WardProposalRepository wardProposalRepository, WardProposalMapper wardProposalMapper) {
        this.wardProposalRepository = wardProposalRepository;
        this.wardProposalMapper = wardProposalMapper;
    }

    /**
     * Return a {@link Page} of {@link WardProposalDTO} which matches the criteria from the database.
     * @param criteria The object which holds all the filters, which the entities should match.
     * @param page The page, which should be returned.
     * @return the matching entities.
     */
    @Transactional(readOnly = true)
    public Page<WardProposalDTO> findByCriteria(WardProposalCriteria criteria, Pageable page) {
        LOG.debug("find by criteria : {}, page: {}", criteria, page);
        final Specification<WardProposal> specification = createSpecification(criteria);
        return wardProposalRepository.findAll(specification, page).map(wardProposalMapper::toDto);
    }

    /**
     * Return the number of matching entities in the database.
     * @param criteria The object which holds all the filters, which the entities should match.
     * @return the number of matching entities.
     */
    @Transactional(readOnly = true)
    public long countByCriteria(WardProposalCriteria criteria) {
        LOG.debug("count by criteria : {}", criteria);
        final Specification<WardProposal> specification = createSpecification(criteria);
        return wardProposalRepository.count(specification);
    }

    /**
     * Function to convert {@link WardProposalCriteria} to a {@link Specification}
     * @param criteria The object which holds all the filters, which the entities should match.
     * @return the matching {@link Specification} of the entity.
     */
    protected Specification<WardProposal> createSpecification(WardProposalCriteria criteria) {
        Specification<WardProposal> specification = Specification.unrestricted();
        specification = specification.and((root, query, builder) -> {
            if (Long.class != query.getResultType()) {
                root.fetch(WardProposal_.ward, JoinType.LEFT);
                root.fetch(WardProposal_.proposer, JoinType.LEFT);
            }
            return null;
        });
        if (criteria != null) {
            // This has to be called first, because the distinct method returns null
            specification = specification.and(
                Specification.allOf(
                    Boolean.TRUE.equals(criteria.getDistinct()) ? distinct(criteria.getDistinct()) : Specification.unrestricted(),
                    buildRangeSpecification(criteria.getId(), WardProposal_.id),
                    buildStringSpecification(criteria.getTitle(), WardProposal_.title),
                    buildSpecification(criteria.getCategory(), WardProposal_.category),
                    buildRangeSpecification(criteria.getEstimatedCost(), WardProposal_.estimatedCost),
                    buildSpecification(criteria.getStatus(), WardProposal_.status),
                    buildSpecification(criteria.getWardSabhaEligible(), WardProposal_.wardSabhaEligible),
                    buildRangeSpecification(criteria.getSupportCount(), WardProposal_.supportCount),
                    buildRangeSpecification(criteria.getCreatedDate(), WardProposal_.createdDate),
                    buildRangeSpecification(criteria.getDeadline(), WardProposal_.deadline),
                    buildSpecification(criteria.getWardId(), root -> root.join(WardProposal_.ward, JoinType.LEFT).get(Ward_.id)),
                    buildSpecification(criteria.getProposerId(), root -> root.join(WardProposal_.proposer, JoinType.LEFT).get(User_.id))
                )
            );
        }
        return specification;
    }
}
