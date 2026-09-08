package com.divisosoft.spotfix.repository;

import com.divisosoft.spotfix.domain.ProxyDelegation;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the ProxyDelegation entity.
 */
@Repository
public interface ProxyDelegationRepository extends JpaRepository<ProxyDelegation, Long>, JpaSpecificationExecutor<ProxyDelegation> {
    @Query("select proxyDelegation from ProxyDelegation proxyDelegation where proxyDelegation.delegator.login = ?#{authentication.name}")
    List<ProxyDelegation> findByDelegatorIsCurrentUser();

    @Query("select proxyDelegation from ProxyDelegation proxyDelegation where proxyDelegation.delegatee.login = ?#{authentication.name}")
    List<ProxyDelegation> findByDelegateeIsCurrentUser();

    default Optional<ProxyDelegation> findOneWithEagerRelationships(Long id) {
        return this.findOneWithToOneRelationships(id);
    }

    default List<ProxyDelegation> findAllWithEagerRelationships() {
        return this.findAllWithToOneRelationships();
    }

    default Page<ProxyDelegation> findAllWithEagerRelationships(Pageable pageable) {
        return this.findAllWithToOneRelationships(pageable);
    }

    @Query(
        value = "select proxyDelegation from ProxyDelegation proxyDelegation left join fetch proxyDelegation.delegator left join fetch proxyDelegation.delegatee",
        countQuery = "select count(proxyDelegation) from ProxyDelegation proxyDelegation"
    )
    Page<ProxyDelegation> findAllWithToOneRelationships(Pageable pageable);

    @Query(
        "select proxyDelegation from ProxyDelegation proxyDelegation left join fetch proxyDelegation.delegator left join fetch proxyDelegation.delegatee"
    )
    List<ProxyDelegation> findAllWithToOneRelationships();

    @Query(
        "select proxyDelegation from ProxyDelegation proxyDelegation left join fetch proxyDelegation.delegator left join fetch proxyDelegation.delegatee where proxyDelegation.id =:id"
    )
    Optional<ProxyDelegation> findOneWithToOneRelationships(@Param("id") Long id);
}
