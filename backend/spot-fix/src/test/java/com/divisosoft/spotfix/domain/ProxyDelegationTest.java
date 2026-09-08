package com.divisosoft.spotfix.domain;

import static com.divisosoft.spotfix.domain.ProxyDelegationTestSamples.*;
import static com.divisosoft.spotfix.domain.WardTestSamples.*;
import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class ProxyDelegationTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(ProxyDelegation.class);
        ProxyDelegation proxyDelegation1 = getProxyDelegationSample1();
        ProxyDelegation proxyDelegation2 = new ProxyDelegation();
        assertThat(proxyDelegation1).isNotEqualTo(proxyDelegation2);

        proxyDelegation2.setId(proxyDelegation1.getId());
        assertThat(proxyDelegation1).isEqualTo(proxyDelegation2);

        proxyDelegation2 = getProxyDelegationSample2();
        assertThat(proxyDelegation1).isNotEqualTo(proxyDelegation2);
    }

    @Test
    void wardTest() {
        ProxyDelegation proxyDelegation = getProxyDelegationRandomSampleGenerator();
        Ward wardBack = getWardRandomSampleGenerator();

        proxyDelegation.setWard(wardBack);
        assertThat(proxyDelegation.getWard()).isEqualTo(wardBack);

        proxyDelegation.ward(null);
        assertThat(proxyDelegation.getWard()).isNull();
    }
}
