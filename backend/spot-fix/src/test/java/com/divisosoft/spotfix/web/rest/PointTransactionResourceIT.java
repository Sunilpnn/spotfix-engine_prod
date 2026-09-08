package com.divisosoft.spotfix.web.rest;

import static com.divisosoft.spotfix.domain.PointTransactionAsserts.*;
import static com.divisosoft.spotfix.web.rest.TestUtil.createUpdateProxyForBean;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.divisosoft.spotfix.IntegrationTest;
import com.divisosoft.spotfix.domain.PointTransaction;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.enumeration.PointReason;
import com.divisosoft.spotfix.repository.PointTransactionRepository;
import com.divisosoft.spotfix.repository.UserRepository;
import com.divisosoft.spotfix.service.PointTransactionService;
import com.divisosoft.spotfix.service.dto.PointTransactionDTO;
import com.divisosoft.spotfix.service.mapper.PointTransactionMapper;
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
 * Integration tests for the {@link PointTransactionResource} REST controller.
 */
@IntegrationTest
@ExtendWith(MockitoExtension.class)
@AutoConfigureMockMvc
@WithMockUser
class PointTransactionResourceIT {

    private static final Integer DEFAULT_POINTS = 1;
    private static final Integer UPDATED_POINTS = 2;

    private static final PointReason DEFAULT_REASON = PointReason.COMPLAINT_REGISTERED;
    private static final PointReason UPDATED_REASON = PointReason.TASK_COMMITTED;

    private static final Instant DEFAULT_EARNED_DATE = Instant.ofEpochMilli(0L);
    private static final Instant UPDATED_EARNED_DATE = Instant.ofEpochMilli(1788451714246L);

    private static final Long DEFAULT_REFERENCE_ID = 1L;
    private static final Long UPDATED_REFERENCE_ID = 2L;

    private static final String ENTITY_API_URL = "/api/point-transactions";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    @Autowired
    private ObjectMapper om;

    @Autowired
    private PointTransactionRepository pointTransactionRepository;

    @Autowired
    private UserRepository userRepository;

    @Mock
    private PointTransactionRepository pointTransactionRepositoryMock;

    @Autowired
    private PointTransactionMapper pointTransactionMapper;

    @Mock
    private PointTransactionService pointTransactionServiceMock;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restPointTransactionMockMvc;

    private PointTransaction pointTransaction;

    private PointTransaction insertedPointTransaction;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static PointTransaction createEntity(EntityManager em) {
        PointTransaction pointTransaction = new PointTransaction()
            .points(DEFAULT_POINTS)
            .reason(DEFAULT_REASON)
            .earnedDate(DEFAULT_EARNED_DATE)
            .referenceId(DEFAULT_REFERENCE_ID);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        pointTransaction.setUser(user);
        return pointTransaction;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static PointTransaction createUpdatedEntity(EntityManager em) {
        PointTransaction updatedPointTransaction = new PointTransaction()
            .points(UPDATED_POINTS)
            .reason(UPDATED_REASON)
            .earnedDate(UPDATED_EARNED_DATE)
            .referenceId(UPDATED_REFERENCE_ID);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        updatedPointTransaction.setUser(user);
        return updatedPointTransaction;
    }

    @BeforeEach
    void initTest() {
        pointTransaction = createEntity(em);
    }

    @AfterEach
    void cleanup() {
        if (insertedPointTransaction != null) {
            pointTransactionRepository.delete(insertedPointTransaction);
            insertedPointTransaction = null;
        }
    }

    @Test
    @Transactional
    void createPointTransaction() throws Exception {
        long databaseSizeBeforeCreate = getRepositoryCount();
        // Create the PointTransaction
        PointTransactionDTO pointTransactionDTO = pointTransactionMapper.toDto(pointTransaction);
        var returnedPointTransactionDTO = om.readValue(
            restPointTransactionMockMvc
                .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(pointTransactionDTO)))
                .andExpect(status().isCreated())
                .andReturn()
                .getResponse()
                .getContentAsString(),
            PointTransactionDTO.class
        );

        // Validate the PointTransaction in the database
        assertIncrementedRepositoryCount(databaseSizeBeforeCreate);
        var returnedPointTransaction = pointTransactionMapper.toEntity(returnedPointTransactionDTO);
        assertPointTransactionUpdatableFieldsEquals(returnedPointTransaction, getPersistedPointTransaction(returnedPointTransaction));

        insertedPointTransaction = returnedPointTransaction;
    }

    @Test
    @Transactional
    void createPointTransactionWithExistingId() throws Exception {
        // Create the PointTransaction with an existing ID
        pointTransaction.setId(1L);
        PointTransactionDTO pointTransactionDTO = pointTransactionMapper.toDto(pointTransaction);

        long databaseSizeBeforeCreate = getRepositoryCount();

        // An entity with an existing ID cannot be created, so this API call must fail
        restPointTransactionMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(pointTransactionDTO)))
            .andExpect(status().isBadRequest());

        // Validate the PointTransaction in the database
        assertSameRepositoryCount(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkPointsIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        pointTransaction.setPoints(null);

        // Create the PointTransaction, which fails.
        PointTransactionDTO pointTransactionDTO = pointTransactionMapper.toDto(pointTransaction);

        restPointTransactionMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(pointTransactionDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkReasonIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        pointTransaction.setReason(null);

        // Create the PointTransaction, which fails.
        PointTransactionDTO pointTransactionDTO = pointTransactionMapper.toDto(pointTransaction);

        restPointTransactionMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(pointTransactionDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkEarnedDateIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        pointTransaction.setEarnedDate(null);

        // Create the PointTransaction, which fails.
        PointTransactionDTO pointTransactionDTO = pointTransactionMapper.toDto(pointTransaction);

        restPointTransactionMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(pointTransactionDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllPointTransactions() throws Exception {
        // Initialize the database
        insertedPointTransaction = pointTransactionRepository.saveAndFlush(pointTransaction);

        // Get all the pointTransactionList
        restPointTransactionMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(pointTransaction.getId().intValue())))
            .andExpect(jsonPath("$.[*].points").value(hasItem(DEFAULT_POINTS)))
            .andExpect(jsonPath("$.[*].reason").value(hasItem(DEFAULT_REASON.toString())))
            .andExpect(jsonPath("$.[*].earnedDate").value(hasItem(DEFAULT_EARNED_DATE.toString())))
            .andExpect(jsonPath("$.[*].referenceId").value(hasItem(DEFAULT_REFERENCE_ID.intValue())));
    }

    @SuppressWarnings({ "unchecked" })
    void getAllPointTransactionsWithEagerRelationshipsIsEnabled() throws Exception {
        when(pointTransactionServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restPointTransactionMockMvc.perform(get(ENTITY_API_URL + "?eagerload=true")).andExpect(status().isOk());

        verify(pointTransactionServiceMock, times(1)).findAllWithEagerRelationships(any());
    }

    @SuppressWarnings({ "unchecked" })
    void getAllPointTransactionsWithEagerRelationshipsIsNotEnabled() throws Exception {
        when(pointTransactionServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restPointTransactionMockMvc.perform(get(ENTITY_API_URL + "?eagerload=false")).andExpect(status().isOk());
        verify(pointTransactionRepositoryMock, times(1)).findAll(any(Pageable.class));
    }

    @Test
    @Transactional
    void getPointTransaction() throws Exception {
        // Initialize the database
        insertedPointTransaction = pointTransactionRepository.saveAndFlush(pointTransaction);

        // Get the pointTransaction
        restPointTransactionMockMvc
            .perform(get(ENTITY_API_URL_ID, pointTransaction.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(pointTransaction.getId().intValue()))
            .andExpect(jsonPath("$.points").value(DEFAULT_POINTS))
            .andExpect(jsonPath("$.reason").value(DEFAULT_REASON.toString()))
            .andExpect(jsonPath("$.earnedDate").value(DEFAULT_EARNED_DATE.toString()))
            .andExpect(jsonPath("$.referenceId").value(DEFAULT_REFERENCE_ID.intValue()));
    }

    @Test
    @Transactional
    void getNonExistingPointTransaction() throws Exception {
        // Get the pointTransaction
        restPointTransactionMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingPointTransaction() throws Exception {
        // Initialize the database
        insertedPointTransaction = pointTransactionRepository.saveAndFlush(pointTransaction);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the pointTransaction
        PointTransaction updatedPointTransaction = pointTransactionRepository.findById(pointTransaction.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedPointTransaction are not directly saved in db
        em.detach(updatedPointTransaction);
        updatedPointTransaction
            .points(UPDATED_POINTS)
            .reason(UPDATED_REASON)
            .earnedDate(UPDATED_EARNED_DATE)
            .referenceId(UPDATED_REFERENCE_ID);
        PointTransactionDTO pointTransactionDTO = pointTransactionMapper.toDto(updatedPointTransaction);

        restPointTransactionMockMvc
            .perform(
                put(ENTITY_API_URL_ID, pointTransactionDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(pointTransactionDTO))
            )
            .andExpect(status().isOk());

        // Validate the PointTransaction in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPersistedPointTransactionToMatchAllProperties(updatedPointTransaction);
    }

    @Test
    @Transactional
    void putNonExistingPointTransaction() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        pointTransaction.setId(longCount.incrementAndGet());

        // Create the PointTransaction
        PointTransactionDTO pointTransactionDTO = pointTransactionMapper.toDto(pointTransaction);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restPointTransactionMockMvc
            .perform(
                put(ENTITY_API_URL_ID, pointTransactionDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(pointTransactionDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the PointTransaction in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchPointTransaction() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        pointTransaction.setId(longCount.incrementAndGet());

        // Create the PointTransaction
        PointTransactionDTO pointTransactionDTO = pointTransactionMapper.toDto(pointTransaction);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restPointTransactionMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(pointTransactionDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the PointTransaction in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamPointTransaction() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        pointTransaction.setId(longCount.incrementAndGet());

        // Create the PointTransaction
        PointTransactionDTO pointTransactionDTO = pointTransactionMapper.toDto(pointTransaction);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restPointTransactionMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(pointTransactionDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the PointTransaction in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdatePointTransactionWithPatch() throws Exception {
        // Initialize the database
        insertedPointTransaction = pointTransactionRepository.saveAndFlush(pointTransaction);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the pointTransaction using partial update
        PointTransaction partialUpdatedPointTransaction = new PointTransaction();
        partialUpdatedPointTransaction.setId(pointTransaction.getId());

        partialUpdatedPointTransaction.reason(UPDATED_REASON).referenceId(UPDATED_REFERENCE_ID);

        restPointTransactionMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedPointTransaction.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedPointTransaction))
            )
            .andExpect(status().isOk());

        // Validate the PointTransaction in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPointTransactionUpdatableFieldsEquals(
            createUpdateProxyForBean(partialUpdatedPointTransaction, pointTransaction),
            getPersistedPointTransaction(pointTransaction)
        );
    }

    @Test
    @Transactional
    void fullUpdatePointTransactionWithPatch() throws Exception {
        // Initialize the database
        insertedPointTransaction = pointTransactionRepository.saveAndFlush(pointTransaction);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the pointTransaction using partial update
        PointTransaction partialUpdatedPointTransaction = new PointTransaction();
        partialUpdatedPointTransaction.setId(pointTransaction.getId());

        partialUpdatedPointTransaction
            .points(UPDATED_POINTS)
            .reason(UPDATED_REASON)
            .earnedDate(UPDATED_EARNED_DATE)
            .referenceId(UPDATED_REFERENCE_ID);

        restPointTransactionMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedPointTransaction.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedPointTransaction))
            )
            .andExpect(status().isOk());

        // Validate the PointTransaction in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPointTransactionUpdatableFieldsEquals(
            partialUpdatedPointTransaction,
            getPersistedPointTransaction(partialUpdatedPointTransaction)
        );
    }

    @Test
    @Transactional
    void patchNonExistingPointTransaction() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        pointTransaction.setId(longCount.incrementAndGet());

        // Create the PointTransaction
        PointTransactionDTO pointTransactionDTO = pointTransactionMapper.toDto(pointTransaction);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restPointTransactionMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, pointTransactionDTO.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(pointTransactionDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the PointTransaction in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchPointTransaction() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        pointTransaction.setId(longCount.incrementAndGet());

        // Create the PointTransaction
        PointTransactionDTO pointTransactionDTO = pointTransactionMapper.toDto(pointTransaction);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restPointTransactionMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(pointTransactionDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the PointTransaction in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamPointTransaction() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        pointTransaction.setId(longCount.incrementAndGet());

        // Create the PointTransaction
        PointTransactionDTO pointTransactionDTO = pointTransactionMapper.toDto(pointTransaction);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restPointTransactionMockMvc
            .perform(patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(om.writeValueAsBytes(pointTransactionDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the PointTransaction in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deletePointTransaction() throws Exception {
        // Initialize the database
        insertedPointTransaction = pointTransactionRepository.saveAndFlush(pointTransaction);

        long databaseSizeBeforeDelete = getRepositoryCount();

        // Delete the pointTransaction
        restPointTransactionMockMvc
            .perform(delete(ENTITY_API_URL_ID, pointTransaction.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        assertDecrementedRepositoryCount(databaseSizeBeforeDelete);
    }

    protected long getRepositoryCount() {
        return pointTransactionRepository.count();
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

    protected PointTransaction getPersistedPointTransaction(PointTransaction pointTransaction) {
        return pointTransactionRepository.findById(pointTransaction.getId()).orElseThrow();
    }

    protected void assertPersistedPointTransactionToMatchAllProperties(PointTransaction expectedPointTransaction) {
        assertPointTransactionAllPropertiesEquals(expectedPointTransaction, getPersistedPointTransaction(expectedPointTransaction));
    }

    protected void assertPersistedPointTransactionToMatchUpdatableProperties(PointTransaction expectedPointTransaction) {
        assertPointTransactionAllUpdatablePropertiesEquals(
            expectedPointTransaction,
            getPersistedPointTransaction(expectedPointTransaction)
        );
    }
}
