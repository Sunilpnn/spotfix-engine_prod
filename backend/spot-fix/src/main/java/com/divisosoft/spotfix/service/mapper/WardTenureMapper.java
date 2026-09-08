package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.Ward;
import com.divisosoft.spotfix.domain.WardTenure;
import com.divisosoft.spotfix.service.dto.UserDTO;
import com.divisosoft.spotfix.service.dto.WardDTO;
import com.divisosoft.spotfix.service.dto.WardTenureDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link WardTenure} and its DTO {@link WardTenureDTO}.
 */
@Mapper(componentModel = "spring")
public interface WardTenureMapper extends EntityMapper<WardTenureDTO, WardTenure> {
    @Mapping(target = "ward", source = "ward", qualifiedByName = "wardId")
    @Mapping(target = "member", source = "member", qualifiedByName = "userLogin")
    WardTenureDTO toDto(WardTenure s);

    @Named("wardId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    WardDTO toDtoWardId(Ward ward);

    @Named("userLogin")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    @Mapping(target = "login", source = "login")
    UserDTO toDtoUserLogin(User user);
}
