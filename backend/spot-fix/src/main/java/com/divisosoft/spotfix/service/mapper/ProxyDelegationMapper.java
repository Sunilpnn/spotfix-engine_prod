package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.ProxyDelegation;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.Ward;
import com.divisosoft.spotfix.service.dto.ProxyDelegationDTO;
import com.divisosoft.spotfix.service.dto.UserDTO;
import com.divisosoft.spotfix.service.dto.WardDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link ProxyDelegation} and its DTO {@link ProxyDelegationDTO}.
 */
@Mapper(componentModel = "spring")
public interface ProxyDelegationMapper extends EntityMapper<ProxyDelegationDTO, ProxyDelegation> {
    @Mapping(target = "ward", source = "ward", qualifiedByName = "wardId")
    @Mapping(target = "delegator", source = "delegator", qualifiedByName = "userLogin")
    @Mapping(target = "delegatee", source = "delegatee", qualifiedByName = "userLogin")
    ProxyDelegationDTO toDto(ProxyDelegation s);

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
