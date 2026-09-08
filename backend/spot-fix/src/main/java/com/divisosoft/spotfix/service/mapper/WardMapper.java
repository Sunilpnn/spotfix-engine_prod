package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.GramaPanchayat;
import com.divisosoft.spotfix.domain.Ward;
import com.divisosoft.spotfix.service.dto.GramaPanchayatDTO;
import com.divisosoft.spotfix.service.dto.WardDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link Ward} and its DTO {@link WardDTO}.
 */
@Mapper(componentModel = "spring")
public interface WardMapper extends EntityMapper<WardDTO, Ward> {
    @Mapping(target = "panchayat", source = "panchayat", qualifiedByName = "gramaPanchayatId")
    WardDTO toDto(Ward s);

    @Named("gramaPanchayatId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    GramaPanchayatDTO toDtoGramaPanchayatId(GramaPanchayat gramaPanchayat);
}
