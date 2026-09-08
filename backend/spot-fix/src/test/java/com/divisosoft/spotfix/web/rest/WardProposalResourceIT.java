package com.divisosoft.spotfix.web.rest;

import static com.divisosoft.spotfix.domain.WardProposalAsserts.*;
import static com.divisosoft.spotfix.web.rest.TestUtil.createUpdateProxyForBean;
import static com.divisosoft.spotfix.web.rest.TestUtil.sameNumber;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.divisosoft.spotfix.IntegrationTest;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.Ward;
import com.divisosoft.spotfix.domain.WardProposal;
import com.divisosoft.spotfix.domain.enumeration.ProposalStatus;
import com.divisosoft.spotfix.domain.enumeration.TicketCategory;
import com.divisosoft.spotfix.repository.UserRepository;
import com.divisosoft.spotfix.repository.WardProposalRepository;
import com.divisosoft.spotfix.service.WardProposalService;
import com.divisosoft.spotfix.service.dto.WardProposalDTO;
import com.divisosoft.spotfix.service.mapper.WardProposalMapper;
import jakarta.persistence.EntityManager;
import java.math.BigDecimal;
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
 * Integration tests for the {@link WardProposalResource} REST controller.
 */
@IntegrationTest
@ExtendWith(MockitoExtension.class)
@AutoConfigureMockMvc
@WithMockUser
class WardProposalResourceIT {

    private static final String DEFAULT_TITLE = "AAAAAAAAAA";
    private static final String UPDATED_TITLE = "BBBBBBBBBB";

    private static final String DEFAULT_DESCRIPTION = "AAAAAAAAAA";
    private static final String UPDATED_DESCRIPTION = "BBBBBBBBBB";

    private static final TicketCategory DEFAULT_CATEGORY = TicketCategory.ROAD_DAMAGE;
    private static final TicketCategory UPDATED_CATEGORY = TicketCategory.WATER_SUPPLY;

    private static final BigDecimal DEFAULT_ESTIMATED_COST = new BigDecimal(0);
    private static final BigDecimal UPDATED_ESTIMATED_COST = new BigDecimal(1);
    private static final BigDecimal SMALLER_ESTIMATED_COST = new BigDecimal(0 - 1);

    private static final ProposalStatus DEFAULT_STATUS = ProposalStatus.DRAFT;
    private static final ProposalStatus UPDATED_STATUS = ProposalStatus.GATHERING_SUPPORT;

    private static final Boolean DEFAULT_WARD_SABHA_ELIGIBLE = false;
    private static final Boolean UPDATED_WARD_SABHA_ELIGIBLE = true;

    private static final Integer DEFAULT_SUPPORT_COUNT = 0;
    private static final Integer UPDATED_SUPPORT_COUNT = 1;
    private static final Integer SMALLER_SUPPORT_COUNT = 0 - 1;

    private static final Instant DEFAULT_CREATED_DATE = Instant.ofEpochMilli(0L);
    private static final Instant UPDATED_CREATED_DATE = Instant.ofEpochMilli(1788451714246L);

    private static final Instant DEFAULT_DEADLINE = Instant.ofEpochMilli(0L);
    private static final Instant UPDATED_DEADLINE = Instant.ofEpochMilli(1788451714246L);

    private static final String ENTITY_API_URL = "/api/ward-proposals";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    @Autowired
    private ObjectMapper om;

    @Autowired
    private WardProposalRepository wardProposalRepository;

    @Autowired
    private UserRepository userRepository;

    @Mock
    private WardProposalRepository wardProposalRepositoryMock;

    @Autowired
    private WardProposalMapper wardProposalMapper;

    @Mock
    private WardProposalService wardProposalServiceMock;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restWardProposalMockMvc;

    private WardProposal wardProposal;

    private WardProposal insertedWardProposal;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static WardProposal createEntity(EntityManager em) {
        WardProposal wardProposal = new WardProposal()
            .title(DEFAULT_TITLE)
            .description(DEFAULT_DESCRIPTION)
            .category(DEFAULT_CATEGORY)
            .estimatedCost(DEFAULT_ESTIMATED_COST)
            .status(DEFAULT_STATUS)
            .wardSabhaEligible(DEFAULT_WARD_SABHA_ELIGIBLE)
            .supportCount(DEFAULT_SUPPORT_COUNT)
            .createdDate(DEFAULT_CREATED_DATE)
            .deadline(DEFAULT_DEADLINE);
        // Add required entity
        Ward ward;
        if (TestUtil.findAll(em, Ward.class).isEmpty()) {
            ward = WardResourceIT.createEntity(em);
            em.persist(ward);
            em.flush();
        } else {
            ward = TestUtil.findAll(em, Ward.class).get(0);
        }
        wardProposal.setWard(ward);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        wardProposal.setProposer(user);
        return wardProposal;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static WardProposal createUpdatedEntity(EntityManager em) {
        WardProposal updatedWardProposal = new WardProposal()
            .title(UPDATED_TITLE)
            .description(UPDATED_DESCRIPTION)
            .category(UPDATED_CATEGORY)
            .estimatedCost(UPDATED_ESTIMATED_COST)
            .status(UPDATED_STATUS)
            .wardSabhaEligible(UPDATED_WARD_SABHA_ELIGIBLE)
            .supportCount(UPDATED_SUPPORT_COUNT)
            .createdDate(UPDATED_CREATED_DATE)
            .deadline(UPDATED_DEADLINE);
        // Add required entity
        Ward ward;
        if (TestUtil.findAll(em, Ward.class).isEmpty()) {
            ward = WardResourceIT.createUpdatedEntity(em);
            em.persist(ward);
            em.flush();
        } else {
            ward = TestUtil.findAll(em, Ward.class).get(0);
        }
        updatedWardProposal.setWard(ward);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        updatedWardProposal.setProposer(user);
        return updatedWardProposal;
    }

    @BeforeEach
    void initTest() {
        wardProposal = createEntity(em);
    }

    @AfterEach
    void cleanup() {
        if (insertedWardProposal != null) {
            wardProposalRepository.delete(insertedWardProposal);
            insertedWardProposal = null;
        }
    }

    @Test
    @Transactional
    void createWardProposal() throws Exception {
        long databaseSizeBeforeCreate = getRepositoryCount();
        // Create the WardProposal
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);
        var returnedWardProposalDTO = om.readValue(
            restWardProposalMockMvc
                .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalDTO)))
                .andExpect(status().isCreated())
                .andReturn()
                .getResponse()
                .getContentAsString(),
            WardProposalDTO.class
        );

        // Validate the WardProposal in the database
        assertIncrementedRepositoryCount(databaseSizeBeforeCreate);
        var returnedWardProposal = wardProposalMapper.toEntity(returnedWardProposalDTO);
        assertWardProposalUpdatableFieldsEquals(returnedWardProposal, getPersistedWardProposal(returnedWardProposal));

        insertedWardProposal = returnedWardProposal;
    }

    @Test
    @Transactional
    void createWardProposalWithExistingId() throws Exception {
        // Create the WardProposal with an existing ID
        wardProposal.setId(1L);
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);

        long databaseSizeBeforeCreate = getRepositoryCount();

        // An entity with an existing ID cannot be created, so this API call must fail
        restWardProposalMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalDTO)))
            .andExpect(status().isBadRequest());

        // Validate the WardProposal in the database
        assertSameRepositoryCount(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkTitleIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardProposal.setTitle(null);

        // Create the WardProposal, which fails.
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);

        restWardProposalMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkCategoryIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardProposal.setCategory(null);

        // Create the WardProposal, which fails.
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);

        restWardProposalMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkStatusIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardProposal.setStatus(null);

        // Create the WardProposal, which fails.
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);

        restWardProposalMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkWardSabhaEligibleIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardProposal.setWardSabhaEligible(null);

        // Create the WardProposal, which fails.
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);

        restWardProposalMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkSupportCountIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardProposal.setSupportCount(null);

        // Create the WardProposal, which fails.
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);

        restWardProposalMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkCreatedDateIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardProposal.setCreatedDate(null);

        // Create the WardProposal, which fails.
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);

        restWardProposalMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllWardProposals() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList
        restWardProposalMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(wardProposal.getId().intValue())))
            .andExpect(jsonPath("$.[*].title").value(hasItem(DEFAULT_TITLE)))
            .andExpect(jsonPath("$.[*].description").value(hasItem(DEFAULT_DESCRIPTION)))
            .andExpect(jsonPath("$.[*].category").value(hasItem(DEFAULT_CATEGORY.toString())))
            .andExpect(jsonPath("$.[*].estimatedCost").value(hasItem(sameNumber(DEFAULT_ESTIMATED_COST))))
            .andExpect(jsonPath("$.[*].status").value(hasItem(DEFAULT_STATUS.toString())))
            .andExpect(jsonPath("$.[*].wardSabhaEligible").value(hasItem(DEFAULT_WARD_SABHA_ELIGIBLE)))
            .andExpect(jsonPath("$.[*].supportCount").value(hasItem(DEFAULT_SUPPORT_COUNT)))
            .andExpect(jsonPath("$.[*].createdDate").value(hasItem(DEFAULT_CREATED_DATE.toString())))
            .andExpect(jsonPath("$.[*].deadline").value(hasItem(DEFAULT_DEADLINE.toString())));
    }

    @SuppressWarnings({ "unchecked" })
    void getAllWardProposalsWithEagerRelationshipsIsEnabled() throws Exception {
        when(wardProposalServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restWardProposalMockMvc.perform(get(ENTITY_API_URL + "?eagerload=true")).andExpect(status().isOk());

        verify(wardProposalServiceMock, times(1)).findAllWithEagerRelationships(any());
    }

    @SuppressWarnings({ "unchecked" })
    void getAllWardProposalsWithEagerRelationshipsIsNotEnabled() throws Exception {
        when(wardProposalServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restWardProposalMockMvc.perform(get(ENTITY_API_URL + "?eagerload=false")).andExpect(status().isOk());
        verify(wardProposalRepositoryMock, times(1)).findAll(any(Pageable.class));
    }

    @Test
    @Transactional
    void getWardProposal() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get the wardProposal
        restWardProposalMockMvc
            .perform(get(ENTITY_API_URL_ID, wardProposal.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(wardProposal.getId().intValue()))
            .andExpect(jsonPath("$.title").value(DEFAULT_TITLE))
            .andExpect(jsonPath("$.description").value(DEFAULT_DESCRIPTION))
            .andExpect(jsonPath("$.category").value(DEFAULT_CATEGORY.toString()))
            .andExpect(jsonPath("$.estimatedCost").value(sameNumber(DEFAULT_ESTIMATED_COST)))
            .andExpect(jsonPath("$.status").value(DEFAULT_STATUS.toString()))
            .andExpect(jsonPath("$.wardSabhaEligible").value(DEFAULT_WARD_SABHA_ELIGIBLE))
            .andExpect(jsonPath("$.supportCount").value(DEFAULT_SUPPORT_COUNT))
            .andExpect(jsonPath("$.createdDate").value(DEFAULT_CREATED_DATE.toString()))
            .andExpect(jsonPath("$.deadline").value(DEFAULT_DEADLINE.toString()));
    }

    @Test
    @Transactional
    void getWardProposalsByIdFiltering() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        Long id = wardProposal.getId();

        defaultWardProposalFiltering("id.equals=" + id, "id.notEquals=" + id);

        defaultWardProposalFiltering("id.greaterThanOrEqual=" + id, "id.greaterThan=" + id);

        defaultWardProposalFiltering("id.lessThanOrEqual=" + id, "id.lessThan=" + id);
    }

    @Test
    @Transactional
    void getAllWardProposalsByTitleIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where title equals to
        defaultWardProposalFiltering("title.equals=" + DEFAULT_TITLE, "title.equals=" + UPDATED_TITLE);
    }

    @Test
    @Transactional
    void getAllWardProposalsByTitleIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where title in
        defaultWardProposalFiltering("title.in=" + DEFAULT_TITLE + "," + UPDATED_TITLE, "title.in=" + UPDATED_TITLE);
    }

    @Test
    @Transactional
    void getAllWardProposalsByTitleIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where title is not null
        defaultWardProposalFiltering("title.specified=true", "title.specified=false");
    }

    @Test
    @Transactional
    void getAllWardProposalsByTitleContainsSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where title contains
        defaultWardProposalFiltering("title.contains=" + DEFAULT_TITLE, "title.contains=" + UPDATED_TITLE);
    }

    @Test
    @Transactional
    void getAllWardProposalsByTitleNotContainsSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where title does not contain
        defaultWardProposalFiltering("title.doesNotContain=" + UPDATED_TITLE, "title.doesNotContain=" + DEFAULT_TITLE);
    }

    @Test
    @Transactional
    void getAllWardProposalsByCategoryIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where category equals to
        defaultWardProposalFiltering("category.equals=" + DEFAULT_CATEGORY, "category.equals=" + UPDATED_CATEGORY);
    }

    @Test
    @Transactional
    void getAllWardProposalsByCategoryIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where category in
        defaultWardProposalFiltering("category.in=" + DEFAULT_CATEGORY + "," + UPDATED_CATEGORY, "category.in=" + UPDATED_CATEGORY);
    }

    @Test
    @Transactional
    void getAllWardProposalsByCategoryIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where category is not null
        defaultWardProposalFiltering("category.specified=true", "category.specified=false");
    }

    @Test
    @Transactional
    void getAllWardProposalsByEstimatedCostIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where estimatedCost equals to
        defaultWardProposalFiltering("estimatedCost.equals=" + DEFAULT_ESTIMATED_COST, "estimatedCost.equals=" + UPDATED_ESTIMATED_COST);
    }

    @Test
    @Transactional
    void getAllWardProposalsByEstimatedCostIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where estimatedCost in
        defaultWardProposalFiltering(
            "estimatedCost.in=" + DEFAULT_ESTIMATED_COST + "," + UPDATED_ESTIMATED_COST,
            "estimatedCost.in=" + UPDATED_ESTIMATED_COST
        );
    }

    @Test
    @Transactional
    void getAllWardProposalsByEstimatedCostIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where estimatedCost is not null
        defaultWardProposalFiltering("estimatedCost.specified=true", "estimatedCost.specified=false");
    }

    @Test
    @Transactional
    void getAllWardProposalsByEstimatedCostIsGreaterThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where estimatedCost is greater than or equal to
        defaultWardProposalFiltering(
            "estimatedCost.greaterThanOrEqual=" + DEFAULT_ESTIMATED_COST,
            "estimatedCost.greaterThanOrEqual=" + UPDATED_ESTIMATED_COST
        );
    }

    @Test
    @Transactional
    void getAllWardProposalsByEstimatedCostIsLessThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where estimatedCost is less than or equal to
        defaultWardProposalFiltering(
            "estimatedCost.lessThanOrEqual=" + DEFAULT_ESTIMATED_COST,
            "estimatedCost.lessThanOrEqual=" + SMALLER_ESTIMATED_COST
        );
    }

    @Test
    @Transactional
    void getAllWardProposalsByEstimatedCostIsLessThanSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where estimatedCost is less than
        defaultWardProposalFiltering(
            "estimatedCost.lessThan=" + UPDATED_ESTIMATED_COST,
            "estimatedCost.lessThan=" + DEFAULT_ESTIMATED_COST
        );
    }

    @Test
    @Transactional
    void getAllWardProposalsByEstimatedCostIsGreaterThanSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where estimatedCost is greater than
        defaultWardProposalFiltering(
            "estimatedCost.greaterThan=" + SMALLER_ESTIMATED_COST,
            "estimatedCost.greaterThan=" + DEFAULT_ESTIMATED_COST
        );
    }

    @Test
    @Transactional
    void getAllWardProposalsByStatusIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where status equals to
        defaultWardProposalFiltering("status.equals=" + DEFAULT_STATUS, "status.equals=" + UPDATED_STATUS);
    }

    @Test
    @Transactional
    void getAllWardProposalsByStatusIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where status in
        defaultWardProposalFiltering("status.in=" + DEFAULT_STATUS + "," + UPDATED_STATUS, "status.in=" + UPDATED_STATUS);
    }

    @Test
    @Transactional
    void getAllWardProposalsByStatusIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where status is not null
        defaultWardProposalFiltering("status.specified=true", "status.specified=false");
    }

    @Test
    @Transactional
    void getAllWardProposalsByWardSabhaEligibleIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where wardSabhaEligible equals to
        defaultWardProposalFiltering(
            "wardSabhaEligible.equals=" + DEFAULT_WARD_SABHA_ELIGIBLE,
            "wardSabhaEligible.equals=" + UPDATED_WARD_SABHA_ELIGIBLE
        );
    }

    @Test
    @Transactional
    void getAllWardProposalsByWardSabhaEligibleIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where wardSabhaEligible in
        defaultWardProposalFiltering(
            "wardSabhaEligible.in=" + DEFAULT_WARD_SABHA_ELIGIBLE + "," + UPDATED_WARD_SABHA_ELIGIBLE,
            "wardSabhaEligible.in=" + UPDATED_WARD_SABHA_ELIGIBLE
        );
    }

    @Test
    @Transactional
    void getAllWardProposalsByWardSabhaEligibleIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where wardSabhaEligible is not null
        defaultWardProposalFiltering("wardSabhaEligible.specified=true", "wardSabhaEligible.specified=false");
    }

    @Test
    @Transactional
    void getAllWardProposalsBySupportCountIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where supportCount equals to
        defaultWardProposalFiltering("supportCount.equals=" + DEFAULT_SUPPORT_COUNT, "supportCount.equals=" + UPDATED_SUPPORT_COUNT);
    }

    @Test
    @Transactional
    void getAllWardProposalsBySupportCountIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where supportCount in
        defaultWardProposalFiltering(
            "supportCount.in=" + DEFAULT_SUPPORT_COUNT + "," + UPDATED_SUPPORT_COUNT,
            "supportCount.in=" + UPDATED_SUPPORT_COUNT
        );
    }

    @Test
    @Transactional
    void getAllWardProposalsBySupportCountIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where supportCount is not null
        defaultWardProposalFiltering("supportCount.specified=true", "supportCount.specified=false");
    }

    @Test
    @Transactional
    void getAllWardProposalsBySupportCountIsGreaterThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where supportCount is greater than or equal to
        defaultWardProposalFiltering(
            "supportCount.greaterThanOrEqual=" + DEFAULT_SUPPORT_COUNT,
            "supportCount.greaterThanOrEqual=" + UPDATED_SUPPORT_COUNT
        );
    }

    @Test
    @Transactional
    void getAllWardProposalsBySupportCountIsLessThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where supportCount is less than or equal to
        defaultWardProposalFiltering(
            "supportCount.lessThanOrEqual=" + DEFAULT_SUPPORT_COUNT,
            "supportCount.lessThanOrEqual=" + SMALLER_SUPPORT_COUNT
        );
    }

    @Test
    @Transactional
    void getAllWardProposalsBySupportCountIsLessThanSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where supportCount is less than
        defaultWardProposalFiltering("supportCount.lessThan=" + UPDATED_SUPPORT_COUNT, "supportCount.lessThan=" + DEFAULT_SUPPORT_COUNT);
    }

    @Test
    @Transactional
    void getAllWardProposalsBySupportCountIsGreaterThanSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where supportCount is greater than
        defaultWardProposalFiltering(
            "supportCount.greaterThan=" + SMALLER_SUPPORT_COUNT,
            "supportCount.greaterThan=" + DEFAULT_SUPPORT_COUNT
        );
    }

    @Test
    @Transactional
    void getAllWardProposalsByCreatedDateIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where createdDate equals to
        defaultWardProposalFiltering("createdDate.equals=" + DEFAULT_CREATED_DATE, "createdDate.equals=" + UPDATED_CREATED_DATE);
    }

    @Test
    @Transactional
    void getAllWardProposalsByCreatedDateIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where createdDate in
        defaultWardProposalFiltering(
            "createdDate.in=" + DEFAULT_CREATED_DATE + "," + UPDATED_CREATED_DATE,
            "createdDate.in=" + UPDATED_CREATED_DATE
        );
    }

    @Test
    @Transactional
    void getAllWardProposalsByCreatedDateIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where createdDate is not null
        defaultWardProposalFiltering("createdDate.specified=true", "createdDate.specified=false");
    }

    @Test
    @Transactional
    void getAllWardProposalsByDeadlineIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where deadline equals to
        defaultWardProposalFiltering("deadline.equals=" + DEFAULT_DEADLINE, "deadline.equals=" + UPDATED_DEADLINE);
    }

    @Test
    @Transactional
    void getAllWardProposalsByDeadlineIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where deadline in
        defaultWardProposalFiltering("deadline.in=" + DEFAULT_DEADLINE + "," + UPDATED_DEADLINE, "deadline.in=" + UPDATED_DEADLINE);
    }

    @Test
    @Transactional
    void getAllWardProposalsByDeadlineIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        // Get all the wardProposalList where deadline is not null
        defaultWardProposalFiltering("deadline.specified=true", "deadline.specified=false");
    }

    @Test
    @Transactional
    void getAllWardProposalsByWardIsEqualToSomething() throws Exception {
        Ward ward;
        if (TestUtil.findAll(em, Ward.class).isEmpty()) {
            wardProposalRepository.saveAndFlush(wardProposal);
            ward = WardResourceIT.createEntity(em);
        } else {
            ward = TestUtil.findAll(em, Ward.class).get(0);
        }
        em.persist(ward);
        em.flush();
        wardProposal.setWard(ward);
        wardProposalRepository.saveAndFlush(wardProposal);
        Long wardId = ward.getId();
        // Get all the wardProposalList where ward equals to wardId
        defaultWardProposalShouldBeFound("wardId.equals=" + wardId);

        // Get all the wardProposalList where ward equals to (wardId + 1)
        defaultWardProposalShouldNotBeFound("wardId.equals=" + (wardId + 1));
    }

    @Test
    @Transactional
    void getAllWardProposalsByProposerIsEqualToSomething() throws Exception {
        User proposer;
        if (TestUtil.findAll(em, User.class).isEmpty()) {
            wardProposalRepository.saveAndFlush(wardProposal);
            proposer = UserResourceIT.createEntity();
        } else {
            proposer = TestUtil.findAll(em, User.class).get(0);
        }
        em.persist(proposer);
        em.flush();
        wardProposal.setProposer(proposer);
        wardProposalRepository.saveAndFlush(wardProposal);
        Long proposerId = proposer.getId();
        // Get all the wardProposalList where proposer equals to proposerId
        defaultWardProposalShouldBeFound("proposerId.equals=" + proposerId);

        // Get all the wardProposalList where proposer equals to (proposerId + 1)
        defaultWardProposalShouldNotBeFound("proposerId.equals=" + (proposerId + 1));
    }

    private void defaultWardProposalFiltering(String shouldBeFound, String shouldNotBeFound) throws Exception {
        defaultWardProposalShouldBeFound(shouldBeFound);
        defaultWardProposalShouldNotBeFound(shouldNotBeFound);
    }

    /**
     * Executes the search, and checks that the default entity is returned.
     */
    private void defaultWardProposalShouldBeFound(String filter) throws Exception {
        restWardProposalMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(wardProposal.getId().intValue())))
            .andExpect(jsonPath("$.[*].title").value(hasItem(DEFAULT_TITLE)))
            .andExpect(jsonPath("$.[*].description").value(hasItem(DEFAULT_DESCRIPTION)))
            .andExpect(jsonPath("$.[*].category").value(hasItem(DEFAULT_CATEGORY.toString())))
            .andExpect(jsonPath("$.[*].estimatedCost").value(hasItem(sameNumber(DEFAULT_ESTIMATED_COST))))
            .andExpect(jsonPath("$.[*].status").value(hasItem(DEFAULT_STATUS.toString())))
            .andExpect(jsonPath("$.[*].wardSabhaEligible").value(hasItem(DEFAULT_WARD_SABHA_ELIGIBLE)))
            .andExpect(jsonPath("$.[*].supportCount").value(hasItem(DEFAULT_SUPPORT_COUNT)))
            .andExpect(jsonPath("$.[*].createdDate").value(hasItem(DEFAULT_CREATED_DATE.toString())))
            .andExpect(jsonPath("$.[*].deadline").value(hasItem(DEFAULT_DEADLINE.toString())));

        // Check, that the count call also returns 1
        restWardProposalMockMvc
            .perform(get(ENTITY_API_URL + "/count?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(content().string("1"));
    }

    /**
     * Executes the search, and checks that the default entity is not returned.
     */
    private void defaultWardProposalShouldNotBeFound(String filter) throws Exception {
        restWardProposalMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$").isArray())
            .andExpect(jsonPath("$").isEmpty());

        // Check, that the count call also returns 0
        restWardProposalMockMvc
            .perform(get(ENTITY_API_URL + "/count?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(content().string("0"));
    }

    @Test
    @Transactional
    void getNonExistingWardProposal() throws Exception {
        // Get the wardProposal
        restWardProposalMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingWardProposal() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardProposal
        WardProposal updatedWardProposal = wardProposalRepository.findById(wardProposal.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedWardProposal are not directly saved in db
        em.detach(updatedWardProposal);
        updatedWardProposal
            .title(UPDATED_TITLE)
            .description(UPDATED_DESCRIPTION)
            .category(UPDATED_CATEGORY)
            .estimatedCost(UPDATED_ESTIMATED_COST)
            .status(UPDATED_STATUS)
            .wardSabhaEligible(UPDATED_WARD_SABHA_ELIGIBLE)
            .supportCount(UPDATED_SUPPORT_COUNT)
            .createdDate(UPDATED_CREATED_DATE)
            .deadline(UPDATED_DEADLINE);
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(updatedWardProposal);

        restWardProposalMockMvc
            .perform(
                put(ENTITY_API_URL_ID, wardProposalDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardProposalDTO))
            )
            .andExpect(status().isOk());

        // Validate the WardProposal in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPersistedWardProposalToMatchAllProperties(updatedWardProposal);
    }

    @Test
    @Transactional
    void putNonExistingWardProposal() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardProposal.setId(longCount.incrementAndGet());

        // Create the WardProposal
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWardProposalMockMvc
            .perform(
                put(ENTITY_API_URL_ID, wardProposalDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardProposalDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardProposal in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchWardProposal() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardProposal.setId(longCount.incrementAndGet());

        // Create the WardProposal
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardProposalMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardProposalDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardProposal in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamWardProposal() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardProposal.setId(longCount.incrementAndGet());

        // Create the WardProposal
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardProposalMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the WardProposal in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateWardProposalWithPatch() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardProposal using partial update
        WardProposal partialUpdatedWardProposal = new WardProposal();
        partialUpdatedWardProposal.setId(wardProposal.getId());

        partialUpdatedWardProposal.category(UPDATED_CATEGORY).estimatedCost(UPDATED_ESTIMATED_COST).deadline(UPDATED_DEADLINE);

        restWardProposalMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWardProposal.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWardProposal))
            )
            .andExpect(status().isOk());

        // Validate the WardProposal in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWardProposalUpdatableFieldsEquals(
            createUpdateProxyForBean(partialUpdatedWardProposal, wardProposal),
            getPersistedWardProposal(wardProposal)
        );
    }

    @Test
    @Transactional
    void fullUpdateWardProposalWithPatch() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardProposal using partial update
        WardProposal partialUpdatedWardProposal = new WardProposal();
        partialUpdatedWardProposal.setId(wardProposal.getId());

        partialUpdatedWardProposal
            .title(UPDATED_TITLE)
            .description(UPDATED_DESCRIPTION)
            .category(UPDATED_CATEGORY)
            .estimatedCost(UPDATED_ESTIMATED_COST)
            .status(UPDATED_STATUS)
            .wardSabhaEligible(UPDATED_WARD_SABHA_ELIGIBLE)
            .supportCount(UPDATED_SUPPORT_COUNT)
            .createdDate(UPDATED_CREATED_DATE)
            .deadline(UPDATED_DEADLINE);

        restWardProposalMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWardProposal.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWardProposal))
            )
            .andExpect(status().isOk());

        // Validate the WardProposal in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWardProposalUpdatableFieldsEquals(partialUpdatedWardProposal, getPersistedWardProposal(partialUpdatedWardProposal));
    }

    @Test
    @Transactional
    void patchNonExistingWardProposal() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardProposal.setId(longCount.incrementAndGet());

        // Create the WardProposal
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWardProposalMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, wardProposalDTO.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(wardProposalDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardProposal in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchWardProposal() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardProposal.setId(longCount.incrementAndGet());

        // Create the WardProposal
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardProposalMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(wardProposalDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardProposal in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamWardProposal() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardProposal.setId(longCount.incrementAndGet());

        // Create the WardProposal
        WardProposalDTO wardProposalDTO = wardProposalMapper.toDto(wardProposal);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardProposalMockMvc
            .perform(patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(om.writeValueAsBytes(wardProposalDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the WardProposal in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteWardProposal() throws Exception {
        // Initialize the database
        insertedWardProposal = wardProposalRepository.saveAndFlush(wardProposal);

        long databaseSizeBeforeDelete = getRepositoryCount();

        // Delete the wardProposal
        restWardProposalMockMvc
            .perform(delete(ENTITY_API_URL_ID, wardProposal.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        assertDecrementedRepositoryCount(databaseSizeBeforeDelete);
    }

    protected long getRepositoryCount() {
        return wardProposalRepository.count();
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

    protected WardProposal getPersistedWardProposal(WardProposal wardProposal) {
        return wardProposalRepository.findById(wardProposal.getId()).orElseThrow();
    }

    protected void assertPersistedWardProposalToMatchAllProperties(WardProposal expectedWardProposal) {
        assertWardProposalAllPropertiesEquals(expectedWardProposal, getPersistedWardProposal(expectedWardProposal));
    }

    protected void assertPersistedWardProposalToMatchUpdatableProperties(WardProposal expectedWardProposal) {
        assertWardProposalAllUpdatablePropertiesEquals(expectedWardProposal, getPersistedWardProposal(expectedWardProposal));
    }
}
