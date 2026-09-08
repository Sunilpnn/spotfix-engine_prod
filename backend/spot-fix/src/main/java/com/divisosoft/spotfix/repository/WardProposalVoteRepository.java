package com.divisosoft.spotfix.repository;

import com.divisosoft.spotfix.domain.WardProposalVote;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the WardProposalVote entity.
 */
@Repository
public interface WardProposalVoteRepository extends JpaRepository<WardProposalVote, Long> {
    @Query("select wardProposalVote from WardProposalVote wardProposalVote where wardProposalVote.voter.login = ?#{authentication.name}")
    List<WardProposalVote> findByVoterIsCurrentUser();

    default Optional<WardProposalVote> findOneWithEagerRelationships(Long id) {
        return this.findOneWithToOneRelationships(id);
    }

    default List<WardProposalVote> findAllWithEagerRelationships() {
        return this.findAllWithToOneRelationships();
    }

    default Page<WardProposalVote> findAllWithEagerRelationships(Pageable pageable) {
        return this.findAllWithToOneRelationships(pageable);
    }

    @Query(
        value = "select wardProposalVote from WardProposalVote wardProposalVote left join fetch wardProposalVote.voter",
        countQuery = "select count(wardProposalVote) from WardProposalVote wardProposalVote"
    )
    Page<WardProposalVote> findAllWithToOneRelationships(Pageable pageable);

    @Query("select wardProposalVote from WardProposalVote wardProposalVote left join fetch wardProposalVote.voter")
    List<WardProposalVote> findAllWithToOneRelationships();

    @Query(
        "select wardProposalVote from WardProposalVote wardProposalVote left join fetch wardProposalVote.voter where wardProposalVote.id =:id"
    )
    Optional<WardProposalVote> findOneWithToOneRelationships(@Param("id") Long id);
}
