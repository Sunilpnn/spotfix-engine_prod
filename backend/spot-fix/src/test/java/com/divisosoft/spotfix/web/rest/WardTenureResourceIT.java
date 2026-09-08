package com.divisosoft.spotfix.web.rest;

import static com.divisosoft.spotfix.domain.WardTenureAsserts.*;
import static com.divisosoft.spotfix.web.rest.TestUtil.createUpdateProxyForBean;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.divisosoft.spotfix.IntegrationTest;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.Ward;
import com.divisosoft.spotfix.domain.WardTenure;
import com.divisosoft.spotfix.repository.UserRepository;
import com.divisosoft.spotfix.repository.WardTenureRepository;
import com.divisosoft.spotfix.service.WardTenureService;
import com.divisosoft.spotfix.service.dto.WardTenureDTO;
import com.divisosoft.spotfix.service.mapper.WardTenureMapper;
import jakarta.persistence.EntityManager;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Random;
import java.util.concurrent.atomic.AtomicLong;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;
import tools.jackson.databind.ObjectMapper;

/**
 * Integration tests for the {@link WardTenureResource} REST controller.
 */
@IntegrationTest
@ExtendWith(MockitoExtension.class)
@AutoConfigureMockMvc
@WithMockUser
class WardTenureResourceIT {

    private static final LocalDate DEFAULT_START_DATE = LocalDate.ofEpochDay(0L);
    private static final LocalDate UPDATED_START_DATE = LocalDate.parse("2026-09-03");

    private static final LocalDate DEFAULT_END_DATE = LocalDate.ofEpochDay(0L);
    private static final LocalDate UPDATED_END_DATE = LocalDate.parse("2026-09-03");

    private static final Integer DEFAULT_ELECTION_YEAR = 1;
    private static final Integer UPDATED_ELECTION_YEAR = 2;

    private static final Boolean DEFAULT_ACTIVE = false;
    private static final Boolean UPDATED_ACTIVE = true;

    private static final String ENTITY_API_URL = "/api/ward-tenures";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    @Autowired
    private ObjectMapper om;

    @Autowired
    private WardTenureRepository wardTenureRepository;

    @Autowired
    private UserRepository userRepository;

    @Mock
    private WardTenureRepository wardTenureRepositoryMock;

    @Autowired
    private WardTenureMapper wardTenureMapper;

    @Mock
    private WardTenureService wardTenureServiceMock;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restWardTenureMockMvc;

    private WardTenure wardTenure;

    private WardTenure insertedWardTenure;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static WardTenure createEntity(EntityManager em) {
        WardTenure wardTenure = new WardTenure()
            .startDate(DEFAULT_START_DATE)
            .endDate(DEFAULT_END_DATE)
            .electionYear(DEFAULT_ELECTION_YEAR)
            .active(DEFAULT_ACTIVE);
        // Add required entity
        Ward ward;
        if (TestUtil.findAll(em, Ward.class).isEmpty()) {
            ward = WardResourceIT.createEntity(em);
            em.persist(ward);
            em.flush();
        } else {
            ward = TestUtil.findAll(em, Ward.class).get(0);
        }
        wardTenure.setWard(ward);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        wardTenure.setMember(user);
        return wardTenure;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static WardTenure createUpdatedEntity(EntityManager em) {
        WardTenure updatedWardTenure = new WardTenure()
            .startDate(UPDATED_START_DATE)
            .endDate(UPDATED_END_DATE)
            .electionYear(UPDATED_ELECTION_YEAR)
            .active(UPDATED_ACTIVE);
        // Add required entity
        Ward ward;
        if (TestUtil.findAll(em, Ward.class).isEmpty()) {
            ward = WardResourceIT.createUpdatedEntity(em);
            em.persist(ward);
            em.flush();
        } else {
            ward = TestUtil.findAll(em, Ward.class).get(0);
        }
        updatedWardTenure.setWard(ward);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        updatedWardTenure.setMember(user);
        return updatedWardTenure;
    }

    @BeforeEach
    void initTest() {
        wardTenure = createEntity(em);
    }

    @AfterEach
    void cleanup() {
        if (insertedWardTenure != null) {
            wardTenureRepository.delete(insertedWardTenure);
            insertedWardTenure = null;
        }
    }

    @Test
    @Transactional
    void createWardTenure() throws Exception {
        long databaseSizeBeforeCreate = getRepositoryCount();
        // Create the WardTenure
        WardTenureDTO wardTenureDTO = wardTenureMapper.toDto(wardTenure);
        var returnedWardTenureDTO = om.readValue(
            restWardTenureMockMvc
                .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardTenureDTO)))
                .andExpect(status().isCreated())
                .andReturn()
                .getResponse()
                .getContentAsString(),
            WardTenureDTO.class
        );

        // Validate the WardTenure in the database
        assertIncrementedRepositoryCount(databaseSizeBeforeCreate);
        var returnedWardTenure = wardTenureMapper.toEntity(returnedWardTenureDTO);
        assertWardTenureUpdatableFieldsEquals(returnedWardTenure, getPersistedWardTenure(returnedWardTenure));

        insertedWardTenure = returnedWardTenure;
    }

    @Test
    @Transactional
    void createWardTenureWithExistingId() throws Exception {
        // Create the WardTenure with an existing ID
        wardTenure.setId(1L);
        WardTenureDTO wardTenureDTO = wardTenureMapper.toDto(wardTenure);

        long databaseSizeBeforeCreate = getRepositoryCount();

        // An entity with an existing ID cannot be created, so this API call must fail
        restWardTenureMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardTenureDTO)))
            .andExpect(status().isBadRequest());

        // Validate the WardTenure in the database
        assertSameRepositoryCount(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkStartDateIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardTenure.setStartDate(null);

        // Create the WardTenure, which fails.
        WardTenureDTO wardTenureDTO = wardTenureMapper.toDto(wardTenure);

        restWardTenureMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardTenureDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkElectionYearIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardTenure.setElectionYear(null);

        // Create the WardTenure, which fails.
        WardTenureDTO wardTenureDTO = wardTenureMapper.toDto(wardTenure);

        restWardTenureMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardTenureDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkActiveIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardTenure.setActive(null);

        // Create the WardTenure, which fails.
        WardTenureDTO wardTenureDTO = wardTenureMapper.toDto(wardTenure);

        restWardTenureMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardTenureDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllWardTenures() throws Exception {
        // Initialize the database
        insertedWardTenure = wardTenureRepository.saveAndFlush(wardTenure);

        // Get all the wardTenureList
        restWardTenureMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(wardTenure.getId().intValue())))
            .andExpect(jsonPath("$.[*].startDate").value(hasItem(DEFAULT_START_DATE.toString())))
            .andExpect(jsonPath("$.[*].endDate").value(hasItem(DEFAULT_END_DATE.toString())))
            .andExpect(jsonPath("$.[*].electionYear").value(hasItem(DEFAULT_ELECTION_YEAR)))
            .andExpect(jsonPath("$.[*].active").value(hasItem(DEFAULT_ACTIVE)));
    }

    @SuppressWarnings({ "unchecked" })
    void getAllWardTenuresWithEagerRelationshipsIsEnabled() throws Exception {
        when(wardTenureServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restWardTenureMockMvc.perform(get(ENTITY_API_URL + "?eagerload=true")).andExpect(status().isOk());

        verify(wardTenureServiceMock, times(1)).findAllWithEagerRelationships(any());
    }

    @SuppressWarnings({ "unchecked" })
    void getAllWardTenuresWithEagerRelationshipsIsNotEnabled() throws Exception {
        when(wardTenureServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restWardTenureMockMvc.perform(get(ENTITY_API_URL + "?eagerload=false")).andExpect(status().isOk());
        verify(wardTenureRepositoryMock, times(1)).findAll(any(Pageable.class));
    }

    @Test
    @Transactional
    void getWardTenure() throws Exception {
        // Initialize the database
        insertedWardTenure = wardTenureRepository.saveAndFlush(wardTenure);

        // Get the wardTenure
        restWardTenureMockMvc
            .perform(get(ENTITY_API_URL_ID, wardTenure.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(wardTenure.getId().intValue()))
            .andExpect(jsonPath("$.startDate").value(DEFAULT_START_DATE.toString()))
            .andExpect(jsonPath("$.endDate").value(DEFAULT_END_DATE.toString()))
            .andExpect(jsonPath("$.electionYear").value(DEFAULT_ELECTION_YEAR))
            .andExpect(jsonPath("$.active").value(DEFAULT_ACTIVE));
    }

    @Test
    @Transactional
    void getNonExistingWardTenure() throws Exception {
        // Get the wardTenure
        restWardTenureMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingWardTenure() throws Exception {
        // Initialize the database
        insertedWardTenure = wardTenureRepository.saveAndFlush(wardTenure);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardTenure
        WardTenure updatedWardTenure = wardTenureRepository.findById(wardTenure.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedWardTenure are not directly saved in db
        em.detach(updatedWardTenure);
        updatedWardTenure
            .startDate(UPDATED_START_DATE)
            .endDate(UPDATED_END_DATE)
            .electionYear(UPDATED_ELECTION_YEAR)
            .active(UPDATED_ACTIVE);
        WardTenureDTO wardTenureDTO = wardTenureMapper.toDto(updatedWardTenure);

        restWardTenureMockMvc
            .perform(
                put(ENTITY_API_URL_ID, wardTenureDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardTenureDTO))
            )
            .andExpect(status().isOk());

        // Validate the WardTenure in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPersistedWardTenureToMatchAllProperties(updatedWardTenure);
    }

    @Test
    @Transactional
    void putNonExistingWardTenure() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardTenure.setId(longCount.incrementAndGet());

        // Create the WardTenure
        WardTenureDTO wardTenureDTO = wardTenureMapper.toDto(wardTenure);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWardTenureMockMvc
            .perform(
                put(ENTITY_API_URL_ID, wardTenureDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardTenureDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardTenure in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchWardTenure() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardTenure.setId(longCount.incrementAndGet());

        // Create the WardTenure
        WardTenureDTO wardTenureDTO = wardTenureMapper.toDto(wardTenure);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardTenureMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardTenureDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardTenure in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamWardTenure() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardTenure.setId(longCount.incrementAndGet());

        // Create the WardTenure
        WardTenureDTO wardTenureDTO = wardTenureMapper.toDto(wardTenure);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardTenureMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardTenureDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the WardTenure in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateWardTenureWithPatch() throws Exception {
        // Initialize the database
        insertedWardTenure = wardTenureRepository.saveAndFlush(wardTenure);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardTenure using partial update
        WardTenure partialUpdatedWardTenure = new WardTenure();
        partialUpdatedWardTenure.setId(wardTenure.getId());

        partialUpdatedWardTenure.startDate(UPDATED_START_DATE).endDate(UPDATED_END_DATE).electionYear(UPDATED_ELECTION_YEAR);

        restWardTenureMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWardTenure.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWardTenure))
            )
            .andExpect(status().isOk());

        // Validate the WardTenure in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWardTenureUpdatableFieldsEquals(
            createUpdateProxyForBean(partialUpdatedWardTenure, wardTenure),
            getPersistedWardTenure(wardTenure)
        );
    }

    @Test
    @Transactional
    void fullUpdateWardTenureWithPatch() throws Exception {
        // Initialize the database
        insertedWardTenure = wardTenureRepository.saveAndFlush(wardTenure);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardTenure using partial update
        WardTenure partialUpdatedWardTenure = new WardTenure();
        partialUpdatedWardTenure.setId(wardTenure.getId());

        partialUpdatedWardTenure
            .startDate(UPDATED_START_DATE)
            .endDate(UPDATED_END_DATE)
            .electionYear(UPDATED_ELECTION_YEAR)
            .active(UPDATED_ACTIVE);

        restWardTenureMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWardTenure.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWardTenure))
            )
            .andExpect(status().isOk());

        // Validate the WardTenure in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWardTenureUpdatableFieldsEquals(partialUpdatedWardTenure, getPersistedWardTenure(partialUpdatedWardTenure));
    }

    @Test
    @Transactional
    void patchNonExistingWardTenure() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardTenure.setId(longCount.incrementAndGet());

        // Create the WardTenure
        WardTenureDTO wardTenureDTO = wardTenureMapper.toDto(wardTenure);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWardTenureMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, wardTenureDTO.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(wardTenureDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardTenure in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchWardTenure() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardTenure.setId(longCount.incrementAndGet());

        // Create the WardTenure
        WardTenureDTO wardTenureDTO = wardTenureMapper.toDto(wardTenure);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardTenureMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(wardTenureDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardTenure in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamWardTenure() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardTenure.setId(longCount.incrementAndGet());

        // Create the WardTenure
        WardTenureDTO wardTenureDTO = wardTenureMapper.toDto(wardTenure);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardTenureMockMvc
            .perform(patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(om.writeValueAsBytes(wardTenureDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the WardTenure in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteWardTenure() throws Exception {
        // Initialize the database
        insertedWardTenure = wardTenureRepository.saveAndFlush(wardTenure);

        long databaseSizeBeforeDelete = getRepositoryCount();

        // Delete the wardTenure
        restWardTenureMockMvc
            .perform(delete(ENTITY_API_URL_ID, wardTenure.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        assertDecrementedRepositoryCount(databaseSizeBeforeDelete);
    }

    protected long getRepositoryCount() {
        return wardTenureRepository.count();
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

    protected WardTenure getPersistedWardTenure(WardTenure wardTenure) {
        return wardTenureRepository.findById(wardTenure.getId()).orElseThrow();
    }

    protected void assertPersistedWardTenureToMatchAllProperties(WardTenure expectedWardTenure) {
        assertWardTenureAllPropertiesEquals(expectedWardTenure, getPersistedWardTenure(expectedWardTenure));
    }

    protected void assertPersistedWardTenureToMatchUpdatableProperties(WardTenure expectedWardTenure) {
        assertWardTenureAllUpdatablePropertiesEquals(expectedWardTenure, getPersistedWardTenure(expectedWardTenure));
    }
}
