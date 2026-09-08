package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.WardProposal;
import com.divisosoft.spotfix.domain.WardProposalVote;
import com.divisosoft.spotfix.service.dto.UserDTO;
import com.divisosoft.spotfix.service.dto.WardProposalDTO;
import com.divisosoft.spotfix.service.dto.WardProposalVoteDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link WardProposalVote} and its DTO {@link WardProposalVoteDTO}.
 */
@Mapper(componentModel = "spring")
public interface WardProposalVoteMapper extends EntityMapper<WardProposalVoteDTO, WardProposalVote> {
    @Mapping(target = "proposal", source = "proposal", qualifiedByName = "wardProposalId")
    @Mapping(target = "voter", source = "voter", qualifiedByName = "userLogin")
    WardProposalVoteDTO toDto(WardProposalVote s);

    @Named("wardProposalId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    WardProposalDTO toDtoWardProposalId(WardProposal wardProposal);

    @Named("userLogin")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    @Mapping(target = "login", source = "login")
    UserDTO toDtoUserLogin(User user);
}
