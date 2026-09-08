package com.divisosoft.spotfix.service.mapper;

import static com.divisosoft.spotfix.domain.ProxyDelegationAsserts.*;
import static com.divisosoft.spotfix.domain.ProxyDelegationTestSamples.*;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class ProxyDelegationMapperTest {

    private ProxyDelegationMapper proxyDelegationMapper;

    @BeforeEach
    void setUp() {
        proxyDelegationMapper = new ProxyDelegationMapperImpl();
    }

    @Test
    void shouldConvertToDtoAndBack() {
        var expected = getProxyDelegationSample1();
        var actual = proxyDelegationMapper.toEntity(proxyDelegationMapper.toDto(expected));
        assertProxyDelegationAllPropertiesEquals(expected, actual);
    }
}
