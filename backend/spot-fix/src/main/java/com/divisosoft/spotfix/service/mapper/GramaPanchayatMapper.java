package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.GramaPanchayat;
import com.divisosoft.spotfix.service.dto.GramaPanchayatDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link GramaPanchayat} and its DTO {@link GramaPanchayatDTO}.
 */
@Mapper(componentModel = "spring")
public interface GramaPanchayatMapper extends EntityMapper<GramaPanchayatDTO, GramaPanchayat> {}
