package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.Ward;
import com.divisosoft.spotfix.domain.WardProposal;
import com.divisosoft.spotfix.service.dto.UserDTO;
import com.divisosoft.spotfix.service.dto.WardDTO;
import com.divisosoft.spotfix.service.dto.WardProposalDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link WardProposal} and its DTO {@link WardProposalDTO}.
 */
@Mapper(componentModel = "spring")
public interface WardProposalMapper extends EntityMapper<WardProposalDTO, WardProposal> {
    @Mapping(target = "ward", source = "ward", qualifiedByName = "wardId")
    @Mapping(target = "proposer", source = "proposer", qualifiedByName = "userLogin")
    WardProposalDTO toDto(WardProposal s);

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
