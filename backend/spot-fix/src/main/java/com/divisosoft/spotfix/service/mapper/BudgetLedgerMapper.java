package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.BudgetLedger;
import com.divisosoft.spotfix.domain.WorkPlan;
import com.divisosoft.spotfix.service.dto.BudgetLedgerDTO;
import com.divisosoft.spotfix.service.dto.WorkPlanDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link BudgetLedger} and its DTO {@link BudgetLedgerDTO}.
 */
@Mapper(componentModel = "spring")
public interface BudgetLedgerMapper extends EntityMapper<BudgetLedgerDTO, BudgetLedger> {
    @Mapping(target = "workPlan", source = "workPlan", qualifiedByName = "workPlanId")
    BudgetLedgerDTO toDto(BudgetLedger s);

    @Named("workPlanId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    WorkPlanDTO toDtoWorkPlanId(WorkPlan workPlan);
}
