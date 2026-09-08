package com.divisosoft.spotfix.repository;

import com.divisosoft.spotfix.domain.WardProposal;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the WardProposal entity.
 */
@Repository
public interface WardProposalRepository extends JpaRepository<WardProposal, Long>, JpaSpecificationExecutor<WardProposal> {
    @Query("select wardProposal from WardProposal wardProposal where wardProposal.proposer.login = ?#{authentication.name}")
    List<WardProposal> findByProposerIsCurrentUser();

    default Optional<WardProposal> findOneWithEagerRelationships(Long id) {
        return this.findOneWithToOneRelationships(id);
    }

    default List<WardProposal> findAllWithEagerRelationships() {
        return this.findAllWithToOneRelationships();
    }

    default Page<WardProposal> findAllWithEagerRelationships(Pageable pageable) {
        return this.findAllWithToOneRelationships(pageable);
    }

    @Query(
        value = "select wardProposal from WardProposal wardProposal left join fetch wardProposal.proposer",
        countQuery = "select count(wardProposal) from WardProposal wardProposal"
    )
    Page<WardProposal> findAllWithToOneRelationships(Pageable pageable);

    @Query("select wardProposal from WardProposal wardProposal left join fetch wardProposal.proposer")
    List<WardProposal> findAllWithToOneRelationships();

    @Query("select wardProposal from WardProposal wardProposal left join fetch wardProposal.proposer where wardProposal.id =:id")
    Optional<WardProposal> findOneWithToOneRelationships(@Param("id") Long id);
}
