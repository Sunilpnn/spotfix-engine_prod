package com.divisosoft.spotfix.repository;

import com.divisosoft.spotfix.domain.BudgetLedger;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the BudgetLedger entity.
 */
@SuppressWarnings("unused")
@Repository
public interface BudgetLedgerRepository extends JpaRepository<BudgetLedger, Long>, JpaSpecificationExecutor<BudgetLedger> {}
