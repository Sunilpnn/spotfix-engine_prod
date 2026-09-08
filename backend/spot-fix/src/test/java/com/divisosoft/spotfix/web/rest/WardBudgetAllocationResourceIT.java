package com.divisosoft.spotfix.web.rest;

import static com.divisosoft.spotfix.domain.WardBudgetAllocationAsserts.*;
import static com.divisosoft.spotfix.web.rest.TestUtil.createUpdateProxyForBean;
import static com.divisosoft.spotfix.web.rest.TestUtil.sameNumber;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.divisosoft.spotfix.IntegrationTest;
import com.divisosoft.spotfix.domain.Ward;
import com.divisosoft.spotfix.domain.WardBudgetAllocation;
import com.divisosoft.spotfix.domain.enumeration.FundSource;
import com.divisosoft.spotfix.repository.WardBudgetAllocationRepository;
import com.divisosoft.spotfix.service.dto.WardBudgetAllocationDTO;
import com.divisosoft.spotfix.service.mapper.WardBudgetAllocationMapper;
import jakarta.persistence.EntityManager;
import java.math.BigDecimal;
import java.util.Random;
import java.util.concurrent.atomic.AtomicLong;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;
import tools.jackson.databind.ObjectMapper;

/**
 * Integration tests for the {@link WardBudgetAllocationResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class WardBudgetAllocationResourceIT {

    private static final String DEFAULT_FINANCIAL_YEAR = "AAAAAAAAAA";
    private static final String UPDATED_FINANCIAL_YEAR = "BBBBBBBBBB";

    private static final String DEFAULT_SCHEME_NAME = "AAAAAAAAAA";
    private static final String UPDATED_SCHEME_NAME = "BBBBBBBBBB";

    private static final BigDecimal DEFAULT_ALLOCATED_AMOUNT = new BigDecimal(0);
    private static final BigDecimal UPDATED_ALLOCATED_AMOUNT = new BigDecimal(1);

    private static final BigDecimal DEFAULT_EXPENDED_AMOUNT = new BigDecimal(0);
    private static final BigDecimal UPDATED_EXPENDED_AMOUNT = new BigDecimal(1);

    private static final FundSource DEFAULT_FUND_SOURCE = FundSource.PANCHAYAT_OWN_FUND;
    private static final FundSource UPDATED_FUND_SOURCE = FundSource.STATE_PLAN_FUND;

    private static final String ENTITY_API_URL = "/api/ward-budget-allocations";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    @Autowired
    private ObjectMapper om;

    @Autowired
    private WardBudgetAllocationRepository wardBudgetAllocationRepository;

    @Autowired
    private WardBudgetAllocationMapper wardBudgetAllocationMapper;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restWardBudgetAllocationMockMvc;

    private WardBudgetAllocation wardBudgetAllocation;

    private WardBudgetAllocation insertedWardBudgetAllocation;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static WardBudgetAllocation createEntity(EntityManager em) {
        WardBudgetAllocation wardBudgetAllocation = new WardBudgetAllocation()
            .financialYear(DEFAULT_FINANCIAL_YEAR)
            .schemeName(DEFAULT_SCHEME_NAME)
            .allocatedAmount(DEFAULT_ALLOCATED_AMOUNT)
            .expendedAmount(DEFAULT_EXPENDED_AMOUNT)
            .fundSource(DEFAULT_FUND_SOURCE);
        // Add required entity
        Ward ward;
        if (TestUtil.findAll(em, Ward.class).isEmpty()) {
            ward = WardResourceIT.createEntity(em);
            em.persist(ward);
            em.flush();
        } else {
            ward = TestUtil.findAll(em, Ward.class).get(0);
        }
        wardBudgetAllocation.setWard(ward);
        return wardBudgetAllocation;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static WardBudgetAllocation createUpdatedEntity(EntityManager em) {
        WardBudgetAllocation updatedWardBudgetAllocation = new WardBudgetAllocation()
            .financialYear(UPDATED_FINANCIAL_YEAR)
            .schemeName(UPDATED_SCHEME_NAME)
            .allocatedAmount(UPDATED_ALLOCATED_AMOUNT)
            .expendedAmount(UPDATED_EXPENDED_AMOUNT)
            .fundSource(UPDATED_FUND_SOURCE);
        // Add required entity
        Ward ward;
        if (TestUtil.findAll(em, Ward.class).isEmpty()) {
            ward = WardResourceIT.createUpdatedEntity(em);
            em.persist(ward);
            em.flush();
        } else {
            ward = TestUtil.findAll(em, Ward.class).get(0);
        }
        updatedWardBudgetAllocation.setWard(ward);
        return updatedWardBudgetAllocation;
    }

    @BeforeEach
    void initTest() {
        wardBudgetAllocation = createEntity(em);
    }

    @AfterEach
    void cleanup() {
        if (insertedWardBudgetAllocation != null) {
            wardBudgetAllocationRepository.delete(insertedWardBudgetAllocation);
            insertedWardBudgetAllocation = null;
        }
    }

    @Test
    @Transactional
    void createWardBudgetAllocation() throws Exception {
        long databaseSizeBeforeCreate = getRepositoryCount();
        // Create the WardBudgetAllocation
        WardBudgetAllocationDTO wardBudgetAllocationDTO = wardBudgetAllocationMapper.toDto(wardBudgetAllocation);
        var returnedWardBudgetAllocationDTO = om.readValue(
            restWardBudgetAllocationMockMvc
                .perform(
                    post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardBudgetAllocationDTO))
                )
                .andExpect(status().isCreated())
                .andReturn()
                .getResponse()
                .getContentAsString(),
            WardBudgetAllocationDTO.class
        );

        // Validate the WardBudgetAllocation in the database
        assertIncrementedRepositoryCount(databaseSizeBeforeCreate);
        var returnedWardBudgetAllocation = wardBudgetAllocationMapper.toEntity(returnedWardBudgetAllocationDTO);
        assertWardBudgetAllocationUpdatableFieldsEquals(
            returnedWardBudgetAllocation,
            getPersistedWardBudgetAllocation(returnedWardBudgetAllocation)
        );

        insertedWardBudgetAllocation = returnedWardBudgetAllocation;
    }

    @Test
    @Transactional
    void createWardBudgetAllocationWithExistingId() throws Exception {
        // Create the WardBudgetAllocation with an existing ID
        wardBudgetAllocation.setId(1L);
        WardBudgetAllocationDTO wardBudgetAllocationDTO = wardBudgetAllocationMapper.toDto(wardBudgetAllocation);

        long databaseSizeBeforeCreate = getRepositoryCount();

        // An entity with an existing ID cannot be created, so this API call must fail
        restWardBudgetAllocationMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardBudgetAllocationDTO)))
            .andExpect(status().isBadRequest());

        // Validate the WardBudgetAllocation in the database
        assertSameRepositoryCount(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkFinancialYearIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardBudgetAllocation.setFinancialYear(null);

        // Create the WardBudgetAllocation, which fails.
        WardBudgetAllocationDTO wardBudgetAllocationDTO = wardBudgetAllocationMapper.toDto(wardBudgetAllocation);

        restWardBudgetAllocationMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardBudgetAllocationDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkSchemeNameIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardBudgetAllocation.setSchemeName(null);

        // Create the WardBudgetAllocation, which fails.
        WardBudgetAllocationDTO wardBudgetAllocationDTO = wardBudgetAllocationMapper.toDto(wardBudgetAllocation);

        restWardBudgetAllocationMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardBudgetAllocationDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkAllocatedAmountIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardBudgetAllocation.setAllocatedAmount(null);

        // Create the WardBudgetAllocation, which fails.
        WardBudgetAllocationDTO wardBudgetAllocationDTO = wardBudgetAllocationMapper.toDto(wardBudgetAllocation);

        restWardBudgetAllocationMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardBudgetAllocationDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkFundSourceIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardBudgetAllocation.setFundSource(null);

        // Create the WardBudgetAllocation, which fails.
        WardBudgetAllocationDTO wardBudgetAllocationDTO = wardBudgetAllocationMapper.toDto(wardBudgetAllocation);

        restWardBudgetAllocationMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardBudgetAllocationDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllWardBudgetAllocations() throws Exception {
        // Initialize the database
        insertedWardBudgetAllocation = wardBudgetAllocationRepository.saveAndFlush(wardBudgetAllocation);

        // Get all the wardBudgetAllocationList
        restWardBudgetAllocationMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(wardBudgetAllocation.getId().intValue())))
            .andExpect(jsonPath("$.[*].financialYear").value(hasItem(DEFAULT_FINANCIAL_YEAR)))
            .andExpect(jsonPath("$.[*].schemeName").value(hasItem(DEFAULT_SCHEME_NAME)))
            .andExpect(jsonPath("$.[*].allocatedAmount").value(hasItem(sameNumber(DEFAULT_ALLOCATED_AMOUNT))))
            .andExpect(jsonPath("$.[*].expendedAmount").value(hasItem(sameNumber(DEFAULT_EXPENDED_AMOUNT))))
            .andExpect(jsonPath("$.[*].fundSource").value(hasItem(DEFAULT_FUND_SOURCE.toString())));
    }

    @Test
    @Transactional
    void getWardBudgetAllocation() throws Exception {
        // Initialize the database
        insertedWardBudgetAllocation = wardBudgetAllocationRepository.saveAndFlush(wardBudgetAllocation);

        // Get the wardBudgetAllocation
        restWardBudgetAllocationMockMvc
            .perform(get(ENTITY_API_URL_ID, wardBudgetAllocation.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(wardBudgetAllocation.getId().intValue()))
            .andExpect(jsonPath("$.financialYear").value(DEFAULT_FINANCIAL_YEAR))
            .andExpect(jsonPath("$.schemeName").value(DEFAULT_SCHEME_NAME))
            .andExpect(jsonPath("$.allocatedAmount").value(sameNumber(DEFAULT_ALLOCATED_AMOUNT)))
            .andExpect(jsonPath("$.expendedAmount").value(sameNumber(DEFAULT_EXPENDED_AMOUNT)))
            .andExpect(jsonPath("$.fundSource").value(DEFAULT_FUND_SOURCE.toString()));
    }

    @Test
    @Transactional
    void getNonExistingWardBudgetAllocation() throws Exception {
        // Get the wardBudgetAllocation
        restWardBudgetAllocationMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingWardBudgetAllocation() throws Exception {
        // Initialize the database
        insertedWardBudgetAllocation = wardBudgetAllocationRepository.saveAndFlush(wardBudgetAllocation);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardBudgetAllocation
        WardBudgetAllocation updatedWardBudgetAllocation = wardBudgetAllocationRepository
            .findById(wardBudgetAllocation.getId())
            .orElseThrow();
        // Disconnect from session so that the updates on updatedWardBudgetAllocation are not directly saved in db
        em.detach(updatedWardBudgetAllocation);
        updatedWardBudgetAllocation
            .financialYear(UPDATED_FINANCIAL_YEAR)
            .schemeName(UPDATED_SCHEME_NAME)
            .allocatedAmount(UPDATED_ALLOCATED_AMOUNT)
            .expendedAmount(UPDATED_EXPENDED_AMOUNT)
            .fundSource(UPDATED_FUND_SOURCE);
        WardBudgetAllocationDTO wardBudgetAllocationDTO = wardBudgetAllocationMapper.toDto(updatedWardBudgetAllocation);

        restWardBudgetAllocationMockMvc
            .perform(
                put(ENTITY_API_URL_ID, wardBudgetAllocationDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardBudgetAllocationDTO))
            )
            .andExpect(status().isOk());

        // Validate the WardBudgetAllocation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPersistedWardBudgetAllocationToMatchAllProperties(updatedWardBudgetAllocation);
    }

    @Test
    @Transactional
    void putNonExistingWardBudgetAllocation() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardBudgetAllocation.setId(longCount.incrementAndGet());

        // Create the WardBudgetAllocation
        WardBudgetAllocationDTO wardBudgetAllocationDTO = wardBudgetAllocationMapper.toDto(wardBudgetAllocation);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWardBudgetAllocationMockMvc
            .perform(
                put(ENTITY_API_URL_ID, wardBudgetAllocationDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardBudgetAllocationDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardBudgetAllocation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchWardBudgetAllocation() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardBudgetAllocation.setId(longCount.incrementAndGet());

        // Create the WardBudgetAllocation
        WardBudgetAllocationDTO wardBudgetAllocationDTO = wardBudgetAllocationMapper.toDto(wardBudgetAllocation);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardBudgetAllocationMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardBudgetAllocationDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardBudgetAllocation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamWardBudgetAllocation() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardBudgetAllocation.setId(longCount.incrementAndGet());

        // Create the WardBudgetAllocation
        WardBudgetAllocationDTO wardBudgetAllocationDTO = wardBudgetAllocationMapper.toDto(wardBudgetAllocation);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardBudgetAllocationMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardBudgetAllocationDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the WardBudgetAllocation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateWardBudgetAllocationWithPatch() throws Exception {
        // Initialize the database
        insertedWardBudgetAllocation = wardBudgetAllocationRepository.saveAndFlush(wardBudgetAllocation);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardBudgetAllocation using partial update
        WardBudgetAllocation partialUpdatedWardBudgetAllocation = new WardBudgetAllocation();
        partialUpdatedWardBudgetAllocation.setId(wardBudgetAllocation.getId());

        partialUpdatedWardBudgetAllocation
            .financialYear(UPDATED_FINANCIAL_YEAR)
            .schemeName(UPDATED_SCHEME_NAME)
            .expendedAmount(UPDATED_EXPENDED_AMOUNT);

        restWardBudgetAllocationMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWardBudgetAllocation.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWardBudgetAllocation))
            )
            .andExpect(status().isOk());

        // Validate the WardBudgetAllocation in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWardBudgetAllocationUpdatableFieldsEquals(
            createUpdateProxyForBean(partialUpdatedWardBudgetAllocation, wardBudgetAllocation),
            getPersistedWardBudgetAllocation(wardBudgetAllocation)
        );
    }

    @Test
    @Transactional
    void fullUpdateWardBudgetAllocationWithPatch() throws Exception {
        // Initialize the database
        insertedWardBudgetAllocation = wardBudgetAllocationRepository.saveAndFlush(wardBudgetAllocation);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardBudgetAllocation using partial update
        WardBudgetAllocation partialUpdatedWardBudgetAllocation = new WardBudgetAllocation();
        partialUpdatedWardBudgetAllocation.setId(wardBudgetAllocation.getId());

        partialUpdatedWardBudgetAllocation
            .financialYear(UPDATED_FINANCIAL_YEAR)
            .schemeName(UPDATED_SCHEME_NAME)
            .allocatedAmount(UPDATED_ALLOCATED_AMOUNT)
            .expendedAmount(UPDATED_EXPENDED_AMOUNT)
            .fundSource(UPDATED_FUND_SOURCE);

        restWardBudgetAllocationMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWardBudgetAllocation.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWardBudgetAllocation))
            )
            .andExpect(status().isOk());

        // Validate the WardBudgetAllocation in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWardBudgetAllocationUpdatableFieldsEquals(
            partialUpdatedWardBudgetAllocation,
            getPersistedWardBudgetAllocation(partialUpdatedWardBudgetAllocation)
        );
    }

    @Test
    @Transactional
    void patchNonExistingWardBudgetAllocation() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardBudgetAllocation.setId(longCount.incrementAndGet());

        // Create the WardBudgetAllocation
        WardBudgetAllocationDTO wardBudgetAllocationDTO = wardBudgetAllocationMapper.toDto(wardBudgetAllocation);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWardBudgetAllocationMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, wardBudgetAllocationDTO.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(wardBudgetAllocationDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardBudgetAllocation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchWardBudgetAllocation() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardBudgetAllocation.setId(longCount.incrementAndGet());

        // Create the WardBudgetAllocation
        WardBudgetAllocationDTO wardBudgetAllocationDTO = wardBudgetAllocationMapper.toDto(wardBudgetAllocation);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardBudgetAllocationMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(wardBudgetAllocationDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardBudgetAllocation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamWardBudgetAllocation() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardBudgetAllocation.setId(longCount.incrementAndGet());

        // Create the WardBudgetAllocation
        WardBudgetAllocationDTO wardBudgetAllocationDTO = wardBudgetAllocationMapper.toDto(wardBudgetAllocation);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardBudgetAllocationMockMvc
            .perform(
                patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(om.writeValueAsBytes(wardBudgetAllocationDTO))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the WardBudgetAllocation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteWardBudgetAllocation() throws Exception {
        // Initialize the database
        insertedWardBudgetAllocation = wardBudgetAllocationRepository.saveAndFlush(wardBudgetAllocation);

        long databaseSizeBeforeDelete = getRepositoryCount();

        // Delete the wardBudgetAllocation
        restWardBudgetAllocationMockMvc
            .perform(delete(ENTITY_API_URL_ID, wardBudgetAllocation.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        assertDecrementedRepositoryCount(databaseSizeBeforeDelete);
    }

    protected long getRepositoryCount() {
        return wardBudgetAllocationRepository.count();
    }

    protected void assertIncrementedRepositoryCount(long countBefore) {
        assertThat(countBefore + 1).isEqualTo(getRepositoryCount());
    }

    protected void assertDecrementedRepositoryCount(long countBefore) {
        assertThat(countBefore - 1).isEqualTo(getRepositoryCount());
    }

    protected void assertSameRepositoryCount(long countBefore) {
        assertThat(countBefore).isEqualTo(getRepositoryCount());
    }

    protected WardBudgetAllocation getPersistedWardBudgetAllocation(WardBudgetAllocation wardBudgetAllocation) {
        return wardBudgetAllocationRepository.findById(wardBudgetAllocation.getId()).orElseThrow();
    }

    protected void assertPersistedWardBudgetAllocationToMatchAllProperties(WardBudgetAllocation expectedWardBudgetAllocation) {
        assertWardBudgetAllocationAllPropertiesEquals(
            expectedWardBudgetAllocation,
            getPersistedWardBudgetAllocation(expectedWardBudgetAllocation)
        );
    }

    protected void assertPersistedWardBudgetAllocationToMatchUpdatableProperties(WardBudgetAllocation expectedWardBudgetAllocation) {
        assertWardBudgetAllocationAllUpdatablePropertiesEquals(
            expectedWardBudgetAllocation,
            getPersistedWardBudgetAllocation(expectedWardBudgetAllocation)
        );
    }
}
