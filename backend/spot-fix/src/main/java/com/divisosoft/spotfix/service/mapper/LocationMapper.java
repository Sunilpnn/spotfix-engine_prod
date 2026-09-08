package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.Location;
import com.divisosoft.spotfix.domain.Ward;
import com.divisosoft.spotfix.service.dto.LocationDTO;
import com.divisosoft.spotfix.service.dto.WardDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link Location} and its DTO {@link LocationDTO}.
 */
@Mapper(componentModel = "spring")
public interface LocationMapper extends EntityMapper<LocationDTO, Location> {
    @Mapping(target = "ward", source = "ward", qualifiedByName = "wardId")
    LocationDTO toDto(Location s);

    @Named("wardId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    WardDTO toDtoWardId(Ward ward);
}
