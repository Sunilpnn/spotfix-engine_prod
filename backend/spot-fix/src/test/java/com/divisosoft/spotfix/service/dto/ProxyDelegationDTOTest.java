package com.divisosoft.spotfix.service.dto;

import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class ProxyDelegationDTOTest {

    @Test
    void dtoEqualsVerifier() throws Exception {
        TestUtil.equalsVerifier(ProxyDelegationDTO.class);
        ProxyDelegationDTO proxyDelegationDTO1 = new ProxyDelegationDTO();
        proxyDelegationDTO1.setId(1L);
        ProxyDelegationDTO proxyDelegationDTO2 = new ProxyDelegationDTO();
        assertThat(proxyDelegationDTO1).isNotEqualTo(proxyDelegationDTO2);
        proxyDelegationDTO2.setId(proxyDelegationDTO1.getId());
        assertThat(proxyDelegationDTO1).isEqualTo(proxyDelegationDTO2);
        proxyDelegationDTO2.setId(2L);
        assertThat(proxyDelegationDTO1).isNotEqualTo(proxyDelegationDTO2);
        proxyDelegationDTO1.setId(null);
        assertThat(proxyDelegationDTO1).isNotEqualTo(proxyDelegationDTO2);
    }
}
