package com.divisosoft.spotfix.repository;

import com.divisosoft.spotfix.domain.MilestoneAudit;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the MilestoneAudit entity.
 */
@Repository
public interface MilestoneAuditRepository extends JpaRepository<MilestoneAudit, Long>, JpaSpecificationExecutor<MilestoneAudit> {
    @Query("select milestoneAudit from MilestoneAudit milestoneAudit where milestoneAudit.auditor.login = ?#{authentication.name}")
    List<MilestoneAudit> findByAuditorIsCurrentUser();

    default Optional<MilestoneAudit> findOneWithEagerRelationships(Long id) {
        return this.findOneWithToOneRelationships(id);
    }

    default List<MilestoneAudit> findAllWithEagerRelationships() {
        return this.findAllWithToOneRelationships();
    }

    default Page<MilestoneAudit> findAllWithEagerRelationships(Pageable pageable) {
        return this.findAllWithToOneRelationships(pageable);
    }

    @Query(
        value = "select milestoneAudit from MilestoneAudit milestoneAudit left join fetch milestoneAudit.auditor",
        countQuery = "select count(milestoneAudit) from MilestoneAudit milestoneAudit"
    )
    Page<MilestoneAudit> findAllWithToOneRelationships(Pageable pageable);

    @Query("select milestoneAudit from MilestoneAudit milestoneAudit left join fetch milestoneAudit.auditor")
    List<MilestoneAudit> findAllWithToOneRelationships();

    @Query("select milestoneAudit from MilestoneAudit milestoneAudit left join fetch milestoneAudit.auditor where milestoneAudit.id =:id")
    Optional<MilestoneAudit> findOneWithToOneRelationships(@Param("id") Long id);
}
