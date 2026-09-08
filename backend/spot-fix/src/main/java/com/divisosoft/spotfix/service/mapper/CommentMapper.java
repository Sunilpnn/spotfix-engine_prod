package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.Comment;
import com.divisosoft.spotfix.domain.Ticket;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.WardProposal;
import com.divisosoft.spotfix.service.dto.CommentDTO;
import com.divisosoft.spotfix.service.dto.TicketDTO;
import com.divisosoft.spotfix.service.dto.UserDTO;
import com.divisosoft.spotfix.service.dto.WardProposalDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link Comment} and its DTO {@link CommentDTO}.
 */
@Mapper(componentModel = "spring")
public interface CommentMapper extends EntityMapper<CommentDTO, Comment> {
    @Mapping(target = "ticket", source = "ticket", qualifiedByName = "ticketId")
    @Mapping(target = "wardProposal", source = "wardProposal", qualifiedByName = "wardProposalId")
    @Mapping(target = "user", source = "user", qualifiedByName = "userLogin")
    CommentDTO toDto(Comment s);

    @Named("ticketId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    TicketDTO toDtoTicketId(Ticket ticket);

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
