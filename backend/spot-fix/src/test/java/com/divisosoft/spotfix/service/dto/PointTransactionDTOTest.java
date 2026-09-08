package com.divisosoft.spotfix.service.dto;

import static org.assertj.core.api.Assertions.assertThat;

import com.divisosoft.spotfix.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class PointTransactionDTOTest {

    @Test
    void dtoEqualsVerifier() throws Exception {
        TestUtil.equalsVerifier(PointTransactionDTO.class);
        PointTransactionDTO pointTransactionDTO1 = new PointTransactionDTO();
        pointTransactionDTO1.setId(1L);
        PointTransactionDTO pointTransactionDTO2 = new PointTransactionDTO();
        assertThat(pointTransactionDTO1).isNotEqualTo(pointTransactionDTO2);
        pointTransactionDTO2.setId(pointTransactionDTO1.getId());
        assertThat(pointTransactionDTO1).isEqualTo(pointTransactionDTO2);
        pointTransactionDTO2.setId(2L);
        assertThat(pointTransactionDTO1).isNotEqualTo(pointTransactionDTO2);
        pointTransactionDTO1.setId(null);
        assertThat(pointTransactionDTO1).isNotEqualTo(pointTransactionDTO2);
    }
}
