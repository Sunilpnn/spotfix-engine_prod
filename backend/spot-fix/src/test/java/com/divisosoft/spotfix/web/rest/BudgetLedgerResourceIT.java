package com.divisosoft.spotfix.web.rest;

import static com.divisosoft.spotfix.domain.BudgetLedgerAsserts.*;
import static com.divisosoft.spotfix.web.rest.TestUtil.createUpdateProxyForBean;
import static com.divisosoft.spotfix.web.rest.TestUtil.sameNumber;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.divisosoft.spotfix.IntegrationTest;
import com.divisosoft.spotfix.domain.BudgetLedger;
import com.divisosoft.spotfix.domain.WorkPlan;
import com.divisosoft.spotfix.domain.enumeration.FundSource;
import com.divisosoft.spotfix.repository.BudgetLedgerRepository;
import com.divisosoft.spotfix.service.dto.BudgetLedgerDTO;
import com.divisosoft.spotfix.service.mapper.BudgetLedgerMapper;
import jakarta.persistence.EntityManager;
import java.math.BigDecimal;
import java.time.Instant;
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
 * Integration tests for the {@link BudgetLedgerResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class BudgetLedgerResourceIT {

    private static final FundSource DEFAULT_FUND_SOURCE = FundSource.PANCHAYAT_OWN_FUND;
    private static final FundSource UPDATED_FUND_SOURCE = FundSource.STATE_PLAN_FUND;

    private static final String DEFAULT_SANCTION_ORDER_NUMBER = "AAAAAAAAAA";
    private static final String UPDATED_SANCTION_ORDER_NUMBER = "BBBBBBBBBB";

    private static final BigDecimal DEFAULT_ALLOCATED_AMOUNT = new BigDecimal(0);
    private static final BigDecimal UPDATED_ALLOCATED_AMOUNT = new BigDecimal(1);
    private static final BigDecimal SMALLER_ALLOCATED_AMOUNT = new BigDecimal(0 - 1);

    private static final BigDecimal DEFAULT_DISBURSED_AMOUNT = new BigDecimal(0);
    private static final BigDecimal UPDATED_DISBURSED_AMOUNT = new BigDecimal(1);
    private static final BigDecimal SMALLER_DISBURSED_AMOUNT = new BigDecimal(0 - 1);

    private static final Instant DEFAULT_TRANSACTION_DATE = Instant.ofEpochMilli(0L);
    private static final Instant UPDATED_TRANSACTION_DATE = Instant.ofEpochMilli(1788451714246L);

    private static final String DEFAULT_CONTRACTOR_NAME = "AAAAAAAAAA";
    private static final String UPDATED_CONTRACTOR_NAME = "BBBBBBBBBB";

    private static final String DEFAULT_CONTRACTOR_PAN_OR_GSTIN = "AAAAAAAAAA";
    private static final String UPDATED_CONTRACTOR_PAN_OR_GSTIN = "BBBBBBBBBB";

    private static final String DEFAULT_INVOICE_URL = "AAAAAAAAAA";
    private static final String UPDATED_INVOICE_URL = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/budget-ledgers";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    @Autowired
    private ObjectMapper om;

    @Autowired
    private BudgetLedgerRepository budgetLedgerRepository;

    @Autowired
    private BudgetLedgerMapper budgetLedgerMapper;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restBudgetLedgerMockMvc;

    private BudgetLedger budgetLedger;

    private BudgetLedger insertedBudgetLedger;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static BudgetLedger createEntity(EntityManager em) {
        BudgetLedger budgetLedger = new BudgetLedger()
            .fundSource(DEFAULT_FUND_SOURCE)
            .sanctionOrderNumber(DEFAULT_SANCTION_ORDER_NUMBER)
            .allocatedAmount(DEFAULT_ALLOCATED_AMOUNT)
            .disbursedAmount(DEFAULT_DISBURSED_AMOUNT)
            .transactionDate(DEFAULT_TRANSACTION_DATE)
            .contractorName(DEFAULT_CONTRACTOR_NAME)
            .contractorPanOrGstin(DEFAULT_CONTRACTOR_PAN_OR_GSTIN)
            .invoiceUrl(DEFAULT_INVOICE_URL);
        // Add required entity
        WorkPlan workPlan;
        if (TestUtil.findAll(em, WorkPlan.class).isEmpty()) {
            workPlan = WorkPlanResourceIT.createEntity(em);
            em.persist(workPlan);
            em.flush();
        } else {
            workPlan = TestUtil.findAll(em, WorkPlan.class).get(0);
        }
        budgetLedger.setWorkPlan(workPlan);
        return budgetLedger;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static BudgetLedger createUpdatedEntity(EntityManager em) {
        BudgetLedger updatedBudgetLedger = new BudgetLedger()
            .fundSource(UPDATED_FUND_SOURCE)
            .sanctionOrderNumber(UPDATED_SANCTION_ORDER_NUMBER)
            .allocatedAmount(UPDATED_ALLOCATED_AMOUNT)
            .disbursedAmount(UPDATED_DISBURSED_AMOUNT)
            .transactionDate(UPDATED_TRANSACTION_DATE)
            .contractorName(UPDATED_CONTRACTOR_NAME)
            .contractorPanOrGstin(UPDATED_CONTRACTOR_PAN_OR_GSTIN)
            .invoiceUrl(UPDATED_INVOICE_URL);
        // Add required entity
        WorkPlan workPlan;
        if (TestUtil.findAll(em, WorkPlan.class).isEmpty()) {
            workPlan = WorkPlanResourceIT.createUpdatedEntity(em);
            em.persist(workPlan);
            em.flush();
        } else {
            workPlan = TestUtil.findAll(em, WorkPlan.class).get(0);
        }
        updatedBudgetLedger.setWorkPlan(workPlan);
        return updatedBudgetLedger;
    }

    @BeforeEach
    void initTest() {
        budgetLedger = createEntity(em);
    }

    @AfterEach
    void cleanup() {
        if (insertedBudgetLedger != null) {
            budgetLedgerRepository.delete(insertedBudgetLedger);
            insertedBudgetLedger = null;
        }
    }

    @Test
    @Transactional
    void createBudgetLedger() throws Exception {
        long databaseSizeBeforeCreate = getRepositoryCount();
        // Create the BudgetLedger
        BudgetLedgerDTO budgetLedgerDTO = budgetLedgerMapper.toDto(budgetLedger);
        var returnedBudgetLedgerDTO = om.readValue(
            restBudgetLedgerMockMvc
                .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(budgetLedgerDTO)))
                .andExpect(status().isCreated())
                .andReturn()
                .getResponse()
                .getContentAsString(),
            BudgetLedgerDTO.class
        );

        // Validate the BudgetLedger in the database
        assertIncrementedRepositoryCount(databaseSizeBeforeCreate);
        var returnedBudgetLedger = budgetLedgerMapper.toEntity(returnedBudgetLedgerDTO);
        assertBudgetLedgerUpdatableFieldsEquals(returnedBudgetLedger, getPersistedBudgetLedger(returnedBudgetLedger));

        insertedBudgetLedger = returnedBudgetLedger;
    }

    @Test
    @Transactional
    void createBudgetLedgerWithExistingId() throws Exception {
        // Create the BudgetLedger with an existing ID
        budgetLedger.setId(1L);
        BudgetLedgerDTO budgetLedgerDTO = budgetLedgerMapper.toDto(budgetLedger);

        long databaseSizeBeforeCreate = getRepositoryCount();

        // An entity with an existing ID cannot be created, so this API call must fail
        restBudgetLedgerMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(budgetLedgerDTO)))
            .andExpect(status().isBadRequest());

        // Validate the BudgetLedger in the database
        assertSameRepositoryCount(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkFundSourceIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        budgetLedger.setFundSource(null);

        // Create the BudgetLedger, which fails.
        BudgetLedgerDTO budgetLedgerDTO = budgetLedgerMapper.toDto(budgetLedger);

        restBudgetLedgerMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(budgetLedgerDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkSanctionOrderNumberIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        budgetLedger.setSanctionOrderNumber(null);

        // Create the BudgetLedger, which fails.
        BudgetLedgerDTO budgetLedgerDTO = budgetLedgerMapper.toDto(budgetLedger);

        restBudgetLedgerMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(budgetLedgerDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkAllocatedAmountIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        budgetLedger.setAllocatedAmount(null);

        // Create the BudgetLedger, which fails.
        BudgetLedgerDTO budgetLedgerDTO = budgetLedgerMapper.toDto(budgetLedger);

        restBudgetLedgerMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(budgetLedgerDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkTransactionDateIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        budgetLedger.setTransactionDate(null);

        // Create the BudgetLedger, which fails.
        BudgetLedgerDTO budgetLedgerDTO = budgetLedgerMapper.toDto(budgetLedger);

        restBudgetLedgerMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(budgetLedgerDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllBudgetLedgers() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList
        restBudgetLedgerMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(budgetLedger.getId().intValue())))
            .andExpect(jsonPath("$.[*].fundSource").value(hasItem(DEFAULT_FUND_SOURCE.toString())))
            .andExpect(jsonPath("$.[*].sanctionOrderNumber").value(hasItem(DEFAULT_SANCTION_ORDER_NUMBER)))
            .andExpect(jsonPath("$.[*].allocatedAmount").value(hasItem(sameNumber(DEFAULT_ALLOCATED_AMOUNT))))
            .andExpect(jsonPath("$.[*].disbursedAmount").value(hasItem(sameNumber(DEFAULT_DISBURSED_AMOUNT))))
            .andExpect(jsonPath("$.[*].transactionDate").value(hasItem(DEFAULT_TRANSACTION_DATE.toString())))
            .andExpect(jsonPath("$.[*].contractorName").value(hasItem(DEFAULT_CONTRACTOR_NAME)))
            .andExpect(jsonPath("$.[*].contractorPanOrGstin").value(hasItem(DEFAULT_CONTRACTOR_PAN_OR_GSTIN)))
            .andExpect(jsonPath("$.[*].invoiceUrl").value(hasItem(DEFAULT_INVOICE_URL)));
    }

    @Test
    @Transactional
    void getBudgetLedger() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get the budgetLedger
        restBudgetLedgerMockMvc
            .perform(get(ENTITY_API_URL_ID, budgetLedger.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(budgetLedger.getId().intValue()))
            .andExpect(jsonPath("$.fundSource").value(DEFAULT_FUND_SOURCE.toString()))
            .andExpect(jsonPath("$.sanctionOrderNumber").value(DEFAULT_SANCTION_ORDER_NUMBER))
            .andExpect(jsonPath("$.allocatedAmount").value(sameNumber(DEFAULT_ALLOCATED_AMOUNT)))
            .andExpect(jsonPath("$.disbursedAmount").value(sameNumber(DEFAULT_DISBURSED_AMOUNT)))
            .andExpect(jsonPath("$.transactionDate").value(DEFAULT_TRANSACTION_DATE.toString()))
            .andExpect(jsonPath("$.contractorName").value(DEFAULT_CONTRACTOR_NAME))
            .andExpect(jsonPath("$.contractorPanOrGstin").value(DEFAULT_CONTRACTOR_PAN_OR_GSTIN))
            .andExpect(jsonPath("$.invoiceUrl").value(DEFAULT_INVOICE_URL));
    }

    @Test
    @Transactional
    void getBudgetLedgersByIdFiltering() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        Long id = budgetLedger.getId();

        defaultBudgetLedgerFiltering("id.equals=" + id, "id.notEquals=" + id);

        defaultBudgetLedgerFiltering("id.greaterThanOrEqual=" + id, "id.greaterThan=" + id);

        defaultBudgetLedgerFiltering("id.lessThanOrEqual=" + id, "id.lessThan=" + id);
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByFundSourceIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where fundSource equals to
        defaultBudgetLedgerFiltering("fundSource.equals=" + DEFAULT_FUND_SOURCE, "fundSource.equals=" + UPDATED_FUND_SOURCE);
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByFundSourceIsInShouldWork() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where fundSource in
        defaultBudgetLedgerFiltering(
            "fundSource.in=" + DEFAULT_FUND_SOURCE + "," + UPDATED_FUND_SOURCE,
            "fundSource.in=" + UPDATED_FUND_SOURCE
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByFundSourceIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where fundSource is not null
        defaultBudgetLedgerFiltering("fundSource.specified=true", "fundSource.specified=false");
    }

    @Test
    @Transactional
    void getAllBudgetLedgersBySanctionOrderNumberIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where sanctionOrderNumber equals to
        defaultBudgetLedgerFiltering(
            "sanctionOrderNumber.equals=" + DEFAULT_SANCTION_ORDER_NUMBER,
            "sanctionOrderNumber.equals=" + UPDATED_SANCTION_ORDER_NUMBER
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersBySanctionOrderNumberIsInShouldWork() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where sanctionOrderNumber in
        defaultBudgetLedgerFiltering(
            "sanctionOrderNumber.in=" + DEFAULT_SANCTION_ORDER_NUMBER + "," + UPDATED_SANCTION_ORDER_NUMBER,
            "sanctionOrderNumber.in=" + UPDATED_SANCTION_ORDER_NUMBER
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersBySanctionOrderNumberIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where sanctionOrderNumber is not null
        defaultBudgetLedgerFiltering("sanctionOrderNumber.specified=true", "sanctionOrderNumber.specified=false");
    }

    @Test
    @Transactional
    void getAllBudgetLedgersBySanctionOrderNumberContainsSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where sanctionOrderNumber contains
        defaultBudgetLedgerFiltering(
            "sanctionOrderNumber.contains=" + DEFAULT_SANCTION_ORDER_NUMBER,
            "sanctionOrderNumber.contains=" + UPDATED_SANCTION_ORDER_NUMBER
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersBySanctionOrderNumberNotContainsSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where sanctionOrderNumber does not contain
        defaultBudgetLedgerFiltering(
            "sanctionOrderNumber.doesNotContain=" + UPDATED_SANCTION_ORDER_NUMBER,
            "sanctionOrderNumber.doesNotContain=" + DEFAULT_SANCTION_ORDER_NUMBER
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByAllocatedAmountIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where allocatedAmount equals to
        defaultBudgetLedgerFiltering(
            "allocatedAmount.equals=" + DEFAULT_ALLOCATED_AMOUNT,
            "allocatedAmount.equals=" + UPDATED_ALLOCATED_AMOUNT
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByAllocatedAmountIsInShouldWork() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where allocatedAmount in
        defaultBudgetLedgerFiltering(
            "allocatedAmount.in=" + DEFAULT_ALLOCATED_AMOUNT + "," + UPDATED_ALLOCATED_AMOUNT,
            "allocatedAmount.in=" + UPDATED_ALLOCATED_AMOUNT
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByAllocatedAmountIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where allocatedAmount is not null
        defaultBudgetLedgerFiltering("allocatedAmount.specified=true", "allocatedAmount.specified=false");
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByAllocatedAmountIsGreaterThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where allocatedAmount is greater than or equal to
        defaultBudgetLedgerFiltering(
            "allocatedAmount.greaterThanOrEqual=" + DEFAULT_ALLOCATED_AMOUNT,
            "allocatedAmount.greaterThanOrEqual=" + UPDATED_ALLOCATED_AMOUNT
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByAllocatedAmountIsLessThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where allocatedAmount is less than or equal to
        defaultBudgetLedgerFiltering(
            "allocatedAmount.lessThanOrEqual=" + DEFAULT_ALLOCATED_AMOUNT,
            "allocatedAmount.lessThanOrEqual=" + SMALLER_ALLOCATED_AMOUNT
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByAllocatedAmountIsLessThanSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where allocatedAmount is less than
        defaultBudgetLedgerFiltering(
            "allocatedAmount.lessThan=" + UPDATED_ALLOCATED_AMOUNT,
            "allocatedAmount.lessThan=" + DEFAULT_ALLOCATED_AMOUNT
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByAllocatedAmountIsGreaterThanSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where allocatedAmount is greater than
        defaultBudgetLedgerFiltering(
            "allocatedAmount.greaterThan=" + SMALLER_ALLOCATED_AMOUNT,
            "allocatedAmount.greaterThan=" + DEFAULT_ALLOCATED_AMOUNT
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByDisbursedAmountIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where disbursedAmount equals to
        defaultBudgetLedgerFiltering(
            "disbursedAmount.equals=" + DEFAULT_DISBURSED_AMOUNT,
            "disbursedAmount.equals=" + UPDATED_DISBURSED_AMOUNT
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByDisbursedAmountIsInShouldWork() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where disbursedAmount in
        defaultBudgetLedgerFiltering(
            "disbursedAmount.in=" + DEFAULT_DISBURSED_AMOUNT + "," + UPDATED_DISBURSED_AMOUNT,
            "disbursedAmount.in=" + UPDATED_DISBURSED_AMOUNT
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByDisbursedAmountIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where disbursedAmount is not null
        defaultBudgetLedgerFiltering("disbursedAmount.specified=true", "disbursedAmount.specified=false");
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByDisbursedAmountIsGreaterThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where disbursedAmount is greater than or equal to
        defaultBudgetLedgerFiltering(
            "disbursedAmount.greaterThanOrEqual=" + DEFAULT_DISBURSED_AMOUNT,
            "disbursedAmount.greaterThanOrEqual=" + UPDATED_DISBURSED_AMOUNT
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByDisbursedAmountIsLessThanOrEqualToSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where disbursedAmount is less than or equal to
        defaultBudgetLedgerFiltering(
            "disbursedAmount.lessThanOrEqual=" + DEFAULT_DISBURSED_AMOUNT,
            "disbursedAmount.lessThanOrEqual=" + SMALLER_DISBURSED_AMOUNT
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByDisbursedAmountIsLessThanSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where disbursedAmount is less than
        defaultBudgetLedgerFiltering(
            "disbursedAmount.lessThan=" + UPDATED_DISBURSED_AMOUNT,
            "disbursedAmount.lessThan=" + DEFAULT_DISBURSED_AMOUNT
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByDisbursedAmountIsGreaterThanSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where disbursedAmount is greater than
        defaultBudgetLedgerFiltering(
            "disbursedAmount.greaterThan=" + SMALLER_DISBURSED_AMOUNT,
            "disbursedAmount.greaterThan=" + DEFAULT_DISBURSED_AMOUNT
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByTransactionDateIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where transactionDate equals to
        defaultBudgetLedgerFiltering(
            "transactionDate.equals=" + DEFAULT_TRANSACTION_DATE,
            "transactionDate.equals=" + UPDATED_TRANSACTION_DATE
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByTransactionDateIsInShouldWork() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where transactionDate in
        defaultBudgetLedgerFiltering(
            "transactionDate.in=" + DEFAULT_TRANSACTION_DATE + "," + UPDATED_TRANSACTION_DATE,
            "transactionDate.in=" + UPDATED_TRANSACTION_DATE
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByTransactionDateIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where transactionDate is not null
        defaultBudgetLedgerFiltering("transactionDate.specified=true", "transactionDate.specified=false");
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByContractorNameIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where contractorName equals to
        defaultBudgetLedgerFiltering(
            "contractorName.equals=" + DEFAULT_CONTRACTOR_NAME,
            "contractorName.equals=" + UPDATED_CONTRACTOR_NAME
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByContractorNameIsInShouldWork() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where contractorName in
        defaultBudgetLedgerFiltering(
            "contractorName.in=" + DEFAULT_CONTRACTOR_NAME + "," + UPDATED_CONTRACTOR_NAME,
            "contractorName.in=" + UPDATED_CONTRACTOR_NAME
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByContractorNameIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where contractorName is not null
        defaultBudgetLedgerFiltering("contractorName.specified=true", "contractorName.specified=false");
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByContractorNameContainsSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where contractorName contains
        defaultBudgetLedgerFiltering(
            "contractorName.contains=" + DEFAULT_CONTRACTOR_NAME,
            "contractorName.contains=" + UPDATED_CONTRACTOR_NAME
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByContractorNameNotContainsSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where contractorName does not contain
        defaultBudgetLedgerFiltering(
            "contractorName.doesNotContain=" + UPDATED_CONTRACTOR_NAME,
            "contractorName.doesNotContain=" + DEFAULT_CONTRACTOR_NAME
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByContractorPanOrGstinIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where contractorPanOrGstin equals to
        defaultBudgetLedgerFiltering(
            "contractorPanOrGstin.equals=" + DEFAULT_CONTRACTOR_PAN_OR_GSTIN,
            "contractorPanOrGstin.equals=" + UPDATED_CONTRACTOR_PAN_OR_GSTIN
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByContractorPanOrGstinIsInShouldWork() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where contractorPanOrGstin in
        defaultBudgetLedgerFiltering(
            "contractorPanOrGstin.in=" + DEFAULT_CONTRACTOR_PAN_OR_GSTIN + "," + UPDATED_CONTRACTOR_PAN_OR_GSTIN,
            "contractorPanOrGstin.in=" + UPDATED_CONTRACTOR_PAN_OR_GSTIN
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByContractorPanOrGstinIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where contractorPanOrGstin is not null
        defaultBudgetLedgerFiltering("contractorPanOrGstin.specified=true", "contractorPanOrGstin.specified=false");
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByContractorPanOrGstinContainsSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where contractorPanOrGstin contains
        defaultBudgetLedgerFiltering(
            "contractorPanOrGstin.contains=" + DEFAULT_CONTRACTOR_PAN_OR_GSTIN,
            "contractorPanOrGstin.contains=" + UPDATED_CONTRACTOR_PAN_OR_GSTIN
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByContractorPanOrGstinNotContainsSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where contractorPanOrGstin does not contain
        defaultBudgetLedgerFiltering(
            "contractorPanOrGstin.doesNotContain=" + UPDATED_CONTRACTOR_PAN_OR_GSTIN,
            "contractorPanOrGstin.doesNotContain=" + DEFAULT_CONTRACTOR_PAN_OR_GSTIN
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByInvoiceUrlIsEqualToSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where invoiceUrl equals to
        defaultBudgetLedgerFiltering("invoiceUrl.equals=" + DEFAULT_INVOICE_URL, "invoiceUrl.equals=" + UPDATED_INVOICE_URL);
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByInvoiceUrlIsInShouldWork() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where invoiceUrl in
        defaultBudgetLedgerFiltering(
            "invoiceUrl.in=" + DEFAULT_INVOICE_URL + "," + UPDATED_INVOICE_URL,
            "invoiceUrl.in=" + UPDATED_INVOICE_URL
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByInvoiceUrlIsNullOrNotNull() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where invoiceUrl is not null
        defaultBudgetLedgerFiltering("invoiceUrl.specified=true", "invoiceUrl.specified=false");
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByInvoiceUrlContainsSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where invoiceUrl contains
        defaultBudgetLedgerFiltering("invoiceUrl.contains=" + DEFAULT_INVOICE_URL, "invoiceUrl.contains=" + UPDATED_INVOICE_URL);
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByInvoiceUrlNotContainsSomething() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        // Get all the budgetLedgerList where invoiceUrl does not contain
        defaultBudgetLedgerFiltering(
            "invoiceUrl.doesNotContain=" + UPDATED_INVOICE_URL,
            "invoiceUrl.doesNotContain=" + DEFAULT_INVOICE_URL
        );
    }

    @Test
    @Transactional
    void getAllBudgetLedgersByWorkPlanIsEqualToSomething() throws Exception {
        WorkPlan workPlan;
        if (TestUtil.findAll(em, WorkPlan.class).isEmpty()) {
            budgetLedgerRepository.saveAndFlush(budgetLedger);
            workPlan = WorkPlanResourceIT.createEntity(em);
        } else {
            workPlan = TestUtil.findAll(em, WorkPlan.class).get(0);
        }
        em.persist(workPlan);
        em.flush();
        budgetLedger.setWorkPlan(workPlan);
        budgetLedgerRepository.saveAndFlush(budgetLedger);
        Long workPlanId = workPlan.getId();
        // Get all the budgetLedgerList where workPlan equals to workPlanId
        defaultBudgetLedgerShouldBeFound("workPlanId.equals=" + workPlanId);

        // Get all the budgetLedgerList where workPlan equals to (workPlanId + 1)
        defaultBudgetLedgerShouldNotBeFound("workPlanId.equals=" + (workPlanId + 1));
    }

    private void defaultBudgetLedgerFiltering(String shouldBeFound, String shouldNotBeFound) throws Exception {
        defaultBudgetLedgerShouldBeFound(shouldBeFound);
        defaultBudgetLedgerShouldNotBeFound(shouldNotBeFound);
    }

    /**
     * Executes the search, and checks that the default entity is returned.
     */
    private void defaultBudgetLedgerShouldBeFound(String filter) throws Exception {
        restBudgetLedgerMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(budgetLedger.getId().intValue())))
            .andExpect(jsonPath("$.[*].fundSource").value(hasItem(DEFAULT_FUND_SOURCE.toString())))
            .andExpect(jsonPath("$.[*].sanctionOrderNumber").value(hasItem(DEFAULT_SANCTION_ORDER_NUMBER)))
            .andExpect(jsonPath("$.[*].allocatedAmount").value(hasItem(sameNumber(DEFAULT_ALLOCATED_AMOUNT))))
            .andExpect(jsonPath("$.[*].disbursedAmount").value(hasItem(sameNumber(DEFAULT_DISBURSED_AMOUNT))))
            .andExpect(jsonPath("$.[*].transactionDate").value(hasItem(DEFAULT_TRANSACTION_DATE.toString())))
            .andExpect(jsonPath("$.[*].contractorName").value(hasItem(DEFAULT_CONTRACTOR_NAME)))
            .andExpect(jsonPath("$.[*].contractorPanOrGstin").value(hasItem(DEFAULT_CONTRACTOR_PAN_OR_GSTIN)))
            .andExpect(jsonPath("$.[*].invoiceUrl").value(hasItem(DEFAULT_INVOICE_URL)));

        // Check, that the count call also returns 1
        restBudgetLedgerMockMvc
            .perform(get(ENTITY_API_URL + "/count?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(content().string("1"));
    }

    /**
     * Executes the search, and checks that the default entity is not returned.
     */
    private void defaultBudgetLedgerShouldNotBeFound(String filter) throws Exception {
        restBudgetLedgerMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$").isArray())
            .andExpect(jsonPath("$").isEmpty());

        // Check, that the count call also returns 0
        restBudgetLedgerMockMvc
            .perform(get(ENTITY_API_URL + "/count?sort=id,desc&" + filter))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(content().string("0"));
    }

    @Test
    @Transactional
    void getNonExistingBudgetLedger() throws Exception {
        // Get the budgetLedger
        restBudgetLedgerMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingBudgetLedger() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the budgetLedger
        BudgetLedger updatedBudgetLedger = budgetLedgerRepository.findById(budgetLedger.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedBudgetLedger are not directly saved in db
        em.detach(updatedBudgetLedger);
        updatedBudgetLedger
            .fundSource(UPDATED_FUND_SOURCE)
            .sanctionOrderNumber(UPDATED_SANCTION_ORDER_NUMBER)
            .allocatedAmount(UPDATED_ALLOCATED_AMOUNT)
            .disbursedAmount(UPDATED_DISBURSED_AMOUNT)
            .transactionDate(UPDATED_TRANSACTION_DATE)
            .contractorName(UPDATED_CONTRACTOR_NAME)
            .contractorPanOrGstin(UPDATED_CONTRACTOR_PAN_OR_GSTIN)
            .invoiceUrl(UPDATED_INVOICE_URL);
        BudgetLedgerDTO budgetLedgerDTO = budgetLedgerMapper.toDto(updatedBudgetLedger);

        restBudgetLedgerMockMvc
            .perform(
                put(ENTITY_API_URL_ID, budgetLedgerDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(budgetLedgerDTO))
            )
            .andExpect(status().isOk());

        // Validate the BudgetLedger in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPersistedBudgetLedgerToMatchAllProperties(updatedBudgetLedger);
    }

    @Test
    @Transactional
    void putNonExistingBudgetLedger() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        budgetLedger.setId(longCount.incrementAndGet());

        // Create the BudgetLedger
        BudgetLedgerDTO budgetLedgerDTO = budgetLedgerMapper.toDto(budgetLedger);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restBudgetLedgerMockMvc
            .perform(
                put(ENTITY_API_URL_ID, budgetLedgerDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(budgetLedgerDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the BudgetLedger in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchBudgetLedger() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        budgetLedger.setId(longCount.incrementAndGet());

        // Create the BudgetLedger
        BudgetLedgerDTO budgetLedgerDTO = budgetLedgerMapper.toDto(budgetLedger);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restBudgetLedgerMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(budgetLedgerDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the BudgetLedger in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamBudgetLedger() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        budgetLedger.setId(longCount.incrementAndGet());

        // Create the BudgetLedger
        BudgetLedgerDTO budgetLedgerDTO = budgetLedgerMapper.toDto(budgetLedger);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restBudgetLedgerMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(budgetLedgerDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the BudgetLedger in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateBudgetLedgerWithPatch() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the budgetLedger using partial update
        BudgetLedger partialUpdatedBudgetLedger = new BudgetLedger();
        partialUpdatedBudgetLedger.setId(budgetLedger.getId());

        partialUpdatedBudgetLedger
            .fundSource(UPDATED_FUND_SOURCE)
            .sanctionOrderNumber(UPDATED_SANCTION_ORDER_NUMBER)
            .disbursedAmount(UPDATED_DISBURSED_AMOUNT)
            .transactionDate(UPDATED_TRANSACTION_DATE)
            .contractorName(UPDATED_CONTRACTOR_NAME)
            .invoiceUrl(UPDATED_INVOICE_URL);

        restBudgetLedgerMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedBudgetLedger.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedBudgetLedger))
            )
            .andExpect(status().isOk());

        // Validate the BudgetLedger in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertBudgetLedgerUpdatableFieldsEquals(
            createUpdateProxyForBean(partialUpdatedBudgetLedger, budgetLedger),
            getPersistedBudgetLedger(budgetLedger)
        );
    }

    @Test
    @Transactional
    void fullUpdateBudgetLedgerWithPatch() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the budgetLedger using partial update
        BudgetLedger partialUpdatedBudgetLedger = new BudgetLedger();
        partialUpdatedBudgetLedger.setId(budgetLedger.getId());

        partialUpdatedBudgetLedger
            .fundSource(UPDATED_FUND_SOURCE)
            .sanctionOrderNumber(UPDATED_SANCTION_ORDER_NUMBER)
            .allocatedAmount(UPDATED_ALLOCATED_AMOUNT)
            .disbursedAmount(UPDATED_DISBURSED_AMOUNT)
            .transactionDate(UPDATED_TRANSACTION_DATE)
            .contractorName(UPDATED_CONTRACTOR_NAME)
            .contractorPanOrGstin(UPDATED_CONTRACTOR_PAN_OR_GSTIN)
            .invoiceUrl(UPDATED_INVOICE_URL);

        restBudgetLedgerMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedBudgetLedger.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedBudgetLedger))
            )
            .andExpect(status().isOk());

        // Validate the BudgetLedger in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertBudgetLedgerUpdatableFieldsEquals(partialUpdatedBudgetLedger, getPersistedBudgetLedger(partialUpdatedBudgetLedger));
    }

    @Test
    @Transactional
    void patchNonExistingBudgetLedger() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        budgetLedger.setId(longCount.incrementAndGet());

        // Create the BudgetLedger
        BudgetLedgerDTO budgetLedgerDTO = budgetLedgerMapper.toDto(budgetLedger);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restBudgetLedgerMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, budgetLedgerDTO.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(budgetLedgerDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the BudgetLedger in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchBudgetLedger() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        budgetLedger.setId(longCount.incrementAndGet());

        // Create the BudgetLedger
        BudgetLedgerDTO budgetLedgerDTO = budgetLedgerMapper.toDto(budgetLedger);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restBudgetLedgerMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(budgetLedgerDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the BudgetLedger in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamBudgetLedger() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        budgetLedger.setId(longCount.incrementAndGet());

        // Create the BudgetLedger
        BudgetLedgerDTO budgetLedgerDTO = budgetLedgerMapper.toDto(budgetLedger);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restBudgetLedgerMockMvc
            .perform(patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(om.writeValueAsBytes(budgetLedgerDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the BudgetLedger in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteBudgetLedger() throws Exception {
        // Initialize the database
        insertedBudgetLedger = budgetLedgerRepository.saveAndFlush(budgetLedger);

        long databaseSizeBeforeDelete = getRepositoryCount();

        // Delete the budgetLedger
        restBudgetLedgerMockMvc
            .perform(delete(ENTITY_API_URL_ID, budgetLedger.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        assertDecrementedRepositoryCount(databaseSizeBeforeDelete);
    }

    protected long getRepositoryCount() {
        return budgetLedgerRepository.count();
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

    protected BudgetLedger getPersistedBudgetLedger(BudgetLedger budgetLedger) {
        return budgetLedgerRepository.findById(budgetLedger.getId()).orElseThrow();
    }

    protected void assertPersistedBudgetLedgerToMatchAllProperties(BudgetLedger expectedBudgetLedger) {
        assertBudgetLedgerAllPropertiesEquals(expectedBudgetLedger, getPersistedBudgetLedger(expectedBudgetLedger));
    }

    protected void assertPersistedBudgetLedgerToMatchUpdatableProperties(BudgetLedger expectedBudgetLedger) {
        assertBudgetLedgerAllUpdatablePropertiesEquals(expectedBudgetLedger, getPersistedBudgetLedger(expectedBudgetLedger));
    }
}
