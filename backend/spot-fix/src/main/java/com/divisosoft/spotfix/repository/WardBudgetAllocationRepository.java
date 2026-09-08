package com.divisosoft.spotfix.repository;

import com.divisosoft.spotfix.domain.WardBudgetAllocation;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the WardBudgetAllocation entity.
 */
@SuppressWarnings("unused")
@Repository
public interface WardBudgetAllocationRepository extends JpaRepository<WardBudgetAllocation, Long> {}
