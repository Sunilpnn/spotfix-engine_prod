package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.WorkAssignment;
import com.divisosoft.spotfix.domain.WorkPlan;
import com.divisosoft.spotfix.service.dto.UserDTO;
import com.divisosoft.spotfix.service.dto.WorkAssignmentDTO;
import com.divisosoft.spotfix.service.dto.WorkPlanDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link WorkAssignment} and its DTO {@link WorkAssignmentDTO}.
 */
@Mapper(componentModel = "spring")
public interface WorkAssignmentMapper extends EntityMapper<WorkAssignmentDTO, WorkAssignment> {
    @Mapping(target = "workPlan", source = "workPlan", qualifiedByName = "workPlanId")
    @Mapping(target = "member", source = "member", qualifiedByName = "userLogin")
    WorkAssignmentDTO toDto(WorkAssignment s);

    @Named("workPlanId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    WorkPlanDTO toDtoWorkPlanId(WorkPlan workPlan);

    @Named("userLogin")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    @Mapping(target = "login", source = "login")
    UserDTO toDtoUserLogin(User user);
}
