package com.divisosoft.spotfix.web.rest;

import static com.divisosoft.spotfix.domain.WardMemberRatingAsserts.*;
import static com.divisosoft.spotfix.web.rest.TestUtil.createUpdateProxyForBean;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.divisosoft.spotfix.IntegrationTest;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.WardMemberRating;
import com.divisosoft.spotfix.domain.WardTenure;
import com.divisosoft.spotfix.repository.UserRepository;
import com.divisosoft.spotfix.repository.WardMemberRatingRepository;
import com.divisosoft.spotfix.service.WardMemberRatingService;
import com.divisosoft.spotfix.service.dto.WardMemberRatingDTO;
import com.divisosoft.spotfix.service.mapper.WardMemberRatingMapper;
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
 * Integration tests for the {@link WardMemberRatingResource} REST controller.
 */
@IntegrationTest
@ExtendWith(MockitoExtension.class)
@AutoConfigureMockMvc
@WithMockUser
class WardMemberRatingResourceIT {

    private static final Integer DEFAULT_RATING_SCORE = 1;
    private static final Integer UPDATED_RATING_SCORE = 2;
    private static final Integer SMALLER_RATING_SCORE = 1 - 1;

    private static final Integer DEFAULT_RESPONSIVENESS_SCORE = 1;
    private static final Integer UPDATED_RESPONSIVENESS_SCORE = 2;
    private static final Integer SMALLER_RESPONSIVENESS_SCORE = 1 - 1;

    private static final Integer DEFAULT_EXECUTION_SCORE = 1;
    private static final Integer UPDATED_EXECUTION_SCORE = 2;
    private static final Integer SMALLER_EXECUTION_SCORE = 1 - 1;

    private static final String DEFAULT_FEEDBACK = "AAAAAAAAAA";
    private static final String UPDATED_FEEDBACK = "BBBBBBBBBB";

    private static final Instant DEFAULT_CREATED_DATE = Instant.ofEpochMilli(0L);
    private static final Instant UPDATED_CREATED_DATE = Instant.ofEpochMilli(1788451714246L);

    private static final String ENTITY_API_URL = "/api/ward-member-ratings";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    @Autowired
    private ObjectMapper om;

    @Autowired
    private WardMemberRatingRepository wardMemberRatingRepository;

    @Autowired
    private UserRepository userRepository;

    @Mock
    private WardMemberRatingRepository wardMemberRatingRepositoryMock;

    @Autowired
    private WardMemberRatingMapper wardMemberRatingMapper;

    @Mock
    private WardMemberRatingService wardMemberRatingServiceMock;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restWardMemberRatingMockMvc;

    private WardMemberRating wardMemberRating;

    private WardMemberRating insertedWardMemberRating;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static WardMemberRating createEntity(EntityManager em) {
        WardMemberRating wardMemberRating = new WardMemberRating()
            .ratingScore(DEFAULT_RATING_SCORE)
            .responsivenessScore(DEFAULT_RESPONSIVENESS_SCORE)
            .executionScore(DEFAULT_EXECUTION_SCORE)
            .feedback(DEFAULT_FEEDBACK)
            .createdDate(DEFAULT_CREATED_DATE);
        // Add required entity
        WardTenure wardTenure;
        if (TestUtil.findAll(em, WardTenure.class).isEmpty()) {
            wardTenure = WardTenureResourceIT.createEntity(em);
            em.persist(wardTenure);
            em.flush();
        } else {
            wardTenure = TestUtil.findAll(em, WardTenure.class).get(0);
        }
        wardMemberRating.setWardTenure(wardTenure);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        wardMemberRating.setCitizen(user);
        return wardMemberRating;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static WardMemberRating createUpdatedEntity(EntityManager em) {
        WardMemberRating updatedWardMemberRating = new WardMemberRating()
            .ratingScore(UPDATED_RATING_SCORE)
            .responsivenessScore(UPDATED_RESPONSIVENESS_SCORE)
            .executionScore(UPDATED_EXECUTION_SCORE)
            .feedback(UPDATED_FEEDBACK)
            .createdDate(UPDATED_CREATED_DATE);
        // Add required entity
        WardTenure wardTenure;
        if (TestUtil.findAll(em, WardTenure.class).isEmpty()) {
            wardTenure = WardTenureResourceIT.createUpdatedEntity(em);
            em.persist(wardTenure);
            em.flush();
        } else {
            wardTenure = TestUtil.findAll(em, WardTenure.class).get(0);
        }
        updatedWardMemberRating.setWardTenure(wardTenure);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        updatedWardMemberRating.setCitizen(user);
        return updatedWardMemberRating;
    }

    @BeforeEach
    void initTest() {
        wardMemberRating = createEntity(em);
    }

    @AfterEach
    void cleanup() {
        if (insertedWardMemberRating != null) {
            wardMemberRatingRepository.delete(insertedWardMemberRating);
            insertedWardMemberRating = null;
        }
    }

    @Test
    @Transactional
    void createWardMemberRating() throws Exception {
        long databaseSizeBeforeCreate = getRepositoryCount();
        // Create the WardMemberRating
        WardMemberRatingDTO wardMemberRatingDTO = wardMemberRatingMapper.toDto(wardMemberRating);
        var returnedWardMemberRatingDTO = om.readValue(
            restWardMemberRatingMockMvc
                .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardMemberRatingDTO)))
                .andExpect(status().isCreated())
                .andReturn()
                .getResponse()
                .getContentAsString(),
            WardMemberRatingDTO.class
        );

        // Validate the WardMemberRating in the database
        assertIncrementedRepositoryCount(databaseSizeBeforeCreate);
        var returnedWardMemberRating = wardMemberRatingMapper.toEntity(returnedWardMemberRatingDTO);
        assertWardMemberRatingUpdatableFieldsEquals(returnedWardMemberRating, getPersistedWardMemberRating(returnedWardMemberRating));

        insertedWardMemberRating = returnedWardMemberRating;
    }

    @Test
    @Transactional
    void createWardMemberRatingWithExistingId() throws Exception {
        // Create the WardMemberRating with an existing ID
        wardMemberRating.setId(1L);
        WardMemberRatingDTO wardMemberRatingDTO = wardMemberRatingMapper.toDto(wardMemberRating);

        long databaseSizeBeforeCreate = getRepositoryCount();

        // An entity with an existing ID cannot be created, so this API call must fail
        restWardMemberRatingMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardMemberRatingDTO)))
            .andExpect(status().isBadRequest());

        // Validate the WardMemberRating in the database
        assertSameRepositoryCount(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkRatingScoreIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardMemberRating.setRatingScore(null);

        // Create the WardMemberRating, which fails.
        WardMemberRatingDTO wardMemberRatingDTO = wardMemberRatingMapper.toDto(wardMemberRating);

        restWardMemberRatingMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardMemberRatingDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkCreatedDateIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardMemberRating.setCreatedDate(null);

        // Create the WardMemberRating, which fails.
        WardMemberRatingDTO wardMemberRatingDTO = wardMemberRatingMapper.toDto(wardMemberRating);

        restWardMemberRatingMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardMemberRatingDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllWardMemberRatings() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList
        restWardMemberRatingMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(wardMemberRating.getId().intValue())))
            .andExpect(jsonPath("$.[*].ratingScore").value(hasItem(DEFAULT_RATING_SCORE)))
            .andExpect(jsonPath("$.[*].responsivenessScore").value(hasItem(DEFAULT_RESPONSIVENESS_SCORE)))
            .andExpect(jsonPath("$.[*].executionScore").value(hasItem(DEFAULT_EXECUTION_SCORE)))
            .andExpect(jsonPath("$.[*].feedback").value(hasItem(DEFAULT_FEEDBACK)))
            .andExpect(jsonPath("$.[*].createdDate").value(hasItem(DEFAULT_CREATED_DATE.toString())));
    }

    @SuppressWarnings({ "unchecked" })
    void getAllWardMemberRatingsWithEagerRelationshipsIsEnabled() throws Exception {
        when(wardMemberRatingServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restWardMemberRatingMockMvc.perform(get(ENTITY_API_URL + "?eagerload=true")).andExpect(status().isOk());

        verify(wardMemberRatingServiceMock, times(1)).findAllWithEagerRelationships(any());
    }

    @SuppressWarnings({ "unchecked" })
    void getAllWardMemberRatingsWithEagerRelationshipsIsNotEnabled() throws Exception {
        when(wardMemberRatingServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restWardMemberRatingMockMvc.perform(get(ENTITY_API_URL + "?eagerload=false")).andExpect(status().isOk());
        verify(wardMemberRatingRepositoryMock, times(1)).findAll(any(Pageable.class));
    }

    @Test
    @Transactional
    void getWardMemberRating() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get the wardMemberRating
        restWardMemberRatingMockMvc
            .perform(get(ENTITY_API_URL_ID, wardMemberRating.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(wardMemberRating.getId().intValue()))
            .andExpect(jsonPath("$.ratingScore").value(DEFAULT_RATING_SCORE))
            .andExpect(jsonPath("$.responsivenessScore").value(DEFAULT_RESPONSIVENESS_SCORE))
            .andExpect(jsonPath("$.executionScore").value(DEFAULT_EXECUTION_SCORE))
            .andExpect(jsonPath("$.feedback").value(DEFAULT_FEEDBACK))
            .andExpect(jsonPath("$.createdDate").value(DEFAULT_CREATED_DATE.toString()));
    }

    @Test
    @Transactional
    void getWardMemberRatingsByIdFiltering() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        Long id = wardMemberRating.getId();

        defaultWardMemberRatingFiltering("id.equals=" + id, "id.notEquals=" + id);

        defaultWardMemberRatingFiltering("id.greaterThanOrEqual=" + id, "id.greaterThan=" + id);

        defaultWardMemberRatingFiltering("id.lessThanOrEqual=" + id, "id.lessThan=" + id);
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByRatingScoreIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where ratingScore equals to
        defaultWardMemberRatingFiltering("ratingScore.equals=" + DEFAULT_RATING_SCORE, "ratingScore.equals=" + UPDATED_RATING_SCORE);
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByRatingScoreIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where ratingScore in
        defaultWardMemberRatingFiltering(
            "ratingScore.in=" + DEFAULT_RATING_SCORE + "," + UPDATED_RATING_SCORE,
            "ratingScore.in=" + UPDATED_RATING_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByRatingScoreIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where ratingScore is not null
        defaultWardMemberRatingFiltering("ratingScore.specified=true", "ratingScore.specified=false");
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByRatingScoreIsGreaterThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where ratingScore is greater than or equal to
        defaultWardMemberRatingFiltering(
            "ratingScore.greaterThanOrEqual=" + DEFAULT_RATING_SCORE,
            "ratingScore.greaterThanOrEqual=" + (DEFAULT_RATING_SCORE + 1)
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByRatingScoreIsLessThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where ratingScore is less than or equal to
        defaultWardMemberRatingFiltering(
            "ratingScore.lessThanOrEqual=" + DEFAULT_RATING_SCORE,
            "ratingScore.lessThanOrEqual=" + SMALLER_RATING_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByRatingScoreIsLessThanSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where ratingScore is less than
        defaultWardMemberRatingFiltering(
            "ratingScore.lessThan=" + (DEFAULT_RATING_SCORE + 1),
            "ratingScore.lessThan=" + DEFAULT_RATING_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByRatingScoreIsGreaterThanSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where ratingScore is greater than
        defaultWardMemberRatingFiltering(
            "ratingScore.greaterThan=" + SMALLER_RATING_SCORE,
            "ratingScore.greaterThan=" + DEFAULT_RATING_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByResponsivenessScoreIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where responsivenessScore equals to
        defaultWardMemberRatingFiltering(
            "responsivenessScore.equals=" + DEFAULT_RESPONSIVENESS_SCORE,
            "responsivenessScore.equals=" + UPDATED_RESPONSIVENESS_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByResponsivenessScoreIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where responsivenessScore in
        defaultWardMemberRatingFiltering(
            "responsivenessScore.in=" + DEFAULT_RESPONSIVENESS_SCORE + "," + UPDATED_RESPONSIVENESS_SCORE,
            "responsivenessScore.in=" + UPDATED_RESPONSIVENESS_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByResponsivenessScoreIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where responsivenessScore is not null
        defaultWardMemberRatingFiltering("responsivenessScore.specified=true", "responsivenessScore.specified=false");
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByResponsivenessScoreIsGreaterThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where responsivenessScore is greater than or equal to
        defaultWardMemberRatingFiltering(
            "responsivenessScore.greaterThanOrEqual=" + DEFAULT_RESPONSIVENESS_SCORE,
            "responsivenessScore.greaterThanOrEqual=" + (DEFAULT_RESPONSIVENESS_SCORE + 1)
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByResponsivenessScoreIsLessThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where responsivenessScore is less than or equal to
        defaultWardMemberRatingFiltering(
            "responsivenessScore.lessThanOrEqual=" + DEFAULT_RESPONSIVENESS_SCORE,
            "responsivenessScore.lessThanOrEqual=" + SMALLER_RESPONSIVENESS_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByResponsivenessScoreIsLessThanSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where responsivenessScore is less than
        defaultWardMemberRatingFiltering(
            "responsivenessScore.lessThan=" + (DEFAULT_RESPONSIVENESS_SCORE + 1),
            "responsivenessScore.lessThan=" + DEFAULT_RESPONSIVENESS_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByResponsivenessScoreIsGreaterThanSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where responsivenessScore is greater than
        defaultWardMemberRatingFiltering(
            "responsivenessScore.greaterThan=" + SMALLER_RESPONSIVENESS_SCORE,
            "responsivenessScore.greaterThan=" + DEFAULT_RESPONSIVENESS_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByExecutionScoreIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where executionScore equals to
        defaultWardMemberRatingFiltering(
            "executionScore.equals=" + DEFAULT_EXECUTION_SCORE,
            "executionScore.equals=" + UPDATED_EXECUTION_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByExecutionScoreIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where executionScore in
        defaultWardMemberRatingFiltering(
            "executionScore.in=" + DEFAULT_EXECUTION_SCORE + "," + UPDATED_EXECUTION_SCORE,
            "executionScore.in=" + UPDATED_EXECUTION_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByExecutionScoreIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where executionScore is not null
        defaultWardMemberRatingFiltering("executionScore.specified=true", "executionScore.specified=false");
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByExecutionScoreIsGreaterThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where executionScore is greater than or equal to
        defaultWardMemberRatingFiltering(
            "executionScore.greaterThanOrEqual=" + DEFAULT_EXECUTION_SCORE,
            "executionScore.greaterThanOrEqual=" + (DEFAULT_EXECUTION_SCORE + 1)
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByExecutionScoreIsLessThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where executionScore is less than or equal to
        defaultWardMemberRatingFiltering(
            "executionScore.lessThanOrEqual=" + DEFAULT_EXECUTION_SCORE,
            "executionScore.lessThanOrEqual=" + SMALLER_EXECUTION_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByExecutionScoreIsLessThanSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where executionScore is less than
        defaultWardMemberRatingFiltering(
            "executionScore.lessThan=" + (DEFAULT_EXECUTION_SCORE + 1),
            "executionScore.lessThan=" + DEFAULT_EXECUTION_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByExecutionScoreIsGreaterThanSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where executionScore is greater than
        defaultWardMemberRatingFiltering(
            "executionScore.greaterThan=" + SMALLER_EXECUTION_SCORE,
            "executionScore.greaterThan=" + DEFAULT_EXECUTION_SCORE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByCreatedDateIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where createdDate equals to
        defaultWardMemberRatingFiltering("createdDate.equals=" + DEFAULT_CREATED_DATE, "createdDate.equals=" + UPDATED_CREATED_DATE);
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByCreatedDateIsInShouldWork() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where createdDate in
        defaultWardMemberRatingFiltering(
            "createdDate.in=" + DEFAULT_CREATED_DATE + "," + UPDATED_CREATED_DATE,
            "createdDate.in=" + UPDATED_CREATED_DATE
        );
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByCreatedDateIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        // Get all the wardMemberRatingList where createdDate is not null
        defaultWardMemberRatingFiltering("createdDate.specified=true", "createdDate.specified=false");
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByWardTenureIsEqualToSomething() throws Exception {
        WardTenure wardTenure;
        if (TestUtil.findAll(em, WardTenure.class).isEmpty()) {
            wardMemberRatingRepository.saveAndFlush(wardMemberRating);
            wardTenure = WardTenureResourceIT.createEntity(em);
        } else {
            wardTenure = TestUtil.findAll(em, WardTenure.class).get(0);
        }
        em.persist(wardTenure);
        em.flush();
        wardMemberRating.setWardTenure(wardTenure);
        wardMemberRatingRepository.saveAndFlush(wardMemberRating);
        Long wardTenureId = wardTenure.getId();
        // Get all the wardMemberRatingList where wardTenure equals to wardTenureId
        defaultWardMemberRatingShouldBeFound("wardTenureId.equals=" + wardTenureId);

        // Get all the wardMemberRatingList where wardTenure equals to (wardTenureId + 1)
        defaultWardMemberRatingShouldNotBeFound("wardTenureId.equals=" + (wardTenureId + 1));
    }

    @Test
    @Transactional
    void getAllWardMemberRatingsByCitizenIsEqualToSomething() throws Exception {
        User citizen;
        if (TestUtil.findAll(em, User.class).isEmpty()) {
            wardMemberRatingRepository.saveAndFlush(wardMemberRating);
            citizen = UserResourceIT.createEntity();
        } else {
            citizen = TestUtil.findAll(em, User.class).get(0);
        }
        em.persist(citizen);
        em.flush();
        wardMemberRating.setCitizen(citizen);
        wardMemberRatingRepository.saveAndFlush(wardMemberRating);
        Long citizenId = citizen.getId();
        // Get all the wardMemberRatingList where citizen equals to citizenId
        defaultWardMemberRatingShouldBeFound("citizenId.equals=" + citizenId);

        // Get all the wardMemberRatingList where citizen equals to (citizenId + 1)
        defaultWardMemberRatingShouldNotBeFound("citizenId.equals=" + (citizenId + 1));
    }

    private void defaultWardMemberRatingFiltering(String shouldBeFound, String shouldNotBeFound) throws Exception {
        defaultWardMemberRatingShouldBeFound(shouldBeFound);
        defaultWardMemberRatingShouldNotBeFound(shouldNotBeFound);
    }

    /**
     * Executes the search, and checks that the default entity is returned.
     */
    private void defaultWardMemberRatingShouldBeFound(String filter) throws Exception {
        restWardMemberRatingMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(wardMemberRating.getId().intValue())))
            .andExpect(jsonPath("$.[*].ratingScore").value(hasItem(DEFAULT_RATING_SCORE)))
            .andExpect(jsonPath("$.[*].responsivenessScore").value(hasItem(DEFAULT_RESPONSIVENESS_SCORE)))
            .andExpect(jsonPath("$.[*].executionScore").value(hasItem(DEFAULT_EXECUTION_SCORE)))
            .andExpect(jsonPath("$.[*].feedback").value(hasItem(DEFAULT_FEEDBACK)))
            .andExpect(jsonPath("$.[*].createdDate").value(hasItem(DEFAULT_CREATED_DATE.toString())));

        // Check, that the count call also returns 1
        restWardMemberRatingMockMvc
            .perform(get(ENTITY_API_URL + "/count?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(content().string("1"));
    }

    /**
     * Executes the search, and checks that the default entity is not returned.
     */
    private void defaultWardMemberRatingShouldNotBeFound(String filter) throws Exception {
        restWardMemberRatingMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$").isArray())
            .andExpect(jsonPath("$").isEmpty());

        // Check, that the count call also returns 0
        restWardMemberRatingMockMvc
            .perform(get(ENTITY_API_URL + "/count?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(content().string("0"));
    }

    @Test
    @Transactional
    void getNonExistingWardMemberRating() throws Exception {
        // Get the wardMemberRating
        restWardMemberRatingMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingWardMemberRating() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardMemberRating
        WardMemberRating updatedWardMemberRating = wardMemberRatingRepository.findById(wardMemberRating.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedWardMemberRating are not directly saved in db
        em.detach(updatedWardMemberRating);
        updatedWardMemberRating
            .ratingScore(UPDATED_RATING_SCORE)
            .responsivenessScore(UPDATED_RESPONSIVENESS_SCORE)
            .executionScore(UPDATED_EXECUTION_SCORE)
            .feedback(UPDATED_FEEDBACK)
            .createdDate(UPDATED_CREATED_DATE);
        WardMemberRatingDTO wardMemberRatingDTO = wardMemberRatingMapper.toDto(updatedWardMemberRating);

        restWardMemberRatingMockMvc
            .perform(
                put(ENTITY_API_URL_ID, wardMemberRatingDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardMemberRatingDTO))
            )
            .andExpect(status().isOk());

        // Validate the WardMemberRating in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPersistedWardMemberRatingToMatchAllProperties(updatedWardMemberRating);
    }

    @Test
    @Transactional
    void putNonExistingWardMemberRating() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardMemberRating.setId(longCount.incrementAndGet());

        // Create the WardMemberRating
        WardMemberRatingDTO wardMemberRatingDTO = wardMemberRatingMapper.toDto(wardMemberRating);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWardMemberRatingMockMvc
            .perform(
                put(ENTITY_API_URL_ID, wardMemberRatingDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardMemberRatingDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardMemberRating in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchWardMemberRating() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardMemberRating.setId(longCount.incrementAndGet());

        // Create the WardMemberRating
        WardMemberRatingDTO wardMemberRatingDTO = wardMemberRatingMapper.toDto(wardMemberRating);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardMemberRatingMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardMemberRatingDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardMemberRating in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamWardMemberRating() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardMemberRating.setId(longCount.incrementAndGet());

        // Create the WardMemberRating
        WardMemberRatingDTO wardMemberRatingDTO = wardMemberRatingMapper.toDto(wardMemberRating);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardMemberRatingMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardMemberRatingDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the WardMemberRating in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateWardMemberRatingWithPatch() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardMemberRating using partial update
        WardMemberRating partialUpdatedWardMemberRating = new WardMemberRating();
        partialUpdatedWardMemberRating.setId(wardMemberRating.getId());

        partialUpdatedWardMemberRating
            .responsivenessScore(UPDATED_RESPONSIVENESS_SCORE)
            .feedback(UPDATED_FEEDBACK)
            .createdDate(UPDATED_CREATED_DATE);

        restWardMemberRatingMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWardMemberRating.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWardMemberRating))
            )
            .andExpect(status().isOk());

        // Validate the WardMemberRating in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWardMemberRatingUpdatableFieldsEquals(
            createUpdateProxyForBean(partialUpdatedWardMemberRating, wardMemberRating),
            getPersistedWardMemberRating(wardMemberRating)
        );
    }

    @Test
    @Transactional
    void fullUpdateWardMemberRatingWithPatch() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardMemberRating using partial update
        WardMemberRating partialUpdatedWardMemberRating = new WardMemberRating();
        partialUpdatedWardMemberRating.setId(wardMemberRating.getId());

        partialUpdatedWardMemberRating
            .ratingScore(UPDATED_RATING_SCORE)
            .responsivenessScore(UPDATED_RESPONSIVENESS_SCORE)
            .executionScore(UPDATED_EXECUTION_SCORE)
            .feedback(UPDATED_FEEDBACK)
            .createdDate(UPDATED_CREATED_DATE);

        restWardMemberRatingMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWardMemberRating.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWardMemberRating))
            )
            .andExpect(status().isOk());

        // Validate the WardMemberRating in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWardMemberRatingUpdatableFieldsEquals(
            partialUpdatedWardMemberRating,
            getPersistedWardMemberRating(partialUpdatedWardMemberRating)
        );
    }

    @Test
    @Transactional
    void patchNonExistingWardMemberRating() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardMemberRating.setId(longCount.incrementAndGet());

        // Create the WardMemberRating
        WardMemberRatingDTO wardMemberRatingDTO = wardMemberRatingMapper.toDto(wardMemberRating);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWardMemberRatingMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, wardMemberRatingDTO.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(wardMemberRatingDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardMemberRating in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchWardMemberRating() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardMemberRating.setId(longCount.incrementAndGet());

        // Create the WardMemberRating
        WardMemberRatingDTO wardMemberRatingDTO = wardMemberRatingMapper.toDto(wardMemberRating);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardMemberRatingMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(wardMemberRatingDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardMemberRating in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamWardMemberRating() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardMemberRating.setId(longCount.incrementAndGet());

        // Create the WardMemberRating
        WardMemberRatingDTO wardMemberRatingDTO = wardMemberRatingMapper.toDto(wardMemberRating);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardMemberRatingMockMvc
            .perform(patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(om.writeValueAsBytes(wardMemberRatingDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the WardMemberRating in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteWardMemberRating() throws Exception {
        // Initialize the database
        insertedWardMemberRating = wardMemberRatingRepository.saveAndFlush(wardMemberRating);

        long databaseSizeBeforeDelete = getRepositoryCount();

        // Delete the wardMemberRating
        restWardMemberRatingMockMvc
            .perform(delete(ENTITY_API_URL_ID, wardMemberRating.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        assertDecrementedRepositoryCount(databaseSizeBeforeDelete);
    }

    protected long getRepositoryCount() {
        return wardMemberRatingRepository.count();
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

    protected WardMemberRating getPersistedWardMemberRating(WardMemberRating wardMemberRating) {
        return wardMemberRatingRepository.findById(wardMemberRating.getId()).orElseThrow();
    }

    protected void assertPersistedWardMemberRatingToMatchAllProperties(WardMemberRating expectedWardMemberRating) {
        assertWardMemberRatingAllPropertiesEquals(expectedWardMemberRating, getPersistedWardMemberRating(expectedWardMemberRating));
    }

    protected void assertPersistedWardMemberRatingToMatchUpdatableProperties(WardMemberRating expectedWardMemberRating) {
        assertWardMemberRatingAllUpdatablePropertiesEquals(
            expectedWardMemberRating,
            getPersistedWardMemberRating(expectedWardMemberRating)
        );
    }
}
