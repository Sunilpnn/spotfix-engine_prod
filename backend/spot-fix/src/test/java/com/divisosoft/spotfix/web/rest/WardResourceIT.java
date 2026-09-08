package com.divisosoft.spotfix.web.rest;

import static com.divisosoft.spotfix.domain.WardAsserts.*;
import static com.divisosoft.spotfix.web.rest.TestUtil.createUpdateProxyForBean;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.divisosoft.spotfix.IntegrationTest;
import com.divisosoft.spotfix.domain.GramaPanchayat;
import com.divisosoft.spotfix.domain.Ward;
import com.divisosoft.spotfix.repository.WardRepository;
import com.divisosoft.spotfix.service.dto.WardDTO;
import com.divisosoft.spotfix.service.mapper.WardMapper;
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
 * Integration tests for the {@link WardResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class WardResourceIT {

    private static final Integer DEFAULT_WARD_NUMBER = 1;
    private static final Integer UPDATED_WARD_NUMBER = 2;
    private static final Integer SMALLER_WARD_NUMBER = 1 - 1;

    private static final String DEFAULT_NAME = "AAAAAAAAAA";
    private static final String UPDATED_NAME = "BBBBBBBBBB";

    private static final Integer DEFAULT_DELIMITATION_YEAR = 1;
    private static final Integer UPDATED_DELIMITATION_YEAR = 2;
    private static final Integer SMALLER_DELIMITATION_YEAR = 1 - 1;

    private static final Integer DEFAULT_TOTAL_VOTERS = 0;
    private static final Integer UPDATED_TOTAL_VOTERS = 1;
    private static final Integer SMALLER_TOTAL_VOTERS = 0 - 1;

    private static final String DEFAULT_DESCRIPTION = "AAAAAAAAAA";
    private static final String UPDATED_DESCRIPTION = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/wards";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    @Autowired
    private ObjectMapper om;

    @Autowired
    private WardRepository wardRepository;

    @Autowired
    private WardMapper wardMapper;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restWardMockMvc;

    private Ward ward;

    private Ward insertedWard;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static Ward createEntity(EntityManager em) {
        Ward ward = new Ward()
            .wardNumber(DEFAULT_WARD_NUMBER)
            .name(DEFAULT_NAME)
            .delimitationYear(DEFAULT_DELIMITATION_YEAR)
            .totalVoters(DEFAULT_TOTAL_VOTERS)
            .description(DEFAULT_DESCRIPTION);
        // Add required entity
        GramaPanchayat gramaPanchayat;
        if (TestUtil.findAll(em, GramaPanchayat.class).isEmpty()) {
            gramaPanchayat = GramaPanchayatResourceIT.createEntity();
            em.persist(gramaPanchayat);
            em.flush();
        } else {
            gramaPanchayat = TestUtil.findAll(em, GramaPanchayat.class).get(0);
        }
        ward.setPanchayat(gramaPanchayat);
        return ward;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static Ward createUpdatedEntity(EntityManager em) {
        Ward updatedWard = new Ward()
            .wardNumber(UPDATED_WARD_NUMBER)
            .name(UPDATED_NAME)
            .delimitationYear(UPDATED_DELIMITATION_YEAR)
            .totalVoters(UPDATED_TOTAL_VOTERS)
            .description(UPDATED_DESCRIPTION);
        // Add required entity
        GramaPanchayat gramaPanchayat;
        if (TestUtil.findAll(em, GramaPanchayat.class).isEmpty()) {
            gramaPanchayat = GramaPanchayatResourceIT.createUpdatedEntity();
            em.persist(gramaPanchayat);
            em.flush();
        } else {
            gramaPanchayat = TestUtil.findAll(em, GramaPanchayat.class).get(0);
        }
        updatedWard.setPanchayat(gramaPanchayat);
        return updatedWard;
    }

    @BeforeEach
    void initTest() {
        ward = createEntity(em);
    }

    @AfterEach
    void cleanup() {
        if (insertedWard != null) {
            wardRepository.delete(insertedWard);
            insertedWard = null;
        }
    }

    @Test
    @Transactional
    void createWard() throws Exception {
        long databaseSizeBeforeCreate = getRepositoryCount();
        // Create the Ward
        WardDTO wardDTO = wardMapper.toDto(ward);
        var returnedWardDTO = om.readValue(
            restWardMockMvc
                .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardDTO)))
                .andExpect(status().isCreated())
                .andReturn()
                .getResponse()
                .getContentAsString(),
            WardDTO.class
        );

        // Validate the Ward in the database
        assertIncrementedRepositoryCount(databaseSizeBeforeCreate);
        var returnedWard = wardMapper.toEntity(returnedWardDTO);
        assertWardUpdatableFieldsEquals(returnedWard, getPersistedWard(returnedWard));

        insertedWard = returnedWard;
    }

    @Test
    @Transactional
    void createWardWithExistingId() throws Exception {
        // Create the Ward with an existing ID
        ward.setId(1L);
        WardDTO wardDTO = wardMapper.toDto(ward);

        long databaseSizeBeforeCreate = getRepositoryCount();

        // An entity with an existing ID cannot be created, so this API call must fail
        restWardMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardDTO)))
            .andExpect(status().isBadRequest());

        // Validate the Ward in the database
        assertSameRepositoryCount(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkWardNumberIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        ward.setWardNumber(null);

        // Create the Ward, which fails.
        WardDTO wardDTO = wardMapper.toDto(ward);

        restWardMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkNameIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        ward.setName(null);

        // Create the Ward, which fails.
        WardDTO wardDTO = wardMapper.toDto(ward);

        restWardMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkDelimitationYearIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        ward.setDelimitationYear(null);

        // Create the Ward, which fails.
        WardDTO wardDTO = wardMapper.toDto(ward);

        restWardMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllWards() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList
        restWardMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(ward.getId().intValue())))
            .andExpect(jsonPath("$.[*].wardNumber").value(hasItem(DEFAULT_WARD_NUMBER)))
            .andExpect(jsonPath("$.[*].name").value(hasItem(DEFAULT_NAME)))
            .andExpect(jsonPath("$.[*].delimitationYear").value(hasItem(DEFAULT_DELIMITATION_YEAR)))
            .andExpect(jsonPath("$.[*].totalVoters").value(hasItem(DEFAULT_TOTAL_VOTERS)))
            .andExpect(jsonPath("$.[*].description").value(hasItem(DEFAULT_DESCRIPTION)));
    }

    @Test
    @Transactional
    void getWard() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get the ward
        restWardMockMvc
            .perform(get(ENTITY_API_URL_ID, ward.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(ward.getId().intValue()))
            .andExpect(jsonPath("$.wardNumber").value(DEFAULT_WARD_NUMBER))
            .andExpect(jsonPath("$.name").value(DEFAULT_NAME))
            .andExpect(jsonPath("$.delimitationYear").value(DEFAULT_DELIMITATION_YEAR))
            .andExpect(jsonPath("$.totalVoters").value(DEFAULT_TOTAL_VOTERS))
            .andExpect(jsonPath("$.description").value(DEFAULT_DESCRIPTION));
    }

    @Test
    @Transactional
    void getWardsByIdFiltering() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        Long id = ward.getId();

        defaultWardFiltering("id.equals=" + id, "id.notEquals=" + id);

        defaultWardFiltering("id.greaterThanOrEqual=" + id, "id.greaterThan=" + id);

        defaultWardFiltering("id.lessThanOrEqual=" + id, "id.lessThan=" + id);
    }

    @Test
    @Transactional
    void getAllWardsByWardNumberIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where wardNumber equals to
        defaultWardFiltering("wardNumber.equals=" + DEFAULT_WARD_NUMBER, "wardNumber.equals=" + UPDATED_WARD_NUMBER);
    }

    @Test
    @Transactional
    void getAllWardsByWardNumberIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where wardNumber in
        defaultWardFiltering("wardNumber.in=" + DEFAULT_WARD_NUMBER + "," + UPDATED_WARD_NUMBER, "wardNumber.in=" + UPDATED_WARD_NUMBER);
    }

    @Test
    @Transactional
    void getAllWardsByWardNumberIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where wardNumber is not null
        defaultWardFiltering("wardNumber.specified=true", "wardNumber.specified=false");
    }

    @Test
    @Transactional
    void getAllWardsByWardNumberIsGreaterThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where wardNumber is greater than or equal to
        defaultWardFiltering(
            "wardNumber.greaterThanOrEqual=" + DEFAULT_WARD_NUMBER,
            "wardNumber.greaterThanOrEqual=" + (DEFAULT_WARD_NUMBER + 1)
        );
    }

    @Test
    @Transactional
    void getAllWardsByWardNumberIsLessThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where wardNumber is less than or equal to
        defaultWardFiltering("wardNumber.lessThanOrEqual=" + DEFAULT_WARD_NUMBER, "wardNumber.lessThanOrEqual=" + SMALLER_WARD_NUMBER);
    }

    @Test
    @Transactional
    void getAllWardsByWardNumberIsLessThanSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where wardNumber is less than
        defaultWardFiltering("wardNumber.lessThan=" + (DEFAULT_WARD_NUMBER + 1), "wardNumber.lessThan=" + DEFAULT_WARD_NUMBER);
    }

    @Test
    @Transactional
    void getAllWardsByWardNumberIsGreaterThanSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where wardNumber is greater than
        defaultWardFiltering("wardNumber.greaterThan=" + SMALLER_WARD_NUMBER, "wardNumber.greaterThan=" + DEFAULT_WARD_NUMBER);
    }

    @Test
    @Transactional
    void getAllWardsByNameIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where name equals to
        defaultWardFiltering("name.equals=" + DEFAULT_NAME, "name.equals=" + UPDATED_NAME);
    }

    @Test
    @Transactional
    void getAllWardsByNameIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where name in
        defaultWardFiltering("name.in=" + DEFAULT_NAME + "," + UPDATED_NAME, "name.in=" + UPDATED_NAME);
    }

    @Test
    @Transactional
    void getAllWardsByNameIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where name is not null
        defaultWardFiltering("name.specified=true", "name.specified=false");
    }

    @Test
    @Transactional
    void getAllWardsByNameContainsSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where name contains
        defaultWardFiltering("name.contains=" + DEFAULT_NAME, "name.contains=" + UPDATED_NAME);
    }

    @Test
    @Transactional
    void getAllWardsByNameNotContainsSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where name does not contain
        defaultWardFiltering("name.doesNotContain=" + UPDATED_NAME, "name.doesNotContain=" + DEFAULT_NAME);
    }

    @Test
    @Transactional
    void getAllWardsByDelimitationYearIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where delimitationYear equals to
        defaultWardFiltering(
            "delimitationYear.equals=" + DEFAULT_DELIMITATION_YEAR,
            "delimitationYear.equals=" + UPDATED_DELIMITATION_YEAR
        );
    }

    @Test
    @Transactional
    void getAllWardsByDelimitationYearIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where delimitationYear in
        defaultWardFiltering(
            "delimitationYear.in=" + DEFAULT_DELIMITATION_YEAR + "," + UPDATED_DELIMITATION_YEAR,
            "delimitationYear.in=" + UPDATED_DELIMITATION_YEAR
        );
    }

    @Test
    @Transactional
    void getAllWardsByDelimitationYearIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where delimitationYear is not null
        defaultWardFiltering("delimitationYear.specified=true", "delimitationYear.specified=false");
    }

    @Test
    @Transactional
    void getAllWardsByDelimitationYearIsGreaterThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where delimitationYear is greater than or equal to
        defaultWardFiltering(
            "delimitationYear.greaterThanOrEqual=" + DEFAULT_DELIMITATION_YEAR,
            "delimitationYear.greaterThanOrEqual=" + UPDATED_DELIMITATION_YEAR
        );
    }

    @Test
    @Transactional
    void getAllWardsByDelimitationYearIsLessThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where delimitationYear is less than or equal to
        defaultWardFiltering(
            "delimitationYear.lessThanOrEqual=" + DEFAULT_DELIMITATION_YEAR,
            "delimitationYear.lessThanOrEqual=" + SMALLER_DELIMITATION_YEAR
        );
    }

    @Test
    @Transactional
    void getAllWardsByDelimitationYearIsLessThanSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where delimitationYear is less than
        defaultWardFiltering(
            "delimitationYear.lessThan=" + UPDATED_DELIMITATION_YEAR,
            "delimitationYear.lessThan=" + DEFAULT_DELIMITATION_YEAR
        );
    }

    @Test
    @Transactional
    void getAllWardsByDelimitationYearIsGreaterThanSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where delimitationYear is greater than
        defaultWardFiltering(
            "delimitationYear.greaterThan=" + SMALLER_DELIMITATION_YEAR,
            "delimitationYear.greaterThan=" + DEFAULT_DELIMITATION_YEAR
        );
    }

    @Test
    @Transactional
    void getAllWardsByTotalVotersIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where totalVoters equals to
        defaultWardFiltering("totalVoters.equals=" + DEFAULT_TOTAL_VOTERS, "totalVoters.equals=" + UPDATED_TOTAL_VOTERS);
    }

    @Test
    @Transactional
    void getAllWardsByTotalVotersIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where totalVoters in
        defaultWardFiltering(
            "totalVoters.in=" + DEFAULT_TOTAL_VOTERS + "," + UPDATED_TOTAL_VOTERS,
            "totalVoters.in=" + UPDATED_TOTAL_VOTERS
        );
    }

    @Test
    @Transactional
    void getAllWardsByTotalVotersIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where totalVoters is not null
        defaultWardFiltering("totalVoters.specified=true", "totalVoters.specified=false");
    }

    @Test
    @Transactional
    void getAllWardsByTotalVotersIsGreaterThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where totalVoters is greater than or equal to
        defaultWardFiltering(
            "totalVoters.greaterThanOrEqual=" + DEFAULT_TOTAL_VOTERS,
            "totalVoters.greaterThanOrEqual=" + UPDATED_TOTAL_VOTERS
        );
    }

    @Test
    @Transactional
    void getAllWardsByTotalVotersIsLessThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where totalVoters is less than or equal to
        defaultWardFiltering("totalVoters.lessThanOrEqual=" + DEFAULT_TOTAL_VOTERS, "totalVoters.lessThanOrEqual=" + SMALLER_TOTAL_VOTERS);
    }

    @Test
    @Transactional
    void getAllWardsByTotalVotersIsLessThanSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where totalVoters is less than
        defaultWardFiltering("totalVoters.lessThan=" + UPDATED_TOTAL_VOTERS, "totalVoters.lessThan=" + DEFAULT_TOTAL_VOTERS);
    }

    @Test
    @Transactional
    void getAllWardsByTotalVotersIsGreaterThanSomething() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        // Get all the wardList where totalVoters is greater than
        defaultWardFiltering("totalVoters.greaterThan=" + SMALLER_TOTAL_VOTERS, "totalVoters.greaterThan=" + DEFAULT_TOTAL_VOTERS);
    }

    @Test
    @Transactional
    void getAllWardsByPanchayatIsEqualToSomething() throws Exception {
        GramaPanchayat panchayat;
        if (TestUtil.findAll(em, GramaPanchayat.class).isEmpty()) {
            wardRepository.saveAndFlush(ward);
            panchayat = GramaPanchayatResourceIT.createEntity();
        } else {
            panchayat = TestUtil.findAll(em, GramaPanchayat.class).get(0);
        }
        em.persist(panchayat);
        em.flush();
        ward.setPanchayat(panchayat);
        wardRepository.saveAndFlush(ward);
        Long panchayatId = panchayat.getId();
        // Get all the wardList where panchayat equals to panchayatId
        defaultWardShouldBeFound("panchayatId.equals=" + panchayatId);

        // Get all the wardList where panchayat equals to (panchayatId + 1)
        defaultWardShouldNotBeFound("panchayatId.equals=" + (panchayatId + 1));
    }

    private void defaultWardFiltering(String shouldBeFound, String shouldNotBeFound) throws Exception {
        defaultWardShouldBeFound(shouldBeFound);
        defaultWardShouldNotBeFound(shouldNotBeFound);
    }

    /**
     * Executes the search, and checks that the default entity is returned.
     */
    private void defaultWardShouldBeFound(String filter) throws Exception {
        restWardMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(ward.getId().intValue())))
            .andExpect(jsonPath("$.[*].wardNumber").value(hasItem(DEFAULT_WARD_NUMBER)))
            .andExpect(jsonPath("$.[*].name").value(hasItem(DEFAULT_NAME)))
            .andExpect(jsonPath("$.[*].delimitationYear").value(hasItem(DEFAULT_DELIMITATION_YEAR)))
            .andExpect(jsonPath("$.[*].totalVoters").value(hasItem(DEFAULT_TOTAL_VOTERS)))
            .andExpect(jsonPath("$.[*].description").value(hasItem(DEFAULT_DESCRIPTION)));

        // Check, that the count call also returns 1
        restWardMockMvc
            .perform(get(ENTITY_API_URL + "/count?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(content().string("1"));
    }

    /**
     * Executes the search, and checks that the default entity is not returned.
     */
    private void defaultWardShouldNotBeFound(String filter) throws Exception {
        restWardMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$").isArray())
            .andExpect(jsonPath("$").isEmpty());

        // Check, that the count call also returns 0
        restWardMockMvc
            .perform(get(ENTITY_API_URL + "/count?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(content().string("0"));
    }

    @Test
    @Transactional
    void getNonExistingWard() throws Exception {
        // Get the ward
        restWardMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingWard() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the ward
        Ward updatedWard = wardRepository.findById(ward.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedWard are not directly saved in db
        em.detach(updatedWard);
        updatedWard
            .wardNumber(UPDATED_WARD_NUMBER)
            .name(UPDATED_NAME)
            .delimitationYear(UPDATED_DELIMITATION_YEAR)
            .totalVoters(UPDATED_TOTAL_VOTERS)
            .description(UPDATED_DESCRIPTION);
        WardDTO wardDTO = wardMapper.toDto(updatedWard);

        restWardMockMvc
            .perform(put(ENTITY_API_URL_ID, wardDTO.getId()).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardDTO)))
            .andExpect(status().isOk());

        // Validate the Ward in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPersistedWardToMatchAllProperties(updatedWard);
    }

    @Test
    @Transactional
    void putNonExistingWard() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        ward.setId(longCount.incrementAndGet());

        // Create the Ward
        WardDTO wardDTO = wardMapper.toDto(ward);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWardMockMvc
            .perform(put(ENTITY_API_URL_ID, wardDTO.getId()).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardDTO)))
            .andExpect(status().isBadRequest());

        // Validate the Ward in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchWard() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        ward.setId(longCount.incrementAndGet());

        // Create the Ward
        WardDTO wardDTO = wardMapper.toDto(ward);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the Ward in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamWard() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        ward.setId(longCount.incrementAndGet());

        // Create the Ward
        WardDTO wardDTO = wardMapper.toDto(ward);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the Ward in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateWardWithPatch() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the ward using partial update
        Ward partialUpdatedWard = new Ward();
        partialUpdatedWard.setId(ward.getId());

        restWardMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWard.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWard))
            )
            .andExpect(status().isOk());

        // Validate the Ward in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWardUpdatableFieldsEquals(createUpdateProxyForBean(partialUpdatedWard, ward), getPersistedWard(ward));
    }

    @Test
    @Transactional
    void fullUpdateWardWithPatch() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the ward using partial update
        Ward partialUpdatedWard = new Ward();
        partialUpdatedWard.setId(ward.getId());

        partialUpdatedWard
            .wardNumber(UPDATED_WARD_NUMBER)
            .name(UPDATED_NAME)
            .delimitationYear(UPDATED_DELIMITATION_YEAR)
            .totalVoters(UPDATED_TOTAL_VOTERS)
            .description(UPDATED_DESCRIPTION);

        restWardMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWard.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWard))
            )
            .andExpect(status().isOk());

        // Validate the Ward in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWardUpdatableFieldsEquals(partialUpdatedWard, getPersistedWard(partialUpdatedWard));
    }

    @Test
    @Transactional
    void patchNonExistingWard() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        ward.setId(longCount.incrementAndGet());

        // Create the Ward
        WardDTO wardDTO = wardMapper.toDto(ward);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWardMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, wardDTO.getId()).contentType("application/merge-patch+json").content(om.writeValueAsBytes(wardDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the Ward in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchWard() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        ward.setId(longCount.incrementAndGet());

        // Create the Ward
        WardDTO wardDTO = wardMapper.toDto(ward);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(wardDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the Ward in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamWard() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        ward.setId(longCount.incrementAndGet());

        // Create the Ward
        WardDTO wardDTO = wardMapper.toDto(ward);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardMockMvc
            .perform(patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(om.writeValueAsBytes(wardDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the Ward in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteWard() throws Exception {
        // Initialize the database
        insertedWard = wardRepository.saveAndFlush(ward);

        long databaseSizeBeforeDelete = getRepositoryCount();

        // Delete the ward
        restWardMockMvc
            .perform(delete(ENTITY_API_URL_ID, ward.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        assertDecrementedRepositoryCount(databaseSizeBeforeDelete);
    }

    protected long getRepositoryCount() {
        return wardRepository.count();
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

    protected Ward getPersistedWard(Ward ward) {
        return wardRepository.findById(ward.getId()).orElseThrow();
    }

    protected void assertPersistedWardToMatchAllProperties(Ward expectedWard) {
        assertWardAllPropertiesEquals(expectedWard, getPersistedWard(expectedWard));
    }

    protected void assertPersistedWardToMatchUpdatableProperties(Ward expectedWard) {
        assertWardAllUpdatablePropertiesEquals(expectedWard, getPersistedWard(expectedWard));
    }
}
