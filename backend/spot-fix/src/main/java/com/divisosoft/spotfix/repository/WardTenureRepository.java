package com.divisosoft.spotfix.repository;

import com.divisosoft.spotfix.domain.WardTenure;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the WardTenure entity.
 */
@Repository
public interface WardTenureRepository extends JpaRepository<WardTenure, Long> {
    @Query("select wardTenure from WardTenure wardTenure where wardTenure.member.login = ?#{authentication.name}")
    List<WardTenure> findByMemberIsCurrentUser();

    default Optional<WardTenure> findOneWithEagerRelationships(Long id) {
        return this.findOneWithToOneRelationships(id);
    }

    default List<WardTenure> findAllWithEagerRelationships() {
        return this.findAllWithToOneRelationships();
    }

    default Page<WardTenure> findAllWithEagerRelationships(Pageable pageable) {
        return this.findAllWithToOneRelationships(pageable);
    }

    @Query(
        value = "select wardTenure from WardTenure wardTenure left join fetch wardTenure.member",
        countQuery = "select count(wardTenure) from WardTenure wardTenure"
    )
    Page<WardTenure> findAllWithToOneRelationships(Pageable pageable);

    @Query("select wardTenure from WardTenure wardTenure left join fetch wardTenure.member")
    List<WardTenure> findAllWithToOneRelationships();

    @Query("select wardTenure from WardTenure wardTenure left join fetch wardTenure.member where wardTenure.id =:id")
    Optional<WardTenure> findOneWithToOneRelationships(@Param("id") Long id);
}
