package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.domain.*; // for static metamodels
import com.divisosoft.spotfix.domain.MilestoneAudit;
import com.divisosoft.spotfix.repository.MilestoneAuditRepository;
import com.divisosoft.spotfix.service.criteria.MilestoneAuditCriteria;
import com.divisosoft.spotfix.service.dto.MilestoneAuditDTO;
import com.divisosoft.spotfix.service.mapper.MilestoneAuditMapper;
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
 * Service for executing complex queries for {@link MilestoneAudit} entities in the database.
 * The main input is a {@link MilestoneAuditCriteria} which gets converted to {@link Specification},
 * in a way that all the filters must apply.
 * It returns a {@link Page} of {@link MilestoneAuditDTO} which fulfills the criteria.
 */
@Service
@Transactional(readOnly = true)
public class MilestoneAuditQueryService extends QueryService<MilestoneAudit> {

    private static final Logger LOG = LoggerFactory.getLogger(MilestoneAuditQueryService.class);

    private final MilestoneAuditRepository milestoneAuditRepository;

    private final MilestoneAuditMapper milestoneAuditMapper;

    public MilestoneAuditQueryService(MilestoneAuditRepository milestoneAuditRepository, MilestoneAuditMapper milestoneAuditMapper) {
        this.milestoneAuditRepository = milestoneAuditRepository;
        this.milestoneAuditMapper = milestoneAuditMapper;
    }

    /**
     * Return a {@link Page} of {@link MilestoneAuditDTO} which matches the criteria from the database.
     * @param criteria The object which holds all the filters, which the entities should match.
     * @param page The page, which should be returned.
     * @return the matching entities.
     */
    @Transactional(readOnly = true)
    public Page<MilestoneAuditDTO> findByCriteria(MilestoneAuditCriteria criteria, Pageable page) {
        LOG.debug("find by criteria : {}, page: {}", criteria, page);
        final Specification<MilestoneAudit> specification = createSpecification(criteria);
        return milestoneAuditRepository.findAll(specification, page).map(milestoneAuditMapper::toDto);
    }

    /**
     * Return the number of matching entities in the database.
     * @param criteria The object which holds all the filters, which the entities should match.
     * @return the number of matching entities.
     */
    @Transactional(readOnly = true)
    public long countByCriteria(MilestoneAuditCriteria criteria) {
        LOG.debug("count by criteria : {}", criteria);
        final Specification<MilestoneAudit> specification = createSpecification(criteria);
        return milestoneAuditRepository.count(specification);
    }

    /**
     * Function to convert {@link MilestoneAuditCriteria} to a {@link Specification}
     * @param criteria The object which holds all the filters, which the entities should match.
     * @return the matching {@link Specification} of the entity.
     */
    protected Specification<MilestoneAudit> createSpecification(MilestoneAuditCriteria criteria) {
        Specification<MilestoneAudit> specification = Specification.unrestricted();
        specification = specification.and((root, query, builder) -> {
            if (Long.class != query.getResultType()) {
                root.fetch(MilestoneAudit_.workPlan, JoinType.LEFT);
                root.fetch(MilestoneAudit_.auditor, JoinType.LEFT);
            }
            return null;
        });
        if (criteria != null) {
            // This has to be called first, because the distinct method returns null
            specification = specification.and(
                Specification.allOf(
                    Boolean.TRUE.equals(criteria.getDistinct()) ? distinct(criteria.getDistinct()) : Specification.unrestricted(),
                    buildRangeSpecification(criteria.getId(), MilestoneAudit_.id),
                    buildStringSpecification(criteria.getVerifiedMilestone(), MilestoneAudit_.verifiedMilestone),
                    buildSpecification(criteria.getIsSatisfactory(), MilestoneAudit_.isSatisfactory),
                    buildRangeSpecification(criteria.getAuditDate(), MilestoneAudit_.auditDate),
                    buildRangeSpecification(criteria.getLatitude(), MilestoneAudit_.latitude),
                    buildRangeSpecification(criteria.getLongitude(), MilestoneAudit_.longitude),
                    buildSpecification(criteria.getWorkPlanId(), root ->
                        root.join(MilestoneAudit_.workPlan, JoinType.LEFT).get(WorkPlan_.id)
                    ),
                    buildSpecification(criteria.getAuditorId(), root -> root.join(MilestoneAudit_.auditor, JoinType.LEFT).get(User_.id))
                )
            );
        }
        return specification;
    }
}
