package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.domain.*; // for static metamodels
import com.divisosoft.spotfix.domain.Ward;
import com.divisosoft.spotfix.repository.WardRepository;
import com.divisosoft.spotfix.service.criteria.WardCriteria;
import com.divisosoft.spotfix.service.dto.WardDTO;
import com.divisosoft.spotfix.service.mapper.WardMapper;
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
 * Service for executing complex queries for {@link Ward} entities in the database.
 * The main input is a {@link WardCriteria} which gets converted to {@link Specification},
 * in a way that all the filters must apply.
 * It returns a {@link Page} of {@link WardDTO} which fulfills the criteria.
 */
@Service
@Transactional(readOnly = true)
public class WardQueryService extends QueryService<Ward> {

    private static final Logger LOG = LoggerFactory.getLogger(WardQueryService.class);

    private final WardRepository wardRepository;

    private final WardMapper wardMapper;

    public WardQueryService(WardRepository wardRepository, WardMapper wardMapper) {
        this.wardRepository = wardRepository;
        this.wardMapper = wardMapper;
    }

    /**
     * Return a {@link Page} of {@link WardDTO} which matches the criteria from the database.
     * @param criteria The object which holds all the filters, which the entities should match.
     * @param page The page, which should be returned.
     * @return the matching entities.
     */
    @Transactional(readOnly = true)
    public Page<WardDTO> findByCriteria(WardCriteria criteria, Pageable page) {
        LOG.debug("find by criteria : {}, page: {}", criteria, page);
        final Specification<Ward> specification = createSpecification(criteria);
        return wardRepository.findAll(specification, page).map(wardMapper::toDto);
    }

    /**
     * Return the number of matching entities in the database.
     * @param criteria The object which holds all the filters, which the entities should match.
     * @return the number of matching entities.
     */
    @Transactional(readOnly = true)
    public long countByCriteria(WardCriteria criteria) {
        LOG.debug("count by criteria : {}", criteria);
        final Specification<Ward> specification = createSpecification(criteria);
        return wardRepository.count(specification);
    }

    /**
     * Function to convert {@link WardCriteria} to a {@link Specification}
     * @param criteria The object which holds all the filters, which the entities should match.
     * @return the matching {@link Specification} of the entity.
     */
    protected Specification<Ward> createSpecification(WardCriteria criteria) {
        Specification<Ward> specification = Specification.unrestricted();
        specification = specification.and((root, query, builder) -> {
            if (Long.class != query.getResultType()) {
                root.fetch(Ward_.panchayat, JoinType.LEFT);
            }
            return null;
        });
        if (criteria != null) {
            // This has to be called first, because the distinct method returns null
            specification = specification.and(
                Specification.allOf(
                    Boolean.TRUE.equals(criteria.getDistinct()) ? distinct(criteria.getDistinct()) : Specification.unrestricted(),
                    buildRangeSpecification(criteria.getId(), Ward_.id),
                    buildRangeSpecification(criteria.getWardNumber(), Ward_.wardNumber),
                    buildStringSpecification(criteria.getName(), Ward_.name),
                    buildRangeSpecification(criteria.getDelimitationYear(), Ward_.delimitationYear),
                    buildRangeSpecification(criteria.getTotalVoters(), Ward_.totalVoters),
                    buildSpecification(criteria.getPanchayatId(), root -> root.join(Ward_.panchayat, JoinType.LEFT).get(GramaPanchayat_.id))
                )
            );
        }
        return specification;
    }
}
