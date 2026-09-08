package com.divisosoft.spotfix.repository;

import com.divisosoft.spotfix.domain.PointTransaction;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the PointTransaction entity.
 */
@Repository
public interface PointTransactionRepository extends JpaRepository<PointTransaction, Long> {
    @Query("select pointTransaction from PointTransaction pointTransaction where pointTransaction.user.login = ?#{authentication.name}")
    List<PointTransaction> findByUserIsCurrentUser();

    default Optional<PointTransaction> findOneWithEagerRelationships(Long id) {
        return this.findOneWithToOneRelationships(id);
    }

    default List<PointTransaction> findAllWithEagerRelationships() {
        return this.findAllWithToOneRelationships();
    }

    default Page<PointTransaction> findAllWithEagerRelationships(Pageable pageable) {
        return this.findAllWithToOneRelationships(pageable);
    }

    @Query(
        value = "select pointTransaction from PointTransaction pointTransaction left join fetch pointTransaction.user",
        countQuery = "select count(pointTransaction) from PointTransaction pointTransaction"
    )
    Page<PointTransaction> findAllWithToOneRelationships(Pageable pageable);

    @Query("select pointTransaction from PointTransaction pointTransaction left join fetch pointTransaction.user")
    List<PointTransaction> findAllWithToOneRelationships();

    @Query(
        "select pointTransaction from PointTransaction pointTransaction left join fetch pointTransaction.user where pointTransaction.id =:id"
    )
    Optional<PointTransaction> findOneWithToOneRelationships(@Param("id") Long id);
}
