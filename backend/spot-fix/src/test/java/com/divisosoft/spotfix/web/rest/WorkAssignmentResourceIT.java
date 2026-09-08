package com.divisosoft.spotfix.web.rest;

import static com.divisosoft.spotfix.domain.WorkAssignmentAsserts.*;
import static com.divisosoft.spotfix.web.rest.TestUtil.createUpdateProxyForBean;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.divisosoft.spotfix.IntegrationTest;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.WorkAssignment;
import com.divisosoft.spotfix.domain.WorkPlan;
import com.divisosoft.spotfix.repository.UserRepository;
import com.divisosoft.spotfix.repository.WorkAssignmentRepository;
import com.divisosoft.spotfix.service.WorkAssignmentService;
import com.divisosoft.spotfix.service.dto.WorkAssignmentDTO;
import com.divisosoft.spotfix.service.mapper.WorkAssignmentMapper;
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
 * Integration tests for the {@link WorkAssignmentResource} REST controller.
 */
@IntegrationTest
@ExtendWith(MockitoExtension.class)
@AutoConfigureMockMvc
@WithMockUser
class WorkAssignmentResourceIT {

    private static final Instant DEFAULT_ASSIGNED_DATE = Instant.ofEpochMilli(0L);
    private static final Instant UPDATED_ASSIGNED_DATE = Instant.ofEpochMilli(1788451714246L);

    private static final String DEFAULT_ROLE_DESCRIPTION = "AAAAAAAAAA";
    private static final String UPDATED_ROLE_DESCRIPTION = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/work-assignments";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    @Autowired
    private ObjectMapper om;

    @Autowired
    private WorkAssignmentRepository workAssignmentRepository;

    @Autowired
    private UserRepository userRepository;

    @Mock
    private WorkAssignmentRepository workAssignmentRepositoryMock;

    @Autowired
    private WorkAssignmentMapper workAssignmentMapper;

    @Mock
    private WorkAssignmentService workAssignmentServiceMock;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restWorkAssignmentMockMvc;

    private WorkAssignment workAssignment;

    private WorkAssignment insertedWorkAssignment;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static WorkAssignment createEntity(EntityManager em) {
        WorkAssignment workAssignment = new WorkAssignment().assignedDate(DEFAULT_ASSIGNED_DATE).roleDescription(DEFAULT_ROLE_DESCRIPTION);
        // Add required entity
        WorkPlan workPlan;
        if (TestUtil.findAll(em, WorkPlan.class).isEmpty()) {
            workPlan = WorkPlanResourceIT.createEntity(em);
            em.persist(workPlan);
            em.flush();
        } else {
            workPlan = TestUtil.findAll(em, WorkPlan.class).get(0);
        }
        workAssignment.setWorkPlan(workPlan);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        workAssignment.setMember(user);
        return workAssignment;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static WorkAssignment createUpdatedEntity(EntityManager em) {
        WorkAssignment updatedWorkAssignment = new WorkAssignment()
            .assignedDate(UPDATED_ASSIGNED_DATE)
            .roleDescription(UPDATED_ROLE_DESCRIPTION);
        // Add required entity
        WorkPlan workPlan;
        if (TestUtil.findAll(em, WorkPlan.class).isEmpty()) {
            workPlan = WorkPlanResourceIT.createUpdatedEntity(em);
            em.persist(workPlan);
            em.flush();
        } else {
            workPlan = TestUtil.findAll(em, WorkPlan.class).get(0);
        }
        updatedWorkAssignment.setWorkPlan(workPlan);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        updatedWorkAssignment.setMember(user);
        return updatedWorkAssignment;
    }

    @BeforeEach
    void initTest() {
        workAssignment = createEntity(em);
    }

    @AfterEach
    void cleanup() {
        if (insertedWorkAssignment != null) {
            workAssignmentRepository.delete(insertedWorkAssignment);
            insertedWorkAssignment = null;
        }
    }

    @Test
    @Transactional
    void createWorkAssignment() throws Exception {
        long databaseSizeBeforeCreate = getRepositoryCount();
        // Create the WorkAssignment
        WorkAssignmentDTO workAssignmentDTO = workAssignmentMapper.toDto(workAssignment);
        var returnedWorkAssignmentDTO = om.readValue(
            restWorkAssignmentMockMvc
                .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(workAssignmentDTO)))
                .andExpect(status().isCreated())
                .andReturn()
                .getResponse()
                .getContentAsString(),
            WorkAssignmentDTO.class
        );

        // Validate the WorkAssignment in the database
        assertIncrementedRepositoryCount(databaseSizeBeforeCreate);
        var returnedWorkAssignment = workAssignmentMapper.toEntity(returnedWorkAssignmentDTO);
        assertWorkAssignmentUpdatableFieldsEquals(returnedWorkAssignment, getPersistedWorkAssignment(returnedWorkAssignment));

        insertedWorkAssignment = returnedWorkAssignment;
    }

    @Test
    @Transactional
    void createWorkAssignmentWithExistingId() throws Exception {
        // Create the WorkAssignment with an existing ID
        workAssignment.setId(1L);
        WorkAssignmentDTO workAssignmentDTO = workAssignmentMapper.toDto(workAssignment);

        long databaseSizeBeforeCreate = getRepositoryCount();

        // An entity with an existing ID cannot be created, so this API call must fail
        restWorkAssignmentMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(workAssignmentDTO)))
            .andExpect(status().isBadRequest());

        // Validate the WorkAssignment in the database
        assertSameRepositoryCount(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkAssignedDateIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        workAssignment.setAssignedDate(null);

        // Create the WorkAssignment, which fails.
        WorkAssignmentDTO workAssignmentDTO = workAssignmentMapper.toDto(workAssignment);

        restWorkAssignmentMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(workAssignmentDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllWorkAssignments() throws Exception {
        // Initialize the database
        insertedWorkAssignment = workAssignmentRepository.saveAndFlush(workAssignment);

        // Get all the workAssignmentList
        restWorkAssignmentMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(workAssignment.getId().intValue())))
            .andExpect(jsonPath("$.[*].assignedDate").value(hasItem(DEFAULT_ASSIGNED_DATE.toString())))
            .andExpect(jsonPath("$.[*].roleDescription").value(hasItem(DEFAULT_ROLE_DESCRIPTION)));
    }

    @SuppressWarnings({ "unchecked" })
    void getAllWorkAssignmentsWithEagerRelationshipsIsEnabled() throws Exception {
        when(workAssignmentServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restWorkAssignmentMockMvc.perform(get(ENTITY_API_URL + "?eagerload=true")).andExpect(status().isOk());

        verify(workAssignmentServiceMock, times(1)).findAllWithEagerRelationships(any());
    }

    @SuppressWarnings({ "unchecked" })
    void getAllWorkAssignmentsWithEagerRelationshipsIsNotEnabled() throws Exception {
        when(workAssignmentServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restWorkAssignmentMockMvc.perform(get(ENTITY_API_URL + "?eagerload=false")).andExpect(status().isOk());
        verify(workAssignmentRepositoryMock, times(1)).findAll(any(Pageable.class));
    }

    @Test
    @Transactional
    void getWorkAssignment() throws Exception {
        // Initialize the database
        insertedWorkAssignment = workAssignmentRepository.saveAndFlush(workAssignment);

        // Get the workAssignment
        restWorkAssignmentMockMvc
            .perform(get(ENTITY_API_URL_ID, workAssignment.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(workAssignment.getId().intValue()))
            .andExpect(jsonPath("$.assignedDate").value(DEFAULT_ASSIGNED_DATE.toString()))
            .andExpect(jsonPath("$.roleDescription").value(DEFAULT_ROLE_DESCRIPTION));
    }

    @Test
    @Transactional
    void getNonExistingWorkAssignment() throws Exception {
        // Get the workAssignment
        restWorkAssignmentMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingWorkAssignment() throws Exception {
        // Initialize the database
        insertedWorkAssignment = workAssignmentRepository.saveAndFlush(workAssignment);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the workAssignment
        WorkAssignment updatedWorkAssignment = workAssignmentRepository.findById(workAssignment.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedWorkAssignment are not directly saved in db
        em.detach(updatedWorkAssignment);
        updatedWorkAssignment.assignedDate(UPDATED_ASSIGNED_DATE).roleDescription(UPDATED_ROLE_DESCRIPTION);
        WorkAssignmentDTO workAssignmentDTO = workAssignmentMapper.toDto(updatedWorkAssignment);

        restWorkAssignmentMockMvc
            .perform(
                put(ENTITY_API_URL_ID, workAssignmentDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(workAssignmentDTO))
            )
            .andExpect(status().isOk());

        // Validate the WorkAssignment in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPersistedWorkAssignmentToMatchAllProperties(updatedWorkAssignment);
    }

    @Test
    @Transactional
    void putNonExistingWorkAssignment() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        workAssignment.setId(longCount.incrementAndGet());

        // Create the WorkAssignment
        WorkAssignmentDTO workAssignmentDTO = workAssignmentMapper.toDto(workAssignment);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWorkAssignmentMockMvc
            .perform(
                put(ENTITY_API_URL_ID, workAssignmentDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(workAssignmentDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WorkAssignment in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchWorkAssignment() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        workAssignment.setId(longCount.incrementAndGet());

        // Create the WorkAssignment
        WorkAssignmentDTO workAssignmentDTO = workAssignmentMapper.toDto(workAssignment);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWorkAssignmentMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(workAssignmentDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WorkAssignment in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamWorkAssignment() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        workAssignment.setId(longCount.incrementAndGet());

        // Create the WorkAssignment
        WorkAssignmentDTO workAssignmentDTO = workAssignmentMapper.toDto(workAssignment);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWorkAssignmentMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(workAssignmentDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the WorkAssignment in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateWorkAssignmentWithPatch() throws Exception {
        // Initialize the database
        insertedWorkAssignment = workAssignmentRepository.saveAndFlush(workAssignment);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the workAssignment using partial update
        WorkAssignment partialUpdatedWorkAssignment = new WorkAssignment();
        partialUpdatedWorkAssignment.setId(workAssignment.getId());

        partialUpdatedWorkAssignment.roleDescription(UPDATED_ROLE_DESCRIPTION);

        restWorkAssignmentMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWorkAssignment.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWorkAssignment))
            )
            .andExpect(status().isOk());

        // Validate the WorkAssignment in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWorkAssignmentUpdatableFieldsEquals(
            createUpdateProxyForBean(partialUpdatedWorkAssignment, workAssignment),
            getPersistedWorkAssignment(workAssignment)
        );
    }

    @Test
    @Transactional
    void fullUpdateWorkAssignmentWithPatch() throws Exception {
        // Initialize the database
        insertedWorkAssignment = workAssignmentRepository.saveAndFlush(workAssignment);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the workAssignment using partial update
        WorkAssignment partialUpdatedWorkAssignment = new WorkAssignment();
        partialUpdatedWorkAssignment.setId(workAssignment.getId());

        partialUpdatedWorkAssignment.assignedDate(UPDATED_ASSIGNED_DATE).roleDescription(UPDATED_ROLE_DESCRIPTION);

        restWorkAssignmentMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWorkAssignment.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWorkAssignment))
            )
            .andExpect(status().isOk());

        // Validate the WorkAssignment in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWorkAssignmentUpdatableFieldsEquals(partialUpdatedWorkAssignment, getPersistedWorkAssignment(partialUpdatedWorkAssignment));
    }

    @Test
    @Transactional
    void patchNonExistingWorkAssignment() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        workAssignment.setId(longCount.incrementAndGet());

        // Create the WorkAssignment
        WorkAssignmentDTO workAssignmentDTO = workAssignmentMapper.toDto(workAssignment);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWorkAssignmentMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, workAssignmentDTO.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(workAssignmentDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WorkAssignment in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchWorkAssignment() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        workAssignment.setId(longCount.incrementAndGet());

        // Create the WorkAssignment
        WorkAssignmentDTO workAssignmentDTO = workAssignmentMapper.toDto(workAssignment);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWorkAssignmentMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(workAssignmentDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WorkAssignment in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamWorkAssignment() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        workAssignment.setId(longCount.incrementAndGet());

        // Create the WorkAssignment
        WorkAssignmentDTO workAssignmentDTO = workAssignmentMapper.toDto(workAssignment);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWorkAssignmentMockMvc
            .perform(patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(om.writeValueAsBytes(workAssignmentDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the WorkAssignment in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteWorkAssignment() throws Exception {
        // Initialize the database
        insertedWorkAssignment = workAssignmentRepository.saveAndFlush(workAssignment);

        long databaseSizeBeforeDelete = getRepositoryCount();

        // Delete the workAssignment
        restWorkAssignmentMockMvc
            .perform(delete(ENTITY_API_URL_ID, workAssignment.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        assertDecrementedRepositoryCount(databaseSizeBeforeDelete);
    }

    protected long getRepositoryCount() {
        return workAssignmentRepository.count();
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

    protected WorkAssignment getPersistedWorkAssignment(WorkAssignment workAssignment) {
        return workAssignmentRepository.findById(workAssignment.getId()).orElseThrow();
    }

    protected void assertPersistedWorkAssignmentToMatchAllProperties(WorkAssignment expectedWorkAssignment) {
        assertWorkAssignmentAllPropertiesEquals(expectedWorkAssignment, getPersistedWorkAssignment(expectedWorkAssignment));
    }

    protected void assertPersistedWorkAssignmentToMatchUpdatableProperties(WorkAssignment expectedWorkAssignment) {
        assertWorkAssignmentAllUpdatablePropertiesEquals(expectedWorkAssignment, getPersistedWorkAssignment(expectedWorkAssignment));
    }
}
