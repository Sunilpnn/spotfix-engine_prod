package com.divisosoft.spotfix.repository;

import com.divisosoft.spotfix.domain.WardMemberRating;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the WardMemberRating entity.
 */
@Repository
public interface WardMemberRatingRepository extends JpaRepository<WardMemberRating, Long>, JpaSpecificationExecutor<WardMemberRating> {
    @Query("select wardMemberRating from WardMemberRating wardMemberRating where wardMemberRating.citizen.login = ?#{authentication.name}")
    List<WardMemberRating> findByCitizenIsCurrentUser();

    default Optional<WardMemberRating> findOneWithEagerRelationships(Long id) {
        return this.findOneWithToOneRelationships(id);
    }

    default List<WardMemberRating> findAllWithEagerRelationships() {
        return this.findAllWithToOneRelationships();
    }

    default Page<WardMemberRating> findAllWithEagerRelationships(Pageable pageable) {
        return this.findAllWithToOneRelationships(pageable);
    }

    @Query(
        value = "select wardMemberRating from WardMemberRating wardMemberRating left join fetch wardMemberRating.citizen",
        countQuery = "select count(wardMemberRating) from WardMemberRating wardMemberRating"
    )
    Page<WardMemberRating> findAllWithToOneRelationships(Pageable pageable);

    @Query("select wardMemberRating from WardMemberRating wardMemberRating left join fetch wardMemberRating.citizen")
    List<WardMemberRating> findAllWithToOneRelationships();

    @Query(
        "select wardMemberRating from WardMemberRating wardMemberRating left join fetch wardMemberRating.citizen where wardMemberRating.id =:id"
    )
    Optional<WardMemberRating> findOneWithToOneRelationships(@Param("id") Long id);
}
