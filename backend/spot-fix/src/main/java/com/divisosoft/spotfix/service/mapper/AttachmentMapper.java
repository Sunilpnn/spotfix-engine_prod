package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.Attachment;
import com.divisosoft.spotfix.domain.MilestoneAudit;
import com.divisosoft.spotfix.domain.Ticket;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.WardProposal;
import com.divisosoft.spotfix.service.dto.AttachmentDTO;
import com.divisosoft.spotfix.service.dto.MilestoneAuditDTO;
import com.divisosoft.spotfix.service.dto.TicketDTO;
import com.divisosoft.spotfix.service.dto.UserDTO;
import com.divisosoft.spotfix.service.dto.WardProposalDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link Attachment} and its DTO {@link AttachmentDTO}.
 */
@Mapper(componentModel = "spring")
public interface AttachmentMapper extends EntityMapper<AttachmentDTO, Attachment> {
    @Mapping(target = "ticket", source = "ticket", qualifiedByName = "ticketId")
    @Mapping(target = "wardProposal", source = "wardProposal", qualifiedByName = "wardProposalId")
    @Mapping(target = "milestoneAudit", source = "milestoneAudit", qualifiedByName = "milestoneAuditId")
    @Mapping(target = "uploadedBy", source = "uploadedBy", qualifiedByName = "userLogin")
    AttachmentDTO toDto(Attachment s);

    @Named("ticketId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    TicketDTO toDtoTicketId(Ticket ticket);

    @Named("wardProposalId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    WardProposalDTO toDtoWardProposalId(WardProposal wardProposal);

    @Named("milestoneAuditId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    MilestoneAuditDTO toDtoMilestoneAuditId(MilestoneAudit milestoneAudit);

    @Named("userLogin")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    @Mapping(target = "login", source = "login")
    UserDTO toDtoUserLogin(User user);
}
