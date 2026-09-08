package com.divisosoft.spotfix.repository;

import com.divisosoft.spotfix.domain.GramaPanchayat;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the GramaPanchayat entity.
 */
@SuppressWarnings("unused")
@Repository
public interface GramaPanchayatRepository extends JpaRepository<GramaPanchayat, Long> {}
