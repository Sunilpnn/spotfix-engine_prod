package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.MilestoneAudit;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.WorkPlan;
import com.divisosoft.spotfix.service.dto.MilestoneAuditDTO;
import com.divisosoft.spotfix.service.dto.UserDTO;
import com.divisosoft.spotfix.service.dto.WorkPlanDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link MilestoneAudit} and its DTO {@link MilestoneAuditDTO}.
 */
@Mapper(componentModel = "spring")
public interface MilestoneAuditMapper extends EntityMapper<MilestoneAuditDTO, MilestoneAudit> {
    @Mapping(target = "workPlan", source = "workPlan", qualifiedByName = "workPlanId")
    @Mapping(target = "auditor", source = "auditor", qualifiedByName = "userLogin")
    MilestoneAuditDTO toDto(MilestoneAudit s);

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
