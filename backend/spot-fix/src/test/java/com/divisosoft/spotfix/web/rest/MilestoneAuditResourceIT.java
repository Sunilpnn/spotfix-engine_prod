package com.divisosoft.spotfix.web.rest;

import static com.divisosoft.spotfix.domain.MilestoneAuditAsserts.*;
import static com.divisosoft.spotfix.web.rest.TestUtil.createUpdateProxyForBean;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.divisosoft.spotfix.IntegrationTest;
import com.divisosoft.spotfix.domain.MilestoneAudit;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.WorkPlan;
import com.divisosoft.spotfix.repository.MilestoneAuditRepository;
import com.divisosoft.spotfix.repository.UserRepository;
import com.divisosoft.spotfix.service.MilestoneAuditService;
import com.divisosoft.spotfix.service.dto.MilestoneAuditDTO;
import com.divisosoft.spotfix.service.mapper.MilestoneAuditMapper;
import jakarta.persistence.EntityManager;
import java.time.Instant;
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
 * Integration tests for the {@link MilestoneAuditResource} REST controller.
 */
@IntegrationTest
@ExtendWith(MockitoExtension.class)
@AutoConfigureMockMvc
@WithMockUser
class MilestoneAuditResourceIT {

    private static final String DEFAULT_VERIFIED_MILESTONE = "AAAAAAAAAA";
    private static final String UPDATED_VERIFIED_MILESTONE = "BBBBBBBBBB";

    private static final Boolean DEFAULT_IS_SATISFACTORY = false;
    private static final Boolean UPDATED_IS_SATISFACTORY = true;

    private static final Instant DEFAULT_AUDIT_DATE = Instant.ofEpochMilli(0L);
    private static final Instant UPDATED_AUDIT_DATE = Instant.ofEpochMilli(1788451714246L);

    private static final String DEFAULT_REMARKS = "AAAAAAAAAA";
    private static final String UPDATED_REMARKS = "BBBBBBBBBB";

    private static final Double DEFAULT_LATITUDE = -90D;
    private static final Double UPDATED_LATITUDE = -89D;
    private static final Double SMALLER_LATITUDE = -90D - 1D;

    private static final Double DEFAULT_LONGITUDE = -180D;
    private static final Double UPDATED_LONGITUDE = -179D;
    private static final Double SMALLER_LONGITUDE = -180D - 1D;

    private static final String ENTITY_API_URL = "/api/milestone-audits";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    @Autowired
    private ObjectMapper om;

    @Autowired
    private MilestoneAuditRepository milestoneAuditRepository;

    @Autowired
    private UserRepository userRepository;

    @Mock
    private MilestoneAuditRepository milestoneAuditRepositoryMock;

    @Autowired
    private MilestoneAuditMapper milestoneAuditMapper;

    @Mock
    private MilestoneAuditService milestoneAuditServiceMock;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restMilestoneAuditMockMvc;

    private MilestoneAudit milestoneAudit;

    private MilestoneAudit insertedMilestoneAudit;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static MilestoneAudit createEntity(EntityManager em) {
        MilestoneAudit milestoneAudit = new MilestoneAudit()
            .verifiedMilestone(DEFAULT_VERIFIED_MILESTONE)
            .isSatisfactory(DEFAULT_IS_SATISFACTORY)
            .auditDate(DEFAULT_AUDIT_DATE)
            .remarks(DEFAULT_REMARKS)
            .latitude(DEFAULT_LATITUDE)
            .longitude(DEFAULT_LONGITUDE);
        // Add required entity
        WorkPlan workPlan;
        if (TestUtil.findAll(em, WorkPlan.class).isEmpty()) {
            workPlan = WorkPlanResourceIT.createEntity(em);
            em.persist(workPlan);
            em.flush();
        } else {
            workPlan = TestUtil.findAll(em, WorkPlan.class).get(0);
        }
        milestoneAudit.setWorkPlan(workPlan);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        milestoneAudit.setAuditor(user);
        return milestoneAudit;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static MilestoneAudit createUpdatedEntity(EntityManager em) {
        MilestoneAudit updatedMilestoneAudit = new MilestoneAudit()
            .verifiedMilestone(UPDATED_VERIFIED_MILESTONE)
            .isSatisfactory(UPDATED_IS_SATISFACTORY)
            .auditDate(UPDATED_AUDIT_DATE)
            .remarks(UPDATED_REMARKS)
            .latitude(UPDATED_LATITUDE)
            .longitude(UPDATED_LONGITUDE);
        // Add required entity
        WorkPlan workPlan;
        if (TestUtil.findAll(em, WorkPlan.class).isEmpty()) {
            workPlan = WorkPlanResourceIT.createUpdatedEntity(em);
            em.persist(workPlan);
            em.flush();
        } else {
            workPlan = TestUtil.findAll(em, WorkPlan.class).get(0);
        }
        updatedMilestoneAudit.setWorkPlan(workPlan);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        updatedMilestoneAudit.setAuditor(user);
        return updatedMilestoneAudit;
    }

    @BeforeEach
    void initTest() {
        milestoneAudit = createEntity(em);
    }

    @AfterEach
    void cleanup() {
        if (insertedMilestoneAudit != null) {
            milestoneAuditRepository.delete(insertedMilestoneAudit);
            insertedMilestoneAudit = null;
        }
    }

    @Test
    @Transactional
    void createMilestoneAudit() throws Exception {
        long databaseSizeBeforeCreate = getRepositoryCount();
        // Create the MilestoneAudit
        MilestoneAuditDTO milestoneAuditDTO = milestoneAuditMapper.toDto(milestoneAudit);
        var returnedMilestoneAuditDTO = om.readValue(
            restMilestoneAuditMockMvc
                .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(milestoneAuditDTO)))
                .andExpect(status().isCreated())
                .andReturn()
                .getResponse()
                .getContentAsString(),
            MilestoneAuditDTO.class
        );

        // Validate the MilestoneAudit in the database
        assertIncrementedRepositoryCount(databaseSizeBeforeCreate);
        var returnedMilestoneAudit = milestoneAuditMapper.toEntity(returnedMilestoneAuditDTO);
        assertMilestoneAuditUpdatableFieldsEquals(returnedMilestoneAudit, getPersistedMilestoneAudit(returnedMilestoneAudit));

        insertedMilestoneAudit = returnedMilestoneAudit;
    }

    @Test
    @Transactional
    void createMilestoneAuditWithExistingId() throws Exception {
        // Create the MilestoneAudit with an existing ID
        milestoneAudit.setId(1L);
        MilestoneAuditDTO milestoneAuditDTO = milestoneAuditMapper.toDto(milestoneAudit);

        long databaseSizeBeforeCreate = getRepositoryCount();

        // An entity with an existing ID cannot be created, so this API call must fail
        restMilestoneAuditMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(milestoneAuditDTO)))
            .andExpect(status().isBadRequest());

        // Validate the MilestoneAudit in the database
        assertSameRepositoryCount(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkVerifiedMilestoneIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        milestoneAudit.setVerifiedMilestone(null);

        // Create the MilestoneAudit, which fails.
        MilestoneAuditDTO milestoneAuditDTO = milestoneAuditMapper.toDto(milestoneAudit);

        restMilestoneAuditMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(milestoneAuditDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkIsSatisfactoryIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        milestoneAudit.setIsSatisfactory(null);

        // Create the MilestoneAudit, which fails.
        MilestoneAuditDTO milestoneAuditDTO = milestoneAuditMapper.toDto(milestoneAudit);

        restMilestoneAuditMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(milestoneAuditDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkAuditDateIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        milestoneAudit.setAuditDate(null);

        // Create the MilestoneAudit, which fails.
        MilestoneAuditDTO milestoneAuditDTO = milestoneAuditMapper.toDto(milestoneAudit);

        restMilestoneAuditMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(milestoneAuditDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllMilestoneAudits() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList
        restMilestoneAuditMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(milestoneAudit.getId().intValue())))
            .andExpect(jsonPath("$.[*].verifiedMilestone").value(hasItem(DEFAULT_VERIFIED_MILESTONE)))
            .andExpect(jsonPath("$.[*].isSatisfactory").value(hasItem(DEFAULT_IS_SATISFACTORY)))
            .andExpect(jsonPath("$.[*].auditDate").value(hasItem(DEFAULT_AUDIT_DATE.toString())))
            .andExpect(jsonPath("$.[*].remarks").value(hasItem(DEFAULT_REMARKS)))
            .andExpect(jsonPath("$.[*].latitude").value(hasItem(DEFAULT_LATITUDE)))
            .andExpect(jsonPath("$.[*].longitude").value(hasItem(DEFAULT_LONGITUDE)));
    }

    @SuppressWarnings({ "unchecked" })
    void getAllMilestoneAuditsWithEagerRelationshipsIsEnabled() throws Exception {
        when(milestoneAuditServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restMilestoneAuditMockMvc.perform(get(ENTITY_API_URL + "?eagerload=true")).andExpect(status().isOk());

        verify(milestoneAuditServiceMock, times(1)).findAllWithEagerRelationships(any());
    }

    @SuppressWarnings({ "unchecked" })
    void getAllMilestoneAuditsWithEagerRelationshipsIsNotEnabled() throws Exception {
        when(milestoneAuditServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restMilestoneAuditMockMvc.perform(get(ENTITY_API_URL + "?eagerload=false")).andExpect(status().isOk());
        verify(milestoneAuditRepositoryMock, times(1)).findAll(any(Pageable.class));
    }

    @Test
    @Transactional
    void getMilestoneAudit() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get the milestoneAudit
        restMilestoneAuditMockMvc
            .perform(get(ENTITY_API_URL_ID, milestoneAudit.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(milestoneAudit.getId().intValue()))
            .andExpect(jsonPath("$.verifiedMilestone").value(DEFAULT_VERIFIED_MILESTONE))
            .andExpect(jsonPath("$.isSatisfactory").value(DEFAULT_IS_SATISFACTORY))
            .andExpect(jsonPath("$.auditDate").value(DEFAULT_AUDIT_DATE.toString()))
            .andExpect(jsonPath("$.remarks").value(DEFAULT_REMARKS))
            .andExpect(jsonPath("$.latitude").value(DEFAULT_LATITUDE))
            .andExpect(jsonPath("$.longitude").value(DEFAULT_LONGITUDE));
    }

    @Test
    @Transactional
    void getMilestoneAuditsByIdFiltering() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        Long id = milestoneAudit.getId();

        defaultMilestoneAuditFiltering("id.equals=" + id, "id.notEquals=" + id);

        defaultMilestoneAuditFiltering("id.greaterThanOrEqual=" + id, "id.greaterThan=" + id);

        defaultMilestoneAuditFiltering("id.lessThanOrEqual=" + id, "id.lessThan=" + id);
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByVerifiedMilestoneIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where verifiedMilestone equals to
        defaultMilestoneAuditFiltering(
            "verifiedMilestone.equals=" + DEFAULT_VERIFIED_MILESTONE,
            "verifiedMilestone.equals=" + UPDATED_VERIFIED_MILESTONE
        );
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByVerifiedMilestoneIsInShouldWork() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where verifiedMilestone in
        defaultMilestoneAuditFiltering(
            "verifiedMilestone.in=" + DEFAULT_VERIFIED_MILESTONE + "," + UPDATED_VERIFIED_MILESTONE,
            "verifiedMilestone.in=" + UPDATED_VERIFIED_MILESTONE
        );
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByVerifiedMilestoneIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where verifiedMilestone is not null
        defaultMilestoneAuditFiltering("verifiedMilestone.specified=true", "verifiedMilestone.specified=false");
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByVerifiedMilestoneContainsSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where verifiedMilestone contains
        defaultMilestoneAuditFiltering(
            "verifiedMilestone.contains=" + DEFAULT_VERIFIED_MILESTONE,
            "verifiedMilestone.contains=" + UPDATED_VERIFIED_MILESTONE
        );
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByVerifiedMilestoneNotContainsSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where verifiedMilestone does not contain
        defaultMilestoneAuditFiltering(
            "verifiedMilestone.doesNotContain=" + UPDATED_VERIFIED_MILESTONE,
            "verifiedMilestone.doesNotContain=" + DEFAULT_VERIFIED_MILESTONE
        );
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByIsSatisfactoryIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where isSatisfactory equals to
        defaultMilestoneAuditFiltering(
            "isSatisfactory.equals=" + DEFAULT_IS_SATISFACTORY,
            "isSatisfactory.equals=" + UPDATED_IS_SATISFACTORY
        );
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByIsSatisfactoryIsInShouldWork() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where isSatisfactory in
        defaultMilestoneAuditFiltering(
            "isSatisfactory.in=" + DEFAULT_IS_SATISFACTORY + "," + UPDATED_IS_SATISFACTORY,
            "isSatisfactory.in=" + UPDATED_IS_SATISFACTORY
        );
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByIsSatisfactoryIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where isSatisfactory is not null
        defaultMilestoneAuditFiltering("isSatisfactory.specified=true", "isSatisfactory.specified=false");
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByAuditDateIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where auditDate equals to
        defaultMilestoneAuditFiltering("auditDate.equals=" + DEFAULT_AUDIT_DATE, "auditDate.equals=" + UPDATED_AUDIT_DATE);
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByAuditDateIsInShouldWork() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where auditDate in
        defaultMilestoneAuditFiltering(
            "auditDate.in=" + DEFAULT_AUDIT_DATE + "," + UPDATED_AUDIT_DATE,
            "auditDate.in=" + UPDATED_AUDIT_DATE
        );
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByAuditDateIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where auditDate is not null
        defaultMilestoneAuditFiltering("auditDate.specified=true", "auditDate.specified=false");
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLatitudeIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where latitude equals to
        defaultMilestoneAuditFiltering("latitude.equals=" + DEFAULT_LATITUDE, "latitude.equals=" + UPDATED_LATITUDE);
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLatitudeIsInShouldWork() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where latitude in
        defaultMilestoneAuditFiltering("latitude.in=" + DEFAULT_LATITUDE + "," + UPDATED_LATITUDE, "latitude.in=" + UPDATED_LATITUDE);
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLatitudeIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where latitude is not null
        defaultMilestoneAuditFiltering("latitude.specified=true", "latitude.specified=false");
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLatitudeIsGreaterThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where latitude is greater than or equal to
        defaultMilestoneAuditFiltering(
            "latitude.greaterThanOrEqual=" + DEFAULT_LATITUDE,
            "latitude.greaterThanOrEqual=" + (DEFAULT_LATITUDE + 1)
        );
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLatitudeIsLessThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where latitude is less than or equal to
        defaultMilestoneAuditFiltering("latitude.lessThanOrEqual=" + DEFAULT_LATITUDE, "latitude.lessThanOrEqual=" + SMALLER_LATITUDE);
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLatitudeIsLessThanSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where latitude is less than
        defaultMilestoneAuditFiltering("latitude.lessThan=" + (DEFAULT_LATITUDE + 1), "latitude.lessThan=" + DEFAULT_LATITUDE);
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLatitudeIsGreaterThanSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where latitude is greater than
        defaultMilestoneAuditFiltering("latitude.greaterThan=" + SMALLER_LATITUDE, "latitude.greaterThan=" + DEFAULT_LATITUDE);
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLongitudeIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where longitude equals to
        defaultMilestoneAuditFiltering("longitude.equals=" + DEFAULT_LONGITUDE, "longitude.equals=" + UPDATED_LONGITUDE);
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLongitudeIsInShouldWork() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where longitude in
        defaultMilestoneAuditFiltering("longitude.in=" + DEFAULT_LONGITUDE + "," + UPDATED_LONGITUDE, "longitude.in=" + UPDATED_LONGITUDE);
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLongitudeIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where longitude is not null
        defaultMilestoneAuditFiltering("longitude.specified=true", "longitude.specified=false");
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLongitudeIsGreaterThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where longitude is greater than or equal to
        defaultMilestoneAuditFiltering(
            "longitude.greaterThanOrEqual=" + DEFAULT_LONGITUDE,
            "longitude.greaterThanOrEqual=" + (DEFAULT_LONGITUDE + 1)
        );
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLongitudeIsLessThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where longitude is less than or equal to
        defaultMilestoneAuditFiltering("longitude.lessThanOrEqual=" + DEFAULT_LONGITUDE, "longitude.lessThanOrEqual=" + SMALLER_LONGITUDE);
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLongitudeIsLessThanSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where longitude is less than
        defaultMilestoneAuditFiltering("longitude.lessThan=" + (DEFAULT_LONGITUDE + 1), "longitude.lessThan=" + DEFAULT_LONGITUDE);
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByLongitudeIsGreaterThanSomething() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        // Get all the milestoneAuditList where longitude is greater than
        defaultMilestoneAuditFiltering("longitude.greaterThan=" + SMALLER_LONGITUDE, "longitude.greaterThan=" + DEFAULT_LONGITUDE);
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByWorkPlanIsEqualToSomething() throws Exception {
        WorkPlan workPlan;
        if (TestUtil.findAll(em, WorkPlan.class).isEmpty()) {
            milestoneAuditRepository.saveAndFlush(milestoneAudit);
            workPlan = WorkPlanResourceIT.createEntity(em);
        } else {
            workPlan = TestUtil.findAll(em, WorkPlan.class).get(0);
        }
        em.persist(workPlan);
        em.flush();
        milestoneAudit.setWorkPlan(workPlan);
        milestoneAuditRepository.saveAndFlush(milestoneAudit);
        Long workPlanId = workPlan.getId();
        // Get all the milestoneAuditList where workPlan equals to workPlanId
        defaultMilestoneAuditShouldBeFound("workPlanId.equals=" + workPlanId);

        // Get all the milestoneAuditList where workPlan equals to (workPlanId + 1)
        defaultMilestoneAuditShouldNotBeFound("workPlanId.equals=" + (workPlanId + 1));
    }

    @Test
    @Transactional
    void getAllMilestoneAuditsByAuditorIsEqualToSomething() throws Exception {
        User auditor;
        if (TestUtil.findAll(em, User.class).isEmpty()) {
            milestoneAuditRepository.saveAndFlush(milestoneAudit);
            auditor = UserResourceIT.createEntity();
        } else {
            auditor = TestUtil.findAll(em, User.class).get(0);
        }
        em.persist(auditor);
        em.flush();
        milestoneAudit.setAuditor(auditor);
        milestoneAuditRepository.saveAndFlush(milestoneAudit);
        Long auditorId = auditor.getId();
        // Get all the milestoneAuditList where auditor equals to auditorId
        defaultMilestoneAuditShouldBeFound("auditorId.equals=" + auditorId);

        // Get all the milestoneAuditList where auditor equals to (auditorId + 1)
        defaultMilestoneAuditShouldNotBeFound("auditorId.equals=" + (auditorId + 1));
    }

    private void defaultMilestoneAuditFiltering(String shouldBeFound, String shouldNotBeFound) throws Exception {
        defaultMilestoneAuditShouldBeFound(shouldBeFound);
        defaultMilestoneAuditShouldNotBeFound(shouldNotBeFound);
    }

    /**
     * Executes the search, and checks that the default entity is returned.
     */
    private void defaultMilestoneAuditShouldBeFound(String filter) throws Exception {
        restMilestoneAuditMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(milestoneAudit.getId().intValue())))
            .andExpect(jsonPath("$.[*].verifiedMilestone").value(hasItem(DEFAULT_VERIFIED_MILESTONE)))
            .andExpect(jsonPath("$.[*].isSatisfactory").value(hasItem(DEFAULT_IS_SATISFACTORY)))
            .andExpect(jsonPath("$.[*].auditDate").value(hasItem(DEFAULT_AUDIT_DATE.toString())))
            .andExpect(jsonPath("$.[*].remarks").value(hasItem(DEFAULT_REMARKS)))
            .andExpect(jsonPath("$.[*].latitude").value(hasItem(DEFAULT_LATITUDE)))
            .andExpect(jsonPath("$.[*].longitude").value(hasItem(DEFAULT_LONGITUDE)));

        // Check, that the count call also returns 1
        restMilestoneAuditMockMvc
            .perform(get(ENTITY_API_URL + "/count?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(content().string("1"));
    }

    /**
     * Executes the search, and checks that the default entity is not returned.
     */
    private void defaultMilestoneAuditShouldNotBeFound(String filter) throws Exception {
        restMilestoneAuditMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$").isArray())
            .andExpect(jsonPath("$").isEmpty());

        // Check, that the count call also returns 0
        restMilestoneAuditMockMvc
            .perform(get(ENTITY_API_URL + "/count?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(content().string("0"));
    }

    @Test
    @Transactional
    void getNonExistingMilestoneAudit() throws Exception {
        // Get the milestoneAudit
        restMilestoneAuditMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingMilestoneAudit() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the milestoneAudit
        MilestoneAudit updatedMilestoneAudit = milestoneAuditRepository.findById(milestoneAudit.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedMilestoneAudit are not directly saved in db
        em.detach(updatedMilestoneAudit);
        updatedMilestoneAudit
            .verifiedMilestone(UPDATED_VERIFIED_MILESTONE)
            .isSatisfactory(UPDATED_IS_SATISFACTORY)
            .auditDate(UPDATED_AUDIT_DATE)
            .remarks(UPDATED_REMARKS)
            .latitude(UPDATED_LATITUDE)
            .longitude(UPDATED_LONGITUDE);
        MilestoneAuditDTO milestoneAuditDTO = milestoneAuditMapper.toDto(updatedMilestoneAudit);

        restMilestoneAuditMockMvc
            .perform(
                put(ENTITY_API_URL_ID, milestoneAuditDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(milestoneAuditDTO))
            )
            .andExpect(status().isOk());

        // Validate the MilestoneAudit in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPersistedMilestoneAuditToMatchAllProperties(updatedMilestoneAudit);
    }

    @Test
    @Transactional
    void putNonExistingMilestoneAudit() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        milestoneAudit.setId(longCount.incrementAndGet());

        // Create the MilestoneAudit
        MilestoneAuditDTO milestoneAuditDTO = milestoneAuditMapper.toDto(milestoneAudit);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restMilestoneAuditMockMvc
            .perform(
                put(ENTITY_API_URL_ID, milestoneAuditDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(milestoneAuditDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the MilestoneAudit in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchMilestoneAudit() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        milestoneAudit.setId(longCount.incrementAndGet());

        // Create the MilestoneAudit
        MilestoneAuditDTO milestoneAuditDTO = milestoneAuditMapper.toDto(milestoneAudit);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restMilestoneAuditMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(milestoneAuditDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the MilestoneAudit in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamMilestoneAudit() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        milestoneAudit.setId(longCount.incrementAndGet());

        // Create the MilestoneAudit
        MilestoneAuditDTO milestoneAuditDTO = milestoneAuditMapper.toDto(milestoneAudit);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restMilestoneAuditMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(milestoneAuditDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the MilestoneAudit in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateMilestoneAuditWithPatch() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the milestoneAudit using partial update
        MilestoneAudit partialUpdatedMilestoneAudit = new MilestoneAudit();
        partialUpdatedMilestoneAudit.setId(milestoneAudit.getId());

        partialUpdatedMilestoneAudit.remarks(UPDATED_REMARKS).latitude(UPDATED_LATITUDE);

        restMilestoneAuditMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedMilestoneAudit.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedMilestoneAudit))
            )
            .andExpect(status().isOk());

        // Validate the MilestoneAudit in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertMilestoneAuditUpdatableFieldsEquals(
            createUpdateProxyForBean(partialUpdatedMilestoneAudit, milestoneAudit),
            getPersistedMilestoneAudit(milestoneAudit)
        );
    }

    @Test
    @Transactional
    void fullUpdateMilestoneAuditWithPatch() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the milestoneAudit using partial update
        MilestoneAudit partialUpdatedMilestoneAudit = new MilestoneAudit();
        partialUpdatedMilestoneAudit.setId(milestoneAudit.getId());

        partialUpdatedMilestoneAudit
            .verifiedMilestone(UPDATED_VERIFIED_MILESTONE)
            .isSatisfactory(UPDATED_IS_SATISFACTORY)
            .auditDate(UPDATED_AUDIT_DATE)
            .remarks(UPDATED_REMARKS)
            .latitude(UPDATED_LATITUDE)
            .longitude(UPDATED_LONGITUDE);

        restMilestoneAuditMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedMilestoneAudit.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedMilestoneAudit))
            )
            .andExpect(status().isOk());

        // Validate the MilestoneAudit in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertMilestoneAuditUpdatableFieldsEquals(partialUpdatedMilestoneAudit, getPersistedMilestoneAudit(partialUpdatedMilestoneAudit));
    }

    @Test
    @Transactional
    void patchNonExistingMilestoneAudit() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        milestoneAudit.setId(longCount.incrementAndGet());

        // Create the MilestoneAudit
        MilestoneAuditDTO milestoneAuditDTO = milestoneAuditMapper.toDto(milestoneAudit);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restMilestoneAuditMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, milestoneAuditDTO.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(milestoneAuditDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the MilestoneAudit in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchMilestoneAudit() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        milestoneAudit.setId(longCount.incrementAndGet());

        // Create the MilestoneAudit
        MilestoneAuditDTO milestoneAuditDTO = milestoneAuditMapper.toDto(milestoneAudit);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restMilestoneAuditMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(milestoneAuditDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the MilestoneAudit in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamMilestoneAudit() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        milestoneAudit.setId(longCount.incrementAndGet());

        // Create the MilestoneAudit
        MilestoneAuditDTO milestoneAuditDTO = milestoneAuditMapper.toDto(milestoneAudit);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restMilestoneAuditMockMvc
            .perform(patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(om.writeValueAsBytes(milestoneAuditDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the MilestoneAudit in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteMilestoneAudit() throws Exception {
        // Initialize the database
        insertedMilestoneAudit = milestoneAuditRepository.saveAndFlush(milestoneAudit);

        long databaseSizeBeforeDelete = getRepositoryCount();

        // Delete the milestoneAudit
        restMilestoneAuditMockMvc
            .perform(delete(ENTITY_API_URL_ID, milestoneAudit.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        assertDecrementedRepositoryCount(databaseSizeBeforeDelete);
    }

    protected long getRepositoryCount() {
        return milestoneAuditRepository.count();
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

    protected MilestoneAudit getPersistedMilestoneAudit(MilestoneAudit milestoneAudit) {
        return milestoneAuditRepository.findById(milestoneAudit.getId()).orElseThrow();
    }

    protected void assertPersistedMilestoneAuditToMatchAllProperties(MilestoneAudit expectedMilestoneAudit) {
        assertMilestoneAuditAllPropertiesEquals(expectedMilestoneAudit, getPersistedMilestoneAudit(expectedMilestoneAudit));
    }

    protected void assertPersistedMilestoneAuditToMatchUpdatableProperties(MilestoneAudit expectedMilestoneAudit) {
        assertMilestoneAuditAllUpdatablePropertiesEquals(expectedMilestoneAudit, getPersistedMilestoneAudit(expectedMilestoneAudit));
    }
}
