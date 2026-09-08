package com.divisosoft.spotfix.web.rest;

import static com.divisosoft.spotfix.domain.GramaPanchayatAsserts.*;
import static com.divisosoft.spotfix.web.rest.TestUtil.createUpdateProxyForBean;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.divisosoft.spotfix.IntegrationTest;
import com.divisosoft.spotfix.domain.GramaPanchayat;
import com.divisosoft.spotfix.repository.GramaPanchayatRepository;
import com.divisosoft.spotfix.service.dto.GramaPanchayatDTO;
import com.divisosoft.spotfix.service.mapper.GramaPanchayatMapper;
import jakarta.persistence.EntityManager;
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
 * Integration tests for the {@link GramaPanchayatResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class GramaPanchayatResourceIT {

    private static final String DEFAULT_NAME = "AAAAAAAAAA";
    private static final String UPDATED_NAME = "BBBBBBBBBB";

    private static final String DEFAULT_LSGD_CODE = "AAAAAAAAAA";
    private static final String UPDATED_LSGD_CODE = "BBBBBBBBBB";

    private static final String DEFAULT_DISTRICT = "AAAAAAAAAA";
    private static final String UPDATED_DISTRICT = "BBBBBBBBBB";

    private static final String DEFAULT_BLOCK = "AAAAAAAAAA";
    private static final String UPDATED_BLOCK = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/grama-panchayats";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    @Autowired
    private ObjectMapper om;

    @Autowired
    private GramaPanchayatRepository gramaPanchayatRepository;

    @Autowired
    private GramaPanchayatMapper gramaPanchayatMapper;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restGramaPanchayatMockMvc;

    private GramaPanchayat gramaPanchayat;

    private GramaPanchayat insertedGramaPanchayat;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static GramaPanchayat createEntity() {
        return new GramaPanchayat().name(DEFAULT_NAME).lsgdCode(DEFAULT_LSGD_CODE).district(DEFAULT_DISTRICT).block(DEFAULT_BLOCK);
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static GramaPanchayat createUpdatedEntity() {
        return new GramaPanchayat().name(UPDATED_NAME).lsgdCode(UPDATED_LSGD_CODE).district(UPDATED_DISTRICT).block(UPDATED_BLOCK);
    }

    @BeforeEach
    void initTest() {
        gramaPanchayat = createEntity();
    }

    @AfterEach
    void cleanup() {
        if (insertedGramaPanchayat != null) {
            gramaPanchayatRepository.delete(insertedGramaPanchayat);
            insertedGramaPanchayat = null;
        }
    }

    @Test
    @Transactional
    void createGramaPanchayat() throws Exception {
        long databaseSizeBeforeCreate = getRepositoryCount();
        // Create the GramaPanchayat
        GramaPanchayatDTO gramaPanchayatDTO = gramaPanchayatMapper.toDto(gramaPanchayat);
        var returnedGramaPanchayatDTO = om.readValue(
            restGramaPanchayatMockMvc
                .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(gramaPanchayatDTO)))
                .andExpect(status().isCreated())
                .andReturn()
                .getResponse()
                .getContentAsString(),
            GramaPanchayatDTO.class
        );

        // Validate the GramaPanchayat in the database
        assertIncrementedRepositoryCount(databaseSizeBeforeCreate);
        var returnedGramaPanchayat = gramaPanchayatMapper.toEntity(returnedGramaPanchayatDTO);
        assertGramaPanchayatUpdatableFieldsEquals(returnedGramaPanchayat, getPersistedGramaPanchayat(returnedGramaPanchayat));

        insertedGramaPanchayat = returnedGramaPanchayat;
    }

    @Test
    @Transactional
    void createGramaPanchayatWithExistingId() throws Exception {
        // Create the GramaPanchayat with an existing ID
        gramaPanchayat.setId(1L);
        GramaPanchayatDTO gramaPanchayatDTO = gramaPanchayatMapper.toDto(gramaPanchayat);

        long databaseSizeBeforeCreate = getRepositoryCount();

        // An entity with an existing ID cannot be created, so this API call must fail
        restGramaPanchayatMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(gramaPanchayatDTO)))
            .andExpect(status().isBadRequest());

        // Validate the GramaPanchayat in the database
        assertSameRepositoryCount(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkNameIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        gramaPanchayat.setName(null);

        // Create the GramaPanchayat, which fails.
        GramaPanchayatDTO gramaPanchayatDTO = gramaPanchayatMapper.toDto(gramaPanchayat);

        restGramaPanchayatMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(gramaPanchayatDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkLsgdCodeIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        gramaPanchayat.setLsgdCode(null);

        // Create the GramaPanchayat, which fails.
        GramaPanchayatDTO gramaPanchayatDTO = gramaPanchayatMapper.toDto(gramaPanchayat);

        restGramaPanchayatMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(gramaPanchayatDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkDistrictIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        gramaPanchayat.setDistrict(null);

        // Create the GramaPanchayat, which fails.
        GramaPanchayatDTO gramaPanchayatDTO = gramaPanchayatMapper.toDto(gramaPanchayat);

        restGramaPanchayatMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(gramaPanchayatDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllGramaPanchayats() throws Exception {
        // Initialize the database
        insertedGramaPanchayat = gramaPanchayatRepository.saveAndFlush(gramaPanchayat);

        // Get all the gramaPanchayatList
        restGramaPanchayatMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(gramaPanchayat.getId().intValue())))
            .andExpect(jsonPath("$.[*].name").value(hasItem(DEFAULT_NAME)))
            .andExpect(jsonPath("$.[*].lsgdCode").value(hasItem(DEFAULT_LSGD_CODE)))
            .andExpect(jsonPath("$.[*].district").value(hasItem(DEFAULT_DISTRICT)))
            .andExpect(jsonPath("$.[*].block").value(hasItem(DEFAULT_BLOCK)));
    }

    @Test
    @Transactional
    void getGramaPanchayat() throws Exception {
        // Initialize the database
        insertedGramaPanchayat = gramaPanchayatRepository.saveAndFlush(gramaPanchayat);

        // Get the gramaPanchayat
        restGramaPanchayatMockMvc
            .perform(get(ENTITY_API_URL_ID, gramaPanchayat.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(gramaPanchayat.getId().intValue()))
            .andExpect(jsonPath("$.name").value(DEFAULT_NAME))
            .andExpect(jsonPath("$.lsgdCode").value(DEFAULT_LSGD_CODE))
            .andExpect(jsonPath("$.district").value(DEFAULT_DISTRICT))
            .andExpect(jsonPath("$.block").value(DEFAULT_BLOCK));
    }

    @Test
    @Transactional
    void getNonExistingGramaPanchayat() throws Exception {
        // Get the gramaPanchayat
        restGramaPanchayatMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingGramaPanchayat() throws Exception {
        // Initialize the database
        insertedGramaPanchayat = gramaPanchayatRepository.saveAndFlush(gramaPanchayat);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the gramaPanchayat
        GramaPanchayat updatedGramaPanchayat = gramaPanchayatRepository.findById(gramaPanchayat.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedGramaPanchayat are not directly saved in db
        em.detach(updatedGramaPanchayat);
        updatedGramaPanchayat.name(UPDATED_NAME).lsgdCode(UPDATED_LSGD_CODE).district(UPDATED_DISTRICT).block(UPDATED_BLOCK);
        GramaPanchayatDTO gramaPanchayatDTO = gramaPanchayatMapper.toDto(updatedGramaPanchayat);

        restGramaPanchayatMockMvc
            .perform(
                put(ENTITY_API_URL_ID, gramaPanchayatDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(gramaPanchayatDTO))
            )
            .andExpect(status().isOk());

        // Validate the GramaPanchayat in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPersistedGramaPanchayatToMatchAllProperties(updatedGramaPanchayat);
    }

    @Test
    @Transactional
    void putNonExistingGramaPanchayat() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        gramaPanchayat.setId(longCount.incrementAndGet());

        // Create the GramaPanchayat
        GramaPanchayatDTO gramaPanchayatDTO = gramaPanchayatMapper.toDto(gramaPanchayat);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restGramaPanchayatMockMvc
            .perform(
                put(ENTITY_API_URL_ID, gramaPanchayatDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(gramaPanchayatDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the GramaPanchayat in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchGramaPanchayat() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        gramaPanchayat.setId(longCount.incrementAndGet());

        // Create the GramaPanchayat
        GramaPanchayatDTO gramaPanchayatDTO = gramaPanchayatMapper.toDto(gramaPanchayat);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restGramaPanchayatMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(gramaPanchayatDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the GramaPanchayat in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamGramaPanchayat() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        gramaPanchayat.setId(longCount.incrementAndGet());

        // Create the GramaPanchayat
        GramaPanchayatDTO gramaPanchayatDTO = gramaPanchayatMapper.toDto(gramaPanchayat);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restGramaPanchayatMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(gramaPanchayatDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the GramaPanchayat in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateGramaPanchayatWithPatch() throws Exception {
        // Initialize the database
        insertedGramaPanchayat = gramaPanchayatRepository.saveAndFlush(gramaPanchayat);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the gramaPanchayat using partial update
        GramaPanchayat partialUpdatedGramaPanchayat = new GramaPanchayat();
        partialUpdatedGramaPanchayat.setId(gramaPanchayat.getId());

        partialUpdatedGramaPanchayat.block(UPDATED_BLOCK);

        restGramaPanchayatMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedGramaPanchayat.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedGramaPanchayat))
            )
            .andExpect(status().isOk());

        // Validate the GramaPanchayat in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertGramaPanchayatUpdatableFieldsEquals(
            createUpdateProxyForBean(partialUpdatedGramaPanchayat, gramaPanchayat),
            getPersistedGramaPanchayat(gramaPanchayat)
        );
    }

    @Test
    @Transactional
    void fullUpdateGramaPanchayatWithPatch() throws Exception {
        // Initialize the database
        insertedGramaPanchayat = gramaPanchayatRepository.saveAndFlush(gramaPanchayat);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the gramaPanchayat using partial update
        GramaPanchayat partialUpdatedGramaPanchayat = new GramaPanchayat();
        partialUpdatedGramaPanchayat.setId(gramaPanchayat.getId());

        partialUpdatedGramaPanchayat.name(UPDATED_NAME).lsgdCode(UPDATED_LSGD_CODE).district(UPDATED_DISTRICT).block(UPDATED_BLOCK);

        restGramaPanchayatMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedGramaPanchayat.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedGramaPanchayat))
            )
            .andExpect(status().isOk());

        // Validate the GramaPanchayat in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertGramaPanchayatUpdatableFieldsEquals(partialUpdatedGramaPanchayat, getPersistedGramaPanchayat(partialUpdatedGramaPanchayat));
    }

    @Test
    @Transactional
    void patchNonExistingGramaPanchayat() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        gramaPanchayat.setId(longCount.incrementAndGet());

        // Create the GramaPanchayat
        GramaPanchayatDTO gramaPanchayatDTO = gramaPanchayatMapper.toDto(gramaPanchayat);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restGramaPanchayatMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, gramaPanchayatDTO.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(gramaPanchayatDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the GramaPanchayat in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchGramaPanchayat() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        gramaPanchayat.setId(longCount.incrementAndGet());

        // Create the GramaPanchayat
        GramaPanchayatDTO gramaPanchayatDTO = gramaPanchayatMapper.toDto(gramaPanchayat);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restGramaPanchayatMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(gramaPanchayatDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the GramaPanchayat in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamGramaPanchayat() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        gramaPanchayat.setId(longCount.incrementAndGet());

        // Create the GramaPanchayat
        GramaPanchayatDTO gramaPanchayatDTO = gramaPanchayatMapper.toDto(gramaPanchayat);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restGramaPanchayatMockMvc
            .perform(patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(om.writeValueAsBytes(gramaPanchayatDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the GramaPanchayat in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteGramaPanchayat() throws Exception {
        // Initialize the database
        insertedGramaPanchayat = gramaPanchayatRepository.saveAndFlush(gramaPanchayat);

        long databaseSizeBeforeDelete = getRepositoryCount();

        // Delete the gramaPanchayat
        restGramaPanchayatMockMvc
            .perform(delete(ENTITY_API_URL_ID, gramaPanchayat.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        assertDecrementedRepositoryCount(databaseSizeBeforeDelete);
    }

    protected long getRepositoryCount() {
        return gramaPanchayatRepository.count();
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

    protected GramaPanchayat getPersistedGramaPanchayat(GramaPanchayat gramaPanchayat) {
        return gramaPanchayatRepository.findById(gramaPanchayat.getId()).orElseThrow();
    }

    protected void assertPersistedGramaPanchayatToMatchAllProperties(GramaPanchayat expectedGramaPanchayat) {
        assertGramaPanchayatAllPropertiesEquals(expectedGramaPanchayat, getPersistedGramaPanchayat(expectedGramaPanchayat));
    }

    protected void assertPersistedGramaPanchayatToMatchUpdatableProperties(GramaPanchayat expectedGramaPanchayat) {
        assertGramaPanchayatAllUpdatablePropertiesEquals(expectedGramaPanchayat, getPersistedGramaPanchayat(expectedGramaPanchayat));
    }
}
