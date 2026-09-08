package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.Ward;
import com.divisosoft.spotfix.domain.WardBudgetAllocation;
import com.divisosoft.spotfix.service.dto.WardBudgetAllocationDTO;
import com.divisosoft.spotfix.service.dto.WardDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link WardBudgetAllocation} and its DTO {@link WardBudgetAllocationDTO}.
 */
@Mapper(componentModel = "spring")
public interface WardBudgetAllocationMapper extends EntityMapper<WardBudgetAllocationDTO, WardBudgetAllocation> {
    @Mapping(target = "ward", source = "ward", qualifiedByName = "wardId")
    WardBudgetAllocationDTO toDto(WardBudgetAllocation s);

    @Named("wardId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    WardDTO toDtoWardId(Ward ward);
}
