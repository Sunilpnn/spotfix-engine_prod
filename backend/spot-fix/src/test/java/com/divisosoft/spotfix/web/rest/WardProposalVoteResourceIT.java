package com.divisosoft.spotfix.web.rest;

import static com.divisosoft.spotfix.domain.WardProposalVoteAsserts.*;
import static com.divisosoft.spotfix.web.rest.TestUtil.createUpdateProxyForBean;
import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.divisosoft.spotfix.IntegrationTest;
import com.divisosoft.spotfix.domain.User;
import com.divisosoft.spotfix.domain.WardProposal;
import com.divisosoft.spotfix.domain.WardProposalVote;
import com.divisosoft.spotfix.domain.enumeration.VoteType;
import com.divisosoft.spotfix.repository.UserRepository;
import com.divisosoft.spotfix.repository.WardProposalVoteRepository;
import com.divisosoft.spotfix.service.WardProposalVoteService;
import com.divisosoft.spotfix.service.dto.WardProposalVoteDTO;
import com.divisosoft.spotfix.service.mapper.WardProposalVoteMapper;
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
 * Integration tests for the {@link WardProposalVoteResource} REST controller.
 */
@IntegrationTest
@ExtendWith(MockitoExtension.class)
@AutoConfigureMockMvc
@WithMockUser
class WardProposalVoteResourceIT {

    private static final VoteType DEFAULT_VOTE_TYPE = VoteType.UPVOTE;
    private static final VoteType UPDATED_VOTE_TYPE = VoteType.DOWNVOTE;

    private static final Integer DEFAULT_VOTE_WEIGHT = 1;
    private static final Integer UPDATED_VOTE_WEIGHT = 2;

    private static final Instant DEFAULT_VOTED_DATE = Instant.ofEpochMilli(0L);
    private static final Instant UPDATED_VOTED_DATE = Instant.ofEpochMilli(1788451714246L);

    private static final String ENTITY_API_URL = "/api/ward-proposal-votes";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + 2L * Integer.MAX_VALUE);

    @Autowired
    private ObjectMapper om;

    @Autowired
    private WardProposalVoteRepository wardProposalVoteRepository;

    @Autowired
    private UserRepository userRepository;

    @Mock
    private WardProposalVoteRepository wardProposalVoteRepositoryMock;

    @Autowired
    private WardProposalVoteMapper wardProposalVoteMapper;

    @Mock
    private WardProposalVoteService wardProposalVoteServiceMock;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restWardProposalVoteMockMvc;

    private WardProposalVote wardProposalVote;

    private WardProposalVote insertedWardProposalVote;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static WardProposalVote createEntity(EntityManager em) {
        WardProposalVote wardProposalVote = new WardProposalVote()
            .voteType(DEFAULT_VOTE_TYPE)
            .voteWeight(DEFAULT_VOTE_WEIGHT)
            .votedDate(DEFAULT_VOTED_DATE);
        // Add required entity
        WardProposal wardProposal;
        if (TestUtil.findAll(em, WardProposal.class).isEmpty()) {
            wardProposal = WardProposalResourceIT.createEntity(em);
            em.persist(wardProposal);
            em.flush();
        } else {
            wardProposal = TestUtil.findAll(em, WardProposal.class).get(0);
        }
        wardProposalVote.setProposal(wardProposal);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        wardProposalVote.setVoter(user);
        return wardProposalVote;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static WardProposalVote createUpdatedEntity(EntityManager em) {
        WardProposalVote updatedWardProposalVote = new WardProposalVote()
            .voteType(UPDATED_VOTE_TYPE)
            .voteWeight(UPDATED_VOTE_WEIGHT)
            .votedDate(UPDATED_VOTED_DATE);
        // Add required entity
        WardProposal wardProposal;
        if (TestUtil.findAll(em, WardProposal.class).isEmpty()) {
            wardProposal = WardProposalResourceIT.createUpdatedEntity(em);
            em.persist(wardProposal);
            em.flush();
        } else {
            wardProposal = TestUtil.findAll(em, WardProposal.class).get(0);
        }
        updatedWardProposalVote.setProposal(wardProposal);
        // Add required entity
        User user = UserResourceIT.createEntity();
        em.persist(user);
        em.flush();
        updatedWardProposalVote.setVoter(user);
        return updatedWardProposalVote;
    }

    @BeforeEach
    void initTest() {
        wardProposalVote = createEntity(em);
    }

    @AfterEach
    void cleanup() {
        if (insertedWardProposalVote != null) {
            wardProposalVoteRepository.delete(insertedWardProposalVote);
            insertedWardProposalVote = null;
        }
    }

    @Test
    @Transactional
    void createWardProposalVote() throws Exception {
        long databaseSizeBeforeCreate = getRepositoryCount();
        // Create the WardProposalVote
        WardProposalVoteDTO wardProposalVoteDTO = wardProposalVoteMapper.toDto(wardProposalVote);
        var returnedWardProposalVoteDTO = om.readValue(
            restWardProposalVoteMockMvc
                .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalVoteDTO)))
                .andExpect(status().isCreated())
                .andReturn()
                .getResponse()
                .getContentAsString(),
            WardProposalVoteDTO.class
        );

        // Validate the WardProposalVote in the database
        assertIncrementedRepositoryCount(databaseSizeBeforeCreate);
        var returnedWardProposalVote = wardProposalVoteMapper.toEntity(returnedWardProposalVoteDTO);
        assertWardProposalVoteUpdatableFieldsEquals(returnedWardProposalVote, getPersistedWardProposalVote(returnedWardProposalVote));

        insertedWardProposalVote = returnedWardProposalVote;
    }

    @Test
    @Transactional
    void createWardProposalVoteWithExistingId() throws Exception {
        // Create the WardProposalVote with an existing ID
        wardProposalVote.setId(1L);
        WardProposalVoteDTO wardProposalVoteDTO = wardProposalVoteMapper.toDto(wardProposalVote);

        long databaseSizeBeforeCreate = getRepositoryCount();

        // An entity with an existing ID cannot be created, so this API call must fail
        restWardProposalVoteMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalVoteDTO)))
            .andExpect(status().isBadRequest());

        // Validate the WardProposalVote in the database
        assertSameRepositoryCount(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkVoteTypeIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardProposalVote.setVoteType(null);

        // Create the WardProposalVote, which fails.
        WardProposalVoteDTO wardProposalVoteDTO = wardProposalVoteMapper.toDto(wardProposalVote);

        restWardProposalVoteMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalVoteDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkVoteWeightIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardProposalVote.setVoteWeight(null);

        // Create the WardProposalVote, which fails.
        WardProposalVoteDTO wardProposalVoteDTO = wardProposalVoteMapper.toDto(wardProposalVote);

        restWardProposalVoteMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalVoteDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkVotedDateIsRequired() throws Exception {
        long databaseSizeBeforeTest = getRepositoryCount();
        // set the field null
        wardProposalVote.setVotedDate(null);

        // Create the WardProposalVote, which fails.
        WardProposalVoteDTO wardProposalVoteDTO = wardProposalVoteMapper.toDto(wardProposalVote);

        restWardProposalVoteMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalVoteDTO)))
            .andExpect(status().isBadRequest());

        assertSameRepositoryCount(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllWardProposalVotes() throws Exception {
        // Initialize the database
        insertedWardProposalVote = wardProposalVoteRepository.saveAndFlush(wardProposalVote);

        // Get all the wardProposalVoteList
        restWardProposalVoteMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(wardProposalVote.getId().intValue())))
            .andExpect(jsonPath("$.[*].voteType").value(hasItem(DEFAULT_VOTE_TYPE.toString())))
            .andExpect(jsonPath("$.[*].voteWeight").value(hasItem(DEFAULT_VOTE_WEIGHT)))
            .andExpect(jsonPath("$.[*].votedDate").value(hasItem(DEFAULT_VOTED_DATE.toString())));
    }

    @SuppressWarnings({ "unchecked" })
    void getAllWardProposalVotesWithEagerRelationshipsIsEnabled() throws Exception {
        when(wardProposalVoteServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restWardProposalVoteMockMvc.perform(get(ENTITY_API_URL + "?eagerload=true")).andExpect(status().isOk());

        verify(wardProposalVoteServiceMock, times(1)).findAllWithEagerRelationships(any());
    }

    @SuppressWarnings({ "unchecked" })
    void getAllWardProposalVotesWithEagerRelationshipsIsNotEnabled() throws Exception {
        when(wardProposalVoteServiceMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restWardProposalVoteMockMvc.perform(get(ENTITY_API_URL + "?eagerload=false")).andExpect(status().isOk());
        verify(wardProposalVoteRepositoryMock, times(1)).findAll(any(Pageable.class));
    }

    @Test
    @Transactional
    void getWardProposalVote() throws Exception {
        // Initialize the database
        insertedWardProposalVote = wardProposalVoteRepository.saveAndFlush(wardProposalVote);

        // Get the wardProposalVote
        restWardProposalVoteMockMvc
            .perform(get(ENTITY_API_URL_ID, wardProposalVote.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(wardProposalVote.getId().intValue()))
            .andExpect(jsonPath("$.voteType").value(DEFAULT_VOTE_TYPE.toString()))
            .andExpect(jsonPath("$.voteWeight").value(DEFAULT_VOTE_WEIGHT))
            .andExpect(jsonPath("$.votedDate").value(DEFAULT_VOTED_DATE.toString()));
    }

    @Test
    @Transactional
    void getNonExistingWardProposalVote() throws Exception {
        // Get the wardProposalVote
        restWardProposalVoteMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingWardProposalVote() throws Exception {
        // Initialize the database
        insertedWardProposalVote = wardProposalVoteRepository.saveAndFlush(wardProposalVote);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardProposalVote
        WardProposalVote updatedWardProposalVote = wardProposalVoteRepository.findById(wardProposalVote.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedWardProposalVote are not directly saved in db
        em.detach(updatedWardProposalVote);
        updatedWardProposalVote.voteType(UPDATED_VOTE_TYPE).voteWeight(UPDATED_VOTE_WEIGHT).votedDate(UPDATED_VOTED_DATE);
        WardProposalVoteDTO wardProposalVoteDTO = wardProposalVoteMapper.toDto(updatedWardProposalVote);

        restWardProposalVoteMockMvc
            .perform(
                put(ENTITY_API_URL_ID, wardProposalVoteDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardProposalVoteDTO))
            )
            .andExpect(status().isOk());

        // Validate the WardProposalVote in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertPersistedWardProposalVoteToMatchAllProperties(updatedWardProposalVote);
    }

    @Test
    @Transactional
    void putNonExistingWardProposalVote() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardProposalVote.setId(longCount.incrementAndGet());

        // Create the WardProposalVote
        WardProposalVoteDTO wardProposalVoteDTO = wardProposalVoteMapper.toDto(wardProposalVote);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWardProposalVoteMockMvc
            .perform(
                put(ENTITY_API_URL_ID, wardProposalVoteDTO.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardProposalVoteDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardProposalVote in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchWardProposalVote() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardProposalVote.setId(longCount.incrementAndGet());

        // Create the WardProposalVote
        WardProposalVoteDTO wardProposalVoteDTO = wardProposalVoteMapper.toDto(wardProposalVote);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardProposalVoteMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(om.writeValueAsBytes(wardProposalVoteDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardProposalVote in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamWardProposalVote() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardProposalVote.setId(longCount.incrementAndGet());

        // Create the WardProposalVote
        WardProposalVoteDTO wardProposalVoteDTO = wardProposalVoteMapper.toDto(wardProposalVote);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardProposalVoteMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(om.writeValueAsBytes(wardProposalVoteDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the WardProposalVote in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateWardProposalVoteWithPatch() throws Exception {
        // Initialize the database
        insertedWardProposalVote = wardProposalVoteRepository.saveAndFlush(wardProposalVote);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardProposalVote using partial update
        WardProposalVote partialUpdatedWardProposalVote = new WardProposalVote();
        partialUpdatedWardProposalVote.setId(wardProposalVote.getId());

        partialUpdatedWardProposalVote.voteType(UPDATED_VOTE_TYPE).votedDate(UPDATED_VOTED_DATE);

        restWardProposalVoteMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWardProposalVote.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWardProposalVote))
            )
            .andExpect(status().isOk());

        // Validate the WardProposalVote in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWardProposalVoteUpdatableFieldsEquals(
            createUpdateProxyForBean(partialUpdatedWardProposalVote, wardProposalVote),
            getPersistedWardProposalVote(wardProposalVote)
        );
    }

    @Test
    @Transactional
    void fullUpdateWardProposalVoteWithPatch() throws Exception {
        // Initialize the database
        insertedWardProposalVote = wardProposalVoteRepository.saveAndFlush(wardProposalVote);

        long databaseSizeBeforeUpdate = getRepositoryCount();

        // Update the wardProposalVote using partial update
        WardProposalVote partialUpdatedWardProposalVote = new WardProposalVote();
        partialUpdatedWardProposalVote.setId(wardProposalVote.getId());

        partialUpdatedWardProposalVote.voteType(UPDATED_VOTE_TYPE).voteWeight(UPDATED_VOTE_WEIGHT).votedDate(UPDATED_VOTED_DATE);

        restWardProposalVoteMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedWardProposalVote.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(partialUpdatedWardProposalVote))
            )
            .andExpect(status().isOk());

        // Validate the WardProposalVote in the database

        assertSameRepositoryCount(databaseSizeBeforeUpdate);
        assertWardProposalVoteUpdatableFieldsEquals(
            partialUpdatedWardProposalVote,
            getPersistedWardProposalVote(partialUpdatedWardProposalVote)
        );
    }

    @Test
    @Transactional
    void patchNonExistingWardProposalVote() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardProposalVote.setId(longCount.incrementAndGet());

        // Create the WardProposalVote
        WardProposalVoteDTO wardProposalVoteDTO = wardProposalVoteMapper.toDto(wardProposalVote);

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restWardProposalVoteMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, wardProposalVoteDTO.getId())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(wardProposalVoteDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardProposalVote in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchWardProposalVote() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardProposalVote.setId(longCount.incrementAndGet());

        // Create the WardProposalVote
        WardProposalVoteDTO wardProposalVoteDTO = wardProposalVoteMapper.toDto(wardProposalVote);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardProposalVoteMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(om.writeValueAsBytes(wardProposalVoteDTO))
            )
            .andExpect(status().isBadRequest());

        // Validate the WardProposalVote in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamWardProposalVote() throws Exception {
        long databaseSizeBeforeUpdate = getRepositoryCount();
        wardProposalVote.setId(longCount.incrementAndGet());

        // Create the WardProposalVote
        WardProposalVoteDTO wardProposalVoteDTO = wardProposalVoteMapper.toDto(wardProposalVote);

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restWardProposalVoteMockMvc
            .perform(patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(om.writeValueAsBytes(wardProposalVoteDTO)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the WardProposalVote in the database
        assertSameRepositoryCount(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteWardProposalVote() throws Exception {
        // Initialize the database
        insertedWardProposalVote = wardProposalVoteRepository.saveAndFlush(wardProposalVote);

        long databaseSizeBeforeDelete = getRepositoryCount();

        // Delete the wardProposalVote
        restWardProposalVoteMockMvc
            .perform(delete(ENTITY_API_URL_ID, wardProposalVote.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        assertDecrementedRepositoryCount(databaseSizeBeforeDelete);
    }

    protected long getRepositoryCount() {
        return wardProposalVoteRepository.count();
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

    protected WardProposalVote getPersistedWardProposalVote(WardProposalVote wardProposalVote) {
        return wardProposalVoteRepository.findById(wardProposalVote.getId()).orElseThrow();
    }

    protected void assertPersistedWardProposalVoteToMatchAllProperties(WardProposalVote expectedWardProposalVote) {
        assertWardProposalVoteAllPropertiesEquals(expectedWardProposalVote, getPersistedWardProposalVote(expectedWardProposalVote));
    }

    protected void assertPersistedWardProposalVoteToMatchUpdatableProperties(WardProposalVote expectedWardProposalVote) {
        assertWardProposalVoteAllUpdatablePropertiesEquals(
            expectedWardProposalVote,
            getPersistedWardProposalVote(expectedWardProposalVote)
        );
    }
}
