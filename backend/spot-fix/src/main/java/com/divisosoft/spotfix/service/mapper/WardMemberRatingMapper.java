package com.divisosoft.spotfix.service.mapper;

import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.WardMemberRating;
import com.divisosoft.spotfix.domain.WardTenure;
import com.divisosoft.spotfix.service.dto.UserDTO;
import com.divisosoft.spotfix.service.dto.WardMemberRatingDTO;
import com.divisosoft.spotfix.service.dto.WardTenureDTO;
import org.mapstruct.*;

/**
 * Mapper for the entity {@link WardMemberRating} and its DTO {@link WardMemberRatingDTO}.
 */
@Mapper(componentModel = "spring")
public interface WardMemberRatingMapper extends EntityMapper<WardMemberRatingDTO, WardMemberRating> {
    @Mapping(target = "wardTenure", source = "wardTenure", qualifiedByName = "wardTenureId")
    @Mapping(target = "citizen", source = "citizen", qualifiedByName = "userLogin")
    WardMemberRatingDTO toDto(WardMemberRating s);

    @Named("wardTenureId")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    WardTenureDTO toDtoWardTenureId(WardTenure wardTenure);

    @Named("userLogin")
    @BeanMapping(ignoreByDefault = true)
    @Mapping(target = "id", source = "id")
    @Mapping(target = "login", source = "login")
    UserDTO toDtoUserLogin(User user);
}
