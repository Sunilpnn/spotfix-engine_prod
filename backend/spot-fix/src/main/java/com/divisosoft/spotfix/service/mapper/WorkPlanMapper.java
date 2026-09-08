package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.Department;
import com.divisosoft.spotfix.domain.Ticket;
import com.divisosoft.spotfix.domain.WardBudgetAllocation;
import com.divisosoft.spotfix.domain.WardProposal;
import com.divisosoft.spotfix.domain.WorkPlan;
import com.divisosoft.spotfix.service.dto.DepartmentDTO;
import com.divisosoft.spotfix.service.dto.TicketDTO;
import com.divisosoft.spotfix.service.dto.WardBudgetAllocationDTO;
import com.divisosoft.spotfix.service.dto.WardProposalDTO;
import com.divisosoft.spotfix.service.dto.WorkPlanDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link WorkPlan} and its DTO {@link WorkPlanDTO}.
 */
@Mapper(componentModel = "spring")
public interface WorkPlanMapper extends EntityMapper<WorkPlanDTO, WorkPlan> {
    @Mapping(target = "ticket", source = "ticket", qualifiedByName = "ticketId")
    @Mapping(target = "wardProposal", source = "wardProposal", qualifiedByName = "wardProposalId")
    @Mapping(target = "department", source = "department", qualifiedByName = "departmentId")
    @Mapping(target = "wardBudgetAllocation", source = "wardBudgetAllocation", qualifiedByName = "wardBudgetAllocationId")
    WorkPlanDTO toDto(WorkPlan s);

    @Named("ticketId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    TicketDTO toDtoTicketId(Ticket ticket);

    @Named("wardProposalId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    WardProposalDTO toDtoWardProposalId(WardProposal wardProposal);

    @Named("departmentId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    DepartmentDTO toDtoDepartmentId(Department department);

    @Named("wardBudgetAllocationId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    WardBudgetAllocationDTO toDtoWardBudgetAllocationId(WardBudgetAllocation wardBudgetAllocation);
}
