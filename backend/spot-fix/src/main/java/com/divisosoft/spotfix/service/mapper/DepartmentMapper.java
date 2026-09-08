package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.Department;
import com.divisosoft.spotfix.service.dto.DepartmentDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link Department} and its DTO {@link DepartmentDTO}.
 */
@Mapper(componentModel = "spring")
public interface DepartmentMapper extends EntityMapper<DepartmentDTO, Department> {}
