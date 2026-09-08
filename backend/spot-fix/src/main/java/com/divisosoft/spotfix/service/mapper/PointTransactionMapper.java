package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.PointTransaction;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.service.dto.PointTransactionDTO;
import com.divisosoft.spotfix.service.dto.UserDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link PointTransaction} and its DTO {@link PointTransactionDTO}.
 */
@Mapper(componentModel = "spring")
public interface PointTransactionMapper extends EntityMapper<PointTransactionDTO, PointTransaction> {
    @Mapping(target = "user", source = "user", qualifiedByName = "userLogin")
    PointTransactionDTO toDto(PointTransaction s);

    @Named("userLogin")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    @Mapping(target = "login", source = "login")
    UserDTO toDtoUserLogin(User user);
}
