package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.domain.Ticket;
import com.divisosoft.spotfix.repository.TicketRepository;
import com.divisosoft.spotfix.service.criteria.TicketCriteria;
import com.divisosoft.spotfix.service.dto.TicketDTO;
import com.divisosoft.spotfix.service.mapper.TicketMapper;
import jakarta.persistence.criteria.Expression;
import jakarta.persistence.criteria.JoinType;
import jakarta.persistence.criteria.Path;
import java.time.Instant;
import java.util.List;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tech.jhipster.service.QueryService;
import tech.jhipster.service.filter.DoubleFilter;
import tech.jhipster.service.filter.Filter;
import tech.jhipster.service.filter.InstantFilter;
import tech.jhipster.service.filter.LongFilter;
import tech.jhipster.service.filter.StringFilter;

@Service
@Transactional(readOnly = true)
public class TicketQueryService extends QueryService<Ticket> {

    private static final Logger LOG = LoggerFactory.getLogger(TicketQueryService.class);

    private final TicketRepository ticketRepository;

    private final TicketMapper ticketMapper;

    public TicketQueryService(TicketRepository ticketRepository, TicketMapper ticketMapper) {
        this.ticketRepository = ticketRepository;
        this.ticketMapper = ticketMapper;
    }

    @Transactional(readOnly = true)
    public List<TicketDTO> findByCriteria(TicketCriteria criteria) {
        LOG.debug("find by criteria : {}", criteria);
        final Specification<Ticket> specification = createSpecification(criteria);
        return ticketMapper.toDto(ticketRepository.findAll(specification));
    }

    @Transactional(readOnly = true)
    public Page<TicketDTO> findByCriteria(TicketCriteria criteria, Pageable page) {
        LOG.debug("find by criteria : {}, page: {}", criteria, page);
        final Specification<Ticket> specification = createSpecification(criteria);
        return ticketRepository.findAll(specification, page).map(ticketMapper::toDto);
    }

    @Transactional(readOnly = true)
    public long countByCriteria(TicketCriteria criteria) {
        LOG.debug("count by criteria : {}", criteria);
        final Specification<Ticket> specification = createSpecification(criteria);
        return ticketRepository.count(specification);
    }

    protected Specification<Ticket> createSpecification(TicketCriteria criteria) {
        Specification<Ticket> specification = (root, query, cb) -> cb.conjunction();
        if (criteria == null) {
            return specification;
        }

        if (Boolean.TRUE.equals(criteria.getDistinct())) {
            specification = specification.and((root, query, cb) -> {
                if (query != null) {
                    query.distinct(true);
                }
                return cb.conjunction();
            });
        }

        if (criteria.getId() != null) {
            specification = specification.and(longFilterSpec(criteria.getId(), "id"));
        }
        if (criteria.getTitle() != null) {
            specification = specification.and(stringFilterSpec(criteria.getTitle(), "title"));
        }
        if (criteria.getDescription() != null) {
            String contains = criteria.getDescription().getContains();
            if (contains != null && !contains.isBlank()) {
                String pattern = "%" + contains.trim().toLowerCase() + "%";
                specification = specification.and((root, query, cb) ->
                    cb.or(
                        cb.like(cb.lower(root.get("description").as(String.class)), pattern),
                        cb.like(cb.lower(root.get("title").as(String.class)), pattern)
                    )
                );
            } else {
                specification = specification.and(stringFilterSpec(criteria.getDescription(), "description"));
            }
        }
        if (criteria.getWardName() != null) {
            String wardContains = criteria.getWardName().getContains();
            if (wardContains != null && !wardContains.isBlank()) {
                String wardPattern = "%" + wardContains.trim().toLowerCase() + "%";
                specification = specification.and((root, query, cb) -> {
                    var wardJoin = root.join("ward", JoinType.LEFT);
                    return cb.or(
                        cb.like(cb.lower(wardJoin.get("name").as(String.class)), wardPattern),
                        cb.like(cb.lower(wardJoin.get("wardNumber").as(String.class)), wardPattern)
                    );
                });
            }
        }
        if (criteria.getStatus() != null) {
            specification = specification.and(enumFilterSpec(criteria.getStatus(), "status"));
        }
        if (criteria.getPriority() != null) {
            specification = specification.and(enumFilterSpec(criteria.getPriority(), "priority"));
        }
        if (criteria.getVisibility() != null) {
            specification = specification.and(enumFilterSpec(criteria.getVisibility(), "visibility"));
        }
        if (criteria.getCategory() != null) {
            specification = specification.and(enumFilterSpec(criteria.getCategory(), "category"));
        }
        if (criteria.getCreatedDate() != null) {
            specification = specification.and(instantFilterSpec(criteria.getCreatedDate(), "createdDate"));
        }
        if (criteria.getUpdatedDate() != null) {
            specification = specification.and(instantFilterSpec(criteria.getUpdatedDate(), "updatedDate"));
        }
        if (criteria.getExpectedResolutionDate() != null) {
            specification = specification.and(instantFilterSpec(criteria.getExpectedResolutionDate(), "expectedResolutionDate"));
        }
        if (criteria.getResolvedDate() != null) {
            specification = specification.and(instantFilterSpec(criteria.getResolvedDate(), "resolvedDate"));
        }
        if (criteria.getAiDuplicate() != null) {
            specification = specification.and(booleanFilterSpec(criteria.getAiDuplicate(), "aiDuplicate"));
        }
        if (criteria.getDuplicateScore() != null) {
            specification = specification.and(doubleFilterSpec(criteria.getDuplicateScore(), "duplicateScore"));
        }
        if (criteria.getAiConfidence() != null) {
            specification = specification.and(doubleFilterSpec(criteria.getAiConfidence(), "aiConfidence"));
        }
        if (criteria.getDeleted() != null) {
            specification = specification.and(booleanFilterSpec(criteria.getDeleted(), "deleted"));
        }
        if (criteria.getDeletedDate() != null) {
            specification = specification.and(instantFilterSpec(criteria.getDeletedDate(), "deletedDate"));
        }
        if (criteria.getReportedById() != null) {
            specification = specification.and(joinIdSpec(criteria.getReportedById(), "reportedBy"));
        }
        if (criteria.getLocationId() != null) {
            specification = specification.and(joinIdSpec(criteria.getLocationId(), "location"));
        }
        if (criteria.getWardId() != null) {
            specification = specification.and(joinIdSpec(criteria.getWardId(), "ward"));
        }
        if (criteria.getAssignedDepartmentId() != null) {
            specification = specification.and(joinIdSpec(criteria.getAssignedDepartmentId(), "assignedDepartment"));
        }
        if (criteria.getDuplicateTicketId() != null) {
            specification = specification.and(joinIdSpec(criteria.getDuplicateTicketId(), "duplicateTicket"));
        }
        if (criteria.getLatitude() != null && criteria.getLongitude() != null && criteria.getRadiusKm() != null) {
            specification = specification.and(
                withinRadiusKm(criteria.getLatitude(), criteria.getLongitude(), criteria.getRadiusKm())
            );
        }

        return specification;
    }

    private Specification<Ticket> stringFilterSpec(StringFilter filter, String fieldName) {
        return (root, query, cb) -> {
            Path<String> path = root.get(fieldName);
            if (filter.getEquals() != null) return cb.equal(path, filter.getEquals());
            if (filter.getNotEquals() != null) return cb.notEqual(path, filter.getNotEquals());
            if (filter.getContains() != null) {
                return cb.like(cb.lower(path), "%" + filter.getContains().toLowerCase() + "%");
            }
            if (filter.getDoesNotContain() != null) {
                return cb.notLike(cb.lower(path), "%" + filter.getDoesNotContain().toLowerCase() + "%");
            }
            if (filter.getIn() != null && !filter.getIn().isEmpty()) return path.in(filter.getIn());
            if (filter.getSpecified() != null) {
                return Boolean.TRUE.equals(filter.getSpecified()) ? cb.isNotNull(path) : cb.isNull(path);
            }
            return cb.conjunction();
        };
    }

    private Specification<Ticket> longFilterSpec(LongFilter filter, String fieldName) {
        return (root, query, cb) -> {
            Path<Long> path = root.get(fieldName);
            if (filter.getEquals() != null) return cb.equal(path, filter.getEquals());
            if (filter.getNotEquals() != null) return cb.notEqual(path, filter.getNotEquals());
            if (filter.getGreaterThan() != null) return cb.greaterThan(path, filter.getGreaterThan());
            if (filter.getGreaterThanOrEqual() != null) return cb.greaterThanOrEqualTo(path, filter.getGreaterThanOrEqual());
            if (filter.getLessThan() != null) return cb.lessThan(path, filter.getLessThan());
            if (filter.getLessThanOrEqual() != null) return cb.lessThanOrEqualTo(path, filter.getLessThanOrEqual());
            if (filter.getIn() != null && !filter.getIn().isEmpty()) return path.in(filter.getIn());
            if (filter.getSpecified() != null) {
                return Boolean.TRUE.equals(filter.getSpecified()) ? cb.isNotNull(path) : cb.isNull(path);
            }
            return cb.conjunction();
        };
    }

    private Specification<Ticket> doubleFilterSpec(DoubleFilter filter, String fieldName) {
        return (root, query, cb) -> {
            Path<Double> path = root.get(fieldName);
            if (filter.getEquals() != null) return cb.equal(path, filter.getEquals());
            if (filter.getNotEquals() != null) return cb.notEqual(path, filter.getNotEquals());
            if (filter.getGreaterThan() != null) return cb.greaterThan(path, filter.getGreaterThan());
            if (filter.getGreaterThanOrEqual() != null) return cb.greaterThanOrEqualTo(path, filter.getGreaterThanOrEqual());
            if (filter.getLessThan() != null) return cb.lessThan(path, filter.getLessThan());
            if (filter.getLessThanOrEqual() != null) return cb.lessThanOrEqualTo(path, filter.getLessThanOrEqual());
            if (filter.getSpecified() != null) {
                return Boolean.TRUE.equals(filter.getSpecified()) ? cb.isNotNull(path) : cb.isNull(path);
            }
            return cb.conjunction();
        };
    }

    private Specification<Ticket> instantFilterSpec(InstantFilter filter, String fieldName) {
        return (root, query, cb) -> {
            Path<Instant> path = root.get(fieldName);
            if (filter.getEquals() != null) return cb.equal(path, filter.getEquals());
            if (filter.getNotEquals() != null) return cb.notEqual(path, filter.getNotEquals());
            if (filter.getGreaterThan() != null) return cb.greaterThan(path, filter.getGreaterThan());
            if (filter.getGreaterThanOrEqual() != null) return cb.greaterThanOrEqualTo(path, filter.getGreaterThanOrEqual());
            if (filter.getLessThan() != null) return cb.lessThan(path, filter.getLessThan());
            if (filter.getLessThanOrEqual() != null) return cb.lessThanOrEqualTo(path, filter.getLessThanOrEqual());
            if (filter.getSpecified() != null) {
                return Boolean.TRUE.equals(filter.getSpecified()) ? cb.isNotNull(path) : cb.isNull(path);
            }
            return cb.conjunction();
        };
    }

    private Specification<Ticket> booleanFilterSpec(Filter<Boolean> filter, String fieldName) {
        return (root, query, cb) -> {
            Path<Boolean> path = root.get(fieldName);
            if (filter.getEquals() != null) return cb.equal(path, filter.getEquals());
            if (filter.getNotEquals() != null) return cb.notEqual(path, filter.getNotEquals());
            if (filter.getSpecified() != null) {
                return Boolean.TRUE.equals(filter.getSpecified()) ? cb.isNotNull(path) : cb.isNull(path);
            }
            return cb.conjunction();
        };
    }

    private <E extends Enum<E>> Specification<Ticket> enumFilterSpec(Filter<E> filter, String fieldName) {
        return (root, query, cb) -> {
            Path<E> path = root.get(fieldName);
            if (filter.getEquals() != null) return cb.equal(path, filter.getEquals());
            if (filter.getNotEquals() != null) return cb.notEqual(path, filter.getNotEquals());
            if (filter.getIn() != null && !filter.getIn().isEmpty()) return path.in(filter.getIn());
            if (filter.getSpecified() != null) {
                return Boolean.TRUE.equals(filter.getSpecified()) ? cb.isNotNull(path) : cb.isNull(path);
            }
            return cb.conjunction();
        };
    }

    private Specification<Ticket> joinIdSpec(LongFilter filter, String relationName) {
        return (root, query, cb) -> {
            var join = root.join(relationName, JoinType.LEFT);
            Path<Long> idPath = join.get("id");
            if (filter.getEquals() != null) return cb.equal(idPath, filter.getEquals());
            if (filter.getNotEquals() != null) return cb.notEqual(idPath, filter.getNotEquals());
            if (filter.getIn() != null && !filter.getIn().isEmpty()) return idPath.in(filter.getIn());
            if (filter.getSpecified() != null) {
                return Boolean.TRUE.equals(filter.getSpecified()) ? cb.isNotNull(idPath) : cb.isNull(idPath);
            }
            return cb.conjunction();
        };
    }

    private Specification<Ticket> withinRadiusKm(double userLat, double userLon, double radiusKm) {
        return (root, query, cb) -> {
            var locationJoin = root.join("location", JoinType.INNER);
            Expression<Double> latExpr = locationJoin.get("latitude");
            Expression<Double> lonExpr = locationJoin.get("longitude");

            double latDelta = radiusKm / 111.045;
            double lonDelta = radiusKm / (111.045 * Math.max(0.1, Math.cos(Math.toRadians(userLat))));

            var boundingBox = cb.and(
                cb.isNotNull(latExpr),
                cb.isNotNull(lonExpr),
                cb.between(latExpr, userLat - latDelta, userLat + latDelta),
                cb.between(lonExpr, userLon - lonDelta, userLon + lonDelta)
            );

            double userLatRad = Math.toRadians(userLat);
            double userLonRad = Math.toRadians(userLon);
            double degToRad = Math.PI / 180.0;

            var lat2Rad = cb.prod(latExpr, degToRad);
            var lon2Rad = cb.prod(lonExpr, degToRad);

            var cosLat2 = cb.function("cos", Double.class, lat2Rad);
            var sinLat2 = cb.function("sin", Double.class, lat2Rad);
            var cosLonDiff = cb.function("cos", Double.class, cb.diff(lon2Rad, userLonRad));

            var cosAngle = cb.sum(
                cb.prod(cb.prod(Math.cos(userLatRad), cosLat2), cosLonDiff),
                cb.prod(Math.sin(userLatRad), sinLat2)
            );

            var clampedCos = cb.function(
                "least",
                Double.class,
                cb.literal(1.0),
                cb.function("greatest", Double.class, cb.literal(-1.0), cosAngle)
            );

            var distanceKm = cb.prod(6371.0, cb.function("acos", Double.class, clampedCos));

            return cb.and(boundingBox, cb.lessThanOrEqualTo(distanceKm, radiusKm));
        };
    }
}