package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.domain.*; // for static metamodels
import com.divisosoft.spotfix.domain.WardMemberRating;
import com.divisosoft.spotfix.repository.WardMemberRatingRepository;
import com.divisosoft.spotfix.service.criteria.WardMemberRatingCriteria;
import com.divisosoft.spotfix.service.dto.WardMemberRatingDTO;
import com.divisosoft.spotfix.service.mapper.WardMemberRatingMapper;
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
 * Service for executing complex queries for {@link WardMemberRating} entities in the database.
 * The main input is a {@link WardMemberRatingCriteria} which gets converted to {@link Specification},
 * in a way that all the filters must apply.
 * It returns a {@link Page} of {@link WardMemberRatingDTO} which fulfills the criteria.
 */
@Service
@Transactional(readOnly = true)
public class WardMemberRatingQueryService extends QueryService<WardMemberRating> {

    private static final Logger LOG = LoggerFactory.getLogger(WardMemberRatingQueryService.class);

    private final WardMemberRatingRepository wardMemberRatingRepository;

    private final WardMemberRatingMapper wardMemberRatingMapper;

    public WardMemberRatingQueryService(
        WardMemberRatingRepository wardMemberRatingRepository,
        WardMemberRatingMapper wardMemberRatingMapper
    ) {
        this.wardMemberRatingRepository = wardMemberRatingRepository;
        this.wardMemberRatingMapper = wardMemberRatingMapper;
    }

    /**
     * Return a {@link Page} of {@link WardMemberRatingDTO} which matches the criteria from the database.
     * @param criteria The object which holds all the filters, which the entities should match.
     * @param page The page, which should be returned.
     * @return the matching entities.
     */
    @Transactional(readOnly = true)
    public Page<WardMemberRatingDTO> findByCriteria(WardMemberRatingCriteria criteria, Pageable page) {
        LOG.debug("find by criteria : {}, page: {}", criteria, page);
        final Specification<WardMemberRating> specification = createSpecification(criteria);
        return wardMemberRatingRepository.findAll(specification, page).map(wardMemberRatingMapper::toDto);
    }

    /**
     * Return the number of matching entities in the database.
     * @param criteria The object which holds all the filters, which the entities should match.
     * @return the number of matching entities.
     */
    @Transactional(readOnly = true)
    public long countByCriteria(WardMemberRatingCriteria criteria) {
        LOG.debug("count by criteria : {}", criteria);
        final Specification<WardMemberRating> specification = createSpecification(criteria);
        return wardMemberRatingRepository.count(specification);
    }

    /**
     * Function to convert {@link WardMemberRatingCriteria} to a {@link Specification}
     * @param criteria The object which holds all the filters, which the entities should match.
     * @return the matching {@link Specification} of the entity.
     */
    protected Specification<WardMemberRating> createSpecification(WardMemberRatingCriteria criteria) {
        Specification<WardMemberRating> specification = Specification.unrestricted();
        specification = specification.and((root, query, builder) -> {
            if (Long.class != query.getResultType()) {
                root.fetch(WardMemberRating_.wardTenure, JoinType.LEFT);
                root.fetch(WardMemberRating_.citizen, JoinType.LEFT);
            }
            return null;
        });
        if (criteria != null) {
            // This has to be called first, because the distinct method returns null
            specification = specification.and(
                Specification.allOf(
                    Boolean.TRUE.equals(criteria.getDistinct()) ? distinct(criteria.getDistinct()) : Specification.unrestricted(),
                    buildRangeSpecification(criteria.getId(), WardMemberRating_.id),
                    buildRangeSpecification(criteria.getRatingScore(), WardMemberRating_.ratingScore),
                    buildRangeSpecification(criteria.getResponsivenessScore(), WardMemberRating_.responsivenessScore),
                    buildRangeSpecification(criteria.getExecutionScore(), WardMemberRating_.executionScore),
                    buildRangeSpecification(criteria.getCreatedDate(), WardMemberRating_.createdDate),
                    buildSpecification(criteria.getWardTenureId(), root ->
                        root.join(WardMemberRating_.wardTenure, JoinType.LEFT).get(WardTenure_.id)
                    ),
                    buildSpecification(criteria.getCitizenId(), root -> root.join(WardMemberRating_.citizen, JoinType.LEFT).get(User_.id))
                )
            );
        }
        return specification;
    }
}
