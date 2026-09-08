package com.divisosoft.spotfix.web.rest;

import static com.divisosoft.spotfix.domain.ProxyDelegationAsserts.*;
import static com.divisosoft.spotfix.web.rest.TestUtil.createUpdateProxyForBean;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.divisosoft.spotfix.IntegrationTest;
import com.divisosoft.spotfix.domain.ProxyDelegation;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.Ward;
import com.divisosoft.spotfix.domain.enumeration.DelegationScope;
import com.divisosoft.spotfix.domain.enumeration.TicketCategory;
import com.divisosoft.spotfix.repository.ProxyDelegationRepository;
import com.divisosoft.spotfix.repository.UserRepository;
import com.divisosoft.spotfix.service.ProxyDelegationService;
import com.divisosoft.spotfix.service.dto.ProxyDelegationDTO;
import com.divisosoft.spotfix.service.mapper.ProxyDelegationMapper;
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
 * Integration tests for the {@link ProxyDelegationResource} REST controller.
 */
@IntegrationTest
@ExtendWith(MockitoExtension.class)
@AutoConfigureMockMvc
@WithMockUser
class ProxyDelegationResourceIT {

    private static final DelegationScope DEFAULT_SCOPE = DelegationScope.ALL;
    private static final DelegationScope UPDATED_SCOPE = DelegationScope.CATEGORY_SPECIFIC;

    private static final TicketCategory DEFAULT_CATEGORY = TicketCategory.ROAD_DAMAGE;
    private static final TicketCategory UPDATED_CATEGORY = TicketCategory.WATER_SUPPLY;

    private static final Instant DEFAULT_DELEGATED_DATE = Instant.ofEpochMilli(0L);
    private static final Instant UPDATED_DELEGATED_DATE = Instant.ofEpochMilli(1788451714246L);

    private static final Instant DEFAULT_EXPIRY_DATE = Instant.ofEpochMilli(0L);
    private static final Instant UPDATED_EXPIRY_DATE = Instant.ofEpochMilli(1788451714246L);

    private static final Boolean DEFAULT_ACTIVE = false;
    private static final Boolean UPDATED_ACTIVE = true;

    private static final String ENTITY_API_URL = "/api/proxy-delegations";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    @Autowired
    private ObjectMapper om;

    @Autowired
    private ProxyDelegationRepository proxyDelegationRepository;

    @Autowired
    private UserRepository userRepository;

    @Mock
    private ProxyDelegationRepository proxyDelegationRepositoryMock;

    @Autowired
    private ProxyDelegationMapper proxyDelegationMapper;

    @Mock
    private ProxyDelegationService proxyDelegationServiceMock;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restProxyDelegationMockMvc;

    private ProxyDelegation proxyDelegation;

    private ProxyDelegation insertedProxyDelegation;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static ProxyDelegation createEntity(EntityManager em) {
        ProxyDelegation proxyDelegation = new ProxyDelegation()
            .scope(DEFAULT_SCOPE)
            .category(DEFAULT_CATEGORY)
            .delegatedDate(DEFAULT_DELEGATED_DATE)
            .expiryDate(DEFAULT_EXPIRY_DATE)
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
        proxyDelegation.setWard(ward);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        proxyDelegation.setDelegator(user);
        // Add required entity
        proxyDelegation.setDelegatee(user);
        return proxyDelegation;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static ProxyDelegation createUpdatedEntity(EntityManager em) {
        ProxyDelegation updatedProxyDelegation = new ProxyDelegation()
            .scope(UPDATED_SCOPE)
            .category(UPDATED_CATEGORY)
            .delegatedDate(UPDATED_DELEGATED_DATE)
            .expiryDate(UPDATED_EXPIRY_DATE)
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
        updatedProxyDelegation.setWard(ward);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        updatedProxyDelegation.setDelegator(user);
        // Add required entity
        updatedProxyDelegation.setDelegatee(user);
        return updatedProxyDelegation;
    }

    @BeforeEach
    void initTest() {
        proxyDelegation = createEntity(em);
    }

    @AfterEach
    void cleanup() {
        if (insertedProxyDelegation != null) {
            proxyDelegationRepository.delete(insertedProxyDelegation);
            insertedProxyDelegation = null;
        }
    }

    @Test
    @Transactional
    void createProxyDelegation() throws Exception {
        long databaseSizeBeforeCreate = getRepositoryCount();
        // Create the ProxyDelegation
        ProxyDelegationDTO proxyDelegationDTO = proxyDelegationMapper.toDto(proxyDelegation);
        var returnedProxyDelegationDTO = om.readValue(
            restProxyDelegationMockMvc
                .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(proxyDelegationDTO)))
                .andExpect(status().isCreated())
                .andReturn()
                .getResponse()
                .getContentAsString(),
            ProxyDelegationDTO.class
        );

        // Validate the ProxyDelegation in the database
        assertIncrementedRepositoryCount(databaseSizeBeforeCreate);
        var returnedProxyDelegation = proxyDelegationMapper.toEntity(returnedProxyDelegationDTO);
        assertProxyDelegationUpdatableFieldsEquals(returnedProxyDelegation, getPersistedProxyDelegation(returnedProxyDelegation));

        insertedProxyDelegation = returnedProxyDelegation;
    }

    @Test
    @Transactional
    void createProxyDelegationWithExistingId() throws Exception {
        // Create the ProxyDelegation with an existing ID
        proxyDelegation.setId(1L);
        ProxyDelegationDTO proxyDelegationDTO = proxyDelegationMapper.toDto(proxyDelegation);

        long databaseSizeBeforeCreate = getRepositoryCount();

        // An entity with an existing ID cannot be created, so this API call must fail
        restProxyDelegationMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(proxyDelegationDTO)))
            .andExpect(status().isBadRequest());

        // Validate the ProxyDelegation in the database
        assertSameRepositoryCount(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkScopeIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        proxyDelegation.setScope(null);

        // Create the ProxyDelegation, which fails.
        ProxyDelegationDTO proxyDelegationDTO = proxyDelegationMapper.toDto(proxyDelegation);

        restProxyDelegationMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(proxyDelegationDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkDelegatedDateIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        proxyDelegation.setDelegatedDate(null);

        // Create the ProxyDelegation, which fails.
        ProxyDelegationDTO proxyDelegationDTO = proxyDelegationMapper.toDto(proxyDelegation);

        restProxyDelegationMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(proxyDelegationDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkActiveIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        proxyDelegation.setActive(null);

        // Create the ProxyDelegation, which fails.
        ProxyDelegationDTO proxyDelegationDTO = proxyDelegationMapper.toDto(proxyDelegation);

        restProxyDelegationMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(proxyDelegationDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllProxyDelegations() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList
        restProxyDelegationMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(proxyDelegation.getId().intValue())))
            .andExpect(jsonPath("$.[*].scope").value(hasItem(DEFAULT_SCOPE.toString())))
            .andExpect(jsonPath("$.[*].category").value(hasItem(DEFAULT_CATEGORY.toString())))
            .andExpect(jsonPath("$.[*].delegatedDate").value(hasItem(DEFAULT_DELEGATED_DATE.toString())))
            .andExpect(jsonPath("$.[*].expiryDate").value(hasItem(DEFAULT_EXPIRY_DATE.toString())))
            .andExpect(jsonPath("$.[*].active").value(hasItem(DEFAULT_ACTIVE)));
    }

    @SuppressWarnings({ "unchecked" })
    void getAllProxyDelegationsWithEagerRelationshipsIsEnabled() throws Exception {
        when(proxyDelegationServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restProxyDelegationMockMvc.perform(get(ENTITY_API_URL + "?eagerload=true")).andExpect(status().isOk());

        verify(proxyDelegationServiceMock, times(1)).findAllWithEagerRelationships(any());
    }

    @SuppressWarnings({ "unchecked" })
    void getAllProxyDelegationsWithEagerRelationshipsIsNotEnabled() throws Exception {
        when(proxyDelegationServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restProxyDelegationMockMvc.perform(get(ENTITY_API_URL + "?eagerload=false")).andExpect(status().isOk());
        verify(proxyDelegationRepositoryMock, times(1)).findAll(any(Pageable.class));
    }

    @Test
    @Transactional
    void getProxyDelegation() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get the proxyDelegation
        restProxyDelegationMockMvc
            .perform(get(ENTITY_API_URL_ID, proxyDelegation.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(proxyDelegation.getId().intValue()))
            .andExpect(jsonPath("$.scope").value(DEFAULT_SCOPE.toString()))
            .andExpect(jsonPath("$.category").value(DEFAULT_CATEGORY.toString()))
            .andExpect(jsonPath("$.delegatedDate").value(DEFAULT_DELEGATED_DATE.toString()))
            .andExpect(jsonPath("$.expiryDate").value(DEFAULT_EXPIRY_DATE.toString()))
            .andExpect(jsonPath("$.active").value(DEFAULT_ACTIVE));
    }

    @Test
    @Transactional
    void getProxyDelegationsByIdFiltering() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        Long id = proxyDelegation.getId();

        defaultProxyDelegationFiltering("id.equals=" + id, "id.notEquals=" + id);

        defaultProxyDelegationFiltering("id.greaterThanOrEqual=" + id, "id.greaterThan=" + id);

        defaultProxyDelegationFiltering("id.lessThanOrEqual=" + id, "id.lessThan=" + id);
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByScopeIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where scope equals to
        defaultProxyDelegationFiltering("scope.equals=" + DEFAULT_SCOPE, "scope.equals=" + UPDATED_SCOPE);
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByScopeIsInShouldWork() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where scope in
        defaultProxyDelegationFiltering("scope.in=" + DEFAULT_SCOPE + "," + UPDATED_SCOPE, "scope.in=" + UPDATED_SCOPE);
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByScopeIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where scope is not null
        defaultProxyDelegationFiltering("scope.specified=true", "scope.specified=false");
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByCategoryIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where category equals to
        defaultProxyDelegationFiltering("category.equals=" + DEFAULT_CATEGORY, "category.equals=" + UPDATED_CATEGORY);
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByCategoryIsInShouldWork() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where category in
        defaultProxyDelegationFiltering("category.in=" + DEFAULT_CATEGORY + "," + UPDATED_CATEGORY, "category.in=" + UPDATED_CATEGORY);
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByCategoryIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where category is not null
        defaultProxyDelegationFiltering("category.specified=true", "category.specified=false");
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByDelegatedDateIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where delegatedDate equals to
        defaultProxyDelegationFiltering("delegatedDate.equals=" + DEFAULT_DELEGATED_DATE, "delegatedDate.equals=" + UPDATED_DELEGATED_DATE);
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByDelegatedDateIsInShouldWork() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where delegatedDate in
        defaultProxyDelegationFiltering(
            "delegatedDate.in=" + DEFAULT_DELEGATED_DATE + "," + UPDATED_DELEGATED_DATE,
            "delegatedDate.in=" + UPDATED_DELEGATED_DATE
        );
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByDelegatedDateIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where delegatedDate is not null
        defaultProxyDelegationFiltering("delegatedDate.specified=true", "delegatedDate.specified=false");
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByExpiryDateIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where expiryDate equals to
        defaultProxyDelegationFiltering("expiryDate.equals=" + DEFAULT_EXPIRY_DATE, "expiryDate.equals=" + UPDATED_EXPIRY_DATE);
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByExpiryDateIsInShouldWork() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where expiryDate in
        defaultProxyDelegationFiltering(
            "expiryDate.in=" + DEFAULT_EXPIRY_DATE + "," + UPDATED_EXPIRY_DATE,
            "expiryDate.in=" + UPDATED_EXPIRY_DATE
        );
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByExpiryDateIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where expiryDate is not null
        defaultProxyDelegationFiltering("expiryDate.specified=true", "expiryDate.specified=false");
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByActiveIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where active equals to
        defaultProxyDelegationFiltering("active.equals=" + DEFAULT_ACTIVE, "active.equals=" + UPDATED_ACTIVE);
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByActiveIsInShouldWork() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where active in
        defaultProxyDelegationFiltering("active.in=" + DEFAULT_ACTIVE + "," + UPDATED_ACTIVE, "active.in=" + UPDATED_ACTIVE);
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByActiveIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        // Get all the proxyDelegationList where active is not null
        defaultProxyDelegationFiltering("active.specified=true", "active.specified=false");
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByWardIsEqualToSomething() throws Exception {
        Ward ward;
        if (TestUtil.findAll(em, Ward.class).isEmpty()) {
            proxyDelegationRepository.saveAndFlush(proxyDelegation);
            ward = WardResourceIT.createEntity(em);
        } else {
            ward = TestUtil.findAll(em, Ward.class).get(0);
        }
        em.persist(ward);
        em.flush();
        proxyDelegation.setWard(ward);
        proxyDelegationRepository.saveAndFlush(proxyDelegation);
        Long wardId = ward.getId();
        // Get all the proxyDelegationList where ward equals to wardId
        defaultProxyDelegationShouldBeFound("wardId.equals=" + wardId);

        // Get all the proxyDelegationList where ward equals to (wardId + 1)
        defaultProxyDelegationShouldNotBeFound("wardId.equals=" + (wardId + 1));
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByDelegatorIsEqualToSomething() throws Exception {
        User delegator;
        if (TestUtil.findAll(em, User.class).isEmpty()) {
            proxyDelegationRepository.saveAndFlush(proxyDelegation);
            delegator = UserResourceIT.createEntity();
        } else {
            delegator = TestUtil.findAll(em, User.class).get(0);
        }
        em.persist(delegator);
        em.flush();
        proxyDelegation.setDelegator(delegator);
        proxyDelegationRepository.saveAndFlush(proxyDelegation);
        Long delegatorId = delegator.getId();
        // Get all the proxyDelegationList where delegator equals to delegatorId
        defaultProxyDelegationShouldBeFound("delegatorId.equals=" + delegatorId);

        // Get all the proxyDelegationList where delegator equals to (delegatorId + 1)
        defaultProxyDelegationShouldNotBeFound("delegatorId.equals=" + (delegatorId + 1));
    }

    @Test
    @Transactional
    void getAllProxyDelegationsByDelegateeIsEqualToSomething() throws Exception {
        User delegatee;
        if (TestUtil.findAll(em, User.class).isEmpty()) {
            proxyDelegationRepository.saveAndFlush(proxyDelegation);
            delegatee = UserResourceIT.createEntity();
        } else {
            delegatee = TestUtil.findAll(em, User.class).get(0);
        }
        em.persist(delegatee);
        em.flush();
        proxyDelegation.setDelegatee(delegatee);
        proxyDelegationRepository.saveAndFlush(proxyDelegation);
        Long delegateeId = delegatee.getId();
        // Get all the proxyDelegationList where delegatee equals to delegateeId
        defaultProxyDelegationShouldBeFound("delegateeId.equals=" + delegateeId);

        // Get all the proxyDelegationList where delegatee equals to (delegateeId + 1)
        defaultProxyDelegationShouldNotBeFound("delegateeId.equals=" + (delegateeId + 1));
    }

    private void defaultProxyDelegationFiltering(String shouldBeFound, String shouldNotBeFound) throws Exception {
        defaultProxyDelegationShouldBeFound(shouldBeFound);
        defaultProxyDelegationShouldNotBeFound(shouldNotBeFound);
    }

    /**
     * Executes the search, and checks that the default entity is returned.
     */
    private void defaultProxyDelegationShouldBeFound(String filter) throws Exception {
        restProxyDelegationMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(proxyDelegation.getId().intValue())))
            .andExpect(jsonPath("$.[*].scope").value(hasItem(DEFAULT_SCOPE.toString())))
            .andExpect(jsonPath("$.[*].category").value(hasItem(DEFAULT_CATEGORY.toString())))
            .andExpect(jsonPath("$.[*].delegatedDate").value(hasItem(DEFAULT_DELEGATED_DATE.toString())))
            .andExpect(jsonPath("$.[*].expiryDate").value(hasItem(DEFAULT_EXPIRY_DATE.toString())))
            .andExpect(jsonPath("$.[*].active").value(hasItem(DEFAULT_ACTIVE)));

        // Check, that the count call also returns 1
        restProxyDelegationMockMvc
            .perform(get(ENTITY_API_URL + "/count?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(content().string("1"));
    }

    /**
     * Executes the search, and checks that the default entity is not returned.
     */
    private void defaultProxyDelegationShouldNotBeFound(String filter) throws Exception {
        restProxyDelegationMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$").isArray())
            .andExpect(jsonPath("$").isEmpty());

        // Check, that the count call also returns 0
        restProxyDelegationMockMvc
            .perform(get(ENTITY_API_URL + "/count?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(content().string("0"));
    }

    @Test
    @Transactional
    void getNonExistingProxyDelegation() throws Exception {
        // Get the proxyDelegation
        restProxyDelegationMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingProxyDelegation() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the proxyDelegation
        ProxyDelegation updatedProxyDelegation = proxyDelegationRepository.findById(proxyDelegation.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedProxyDelegation are not directly saved in db
        em.detach(updatedProxyDelegation);
        updatedProxyDelegation
            .scope(UPDATED_SCOPE)
            .category(UPDATED_CATEGORY)
            .delegatedDate(UPDATED_DELEGATED_DATE)
            .expiryDate(UPDATED_EXPIRY_DATE)
            .active(UPDATED_ACTIVE);
        ProxyDelegationDTO proxyDelegationDTO = proxyDelegationMapper.toDto(updatedProxyDelegation);

        restProxyDelegationMockMvc
            .perform(
                put(ENTITY_API_URL_ID, proxyDelegationDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(proxyDelegationDTO))
            )
            .andExpect(status().isOk());

        // Validate the ProxyDelegation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPersistedProxyDelegationToMatchAllProperties(updatedProxyDelegation);
    }

    @Test
    @Transactional
    void putNonExistingProxyDelegation() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        proxyDelegation.setId(longCount.incrementAndGet());

        // Create the ProxyDelegation
        ProxyDelegationDTO proxyDelegationDTO = proxyDelegationMapper.toDto(proxyDelegation);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restProxyDelegationMockMvc
            .perform(
                put(ENTITY_API_URL_ID, proxyDelegationDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(proxyDelegationDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the ProxyDelegation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchProxyDelegation() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        proxyDelegation.setId(longCount.incrementAndGet());

        // Create the ProxyDelegation
        ProxyDelegationDTO proxyDelegationDTO = proxyDelegationMapper.toDto(proxyDelegation);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restProxyDelegationMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(proxyDelegationDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the ProxyDelegation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamProxyDelegation() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        proxyDelegation.setId(longCount.incrementAndGet());

        // Create the ProxyDelegation
        ProxyDelegationDTO proxyDelegationDTO = proxyDelegationMapper.toDto(proxyDelegation);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restProxyDelegationMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(proxyDelegationDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the ProxyDelegation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateProxyDelegationWithPatch() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the proxyDelegation using partial update
        ProxyDelegation partialUpdatedProxyDelegation = new ProxyDelegation();
        partialUpdatedProxyDelegation.setId(proxyDelegation.getId());

        partialUpdatedProxyDelegation.category(UPDATED_CATEGORY).delegatedDate(UPDATED_DELEGATED_DATE);

        restProxyDelegationMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedProxyDelegation.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedProxyDelegation))
            )
            .andExpect(status().isOk());

        // Validate the ProxyDelegation in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertProxyDelegationUpdatableFieldsEquals(
            createUpdateProxyForBean(partialUpdatedProxyDelegation, proxyDelegation),
            getPersistedProxyDelegation(proxyDelegation)
        );
    }

    @Test
    @Transactional
    void fullUpdateProxyDelegationWithPatch() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the proxyDelegation using partial update
        ProxyDelegation partialUpdatedProxyDelegation = new ProxyDelegation();
        partialUpdatedProxyDelegation.setId(proxyDelegation.getId());

        partialUpdatedProxyDelegation
            .scope(UPDATED_SCOPE)
            .category(UPDATED_CATEGORY)
            .delegatedDate(UPDATED_DELEGATED_DATE)
            .expiryDate(UPDATED_EXPIRY_DATE)
            .active(UPDATED_ACTIVE);

        restProxyDelegationMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedProxyDelegation.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedProxyDelegation))
            )
            .andExpect(status().isOk());

        // Validate the ProxyDelegation in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertProxyDelegationUpdatableFieldsEquals(
            partialUpdatedProxyDelegation,
            getPersistedProxyDelegation(partialUpdatedProxyDelegation)
        );
    }

    @Test
    @Transactional
    void patchNonExistingProxyDelegation() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        proxyDelegation.setId(longCount.incrementAndGet());

        // Create the ProxyDelegation
        ProxyDelegationDTO proxyDelegationDTO = proxyDelegationMapper.toDto(proxyDelegation);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restProxyDelegationMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, proxyDelegationDTO.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(proxyDelegationDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the ProxyDelegation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchProxyDelegation() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        proxyDelegation.setId(longCount.incrementAndGet());

        // Create the ProxyDelegation
        ProxyDelegationDTO proxyDelegationDTO = proxyDelegationMapper.toDto(proxyDelegation);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restProxyDelegationMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(proxyDelegationDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the ProxyDelegation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamProxyDelegation() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        proxyDelegation.setId(longCount.incrementAndGet());

        // Create the ProxyDelegation
        ProxyDelegationDTO proxyDelegationDTO = proxyDelegationMapper.toDto(proxyDelegation);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restProxyDelegationMockMvc
            .perform(patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(om.writeValueAsBytes(proxyDelegationDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the ProxyDelegation in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteProxyDelegation() throws Exception {
        // Initialize the database
        insertedProxyDelegation = proxyDelegationRepository.saveAndFlush(proxyDelegation);

        long databaseSizeBeforeDelete = getRepositoryCount();

        // Delete the proxyDelegation
        restProxyDelegationMockMvc
            .perform(delete(ENTITY_API_URL_ID, proxyDelegation.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        assertDecrementedRepositoryCount(databaseSizeBeforeDelete);
    }

    protected long getRepositoryCount() {
        return proxyDelegationRepository.count();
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

    protected ProxyDelegation getPersistedProxyDelegation(ProxyDelegation proxyDelegation) {
        return proxyDelegationRepository.findById(proxyDelegation.getId()).orElseThrow();
    }

    protected void assertPersistedProxyDelegationToMatchAllProperties(ProxyDelegation expectedProxyDelegation) {
        assertProxyDelegationAllPropertiesEquals(expectedProxyDelegation, getPersistedProxyDelegation(expectedProxyDelegation));
    }

    protected void assertPersistedProxyDelegationToMatchUpdatableProperties(ProxyDelegation expectedProxyDelegation) {
        assertProxyDelegationAllUpdatablePropertiesEquals(expectedProxyDelegation, getPersistedProxyDelegation(expectedProxyDelegation));
    }
}
