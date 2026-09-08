package com.divisosoft.spotfix.web.rest;

import com.divisosoft.spotfix.repository.WardProposalVoteRepository;
import com.divisosoft.spotfix.service.WardProposalVoteService;
import com.divisosoft.spotfix.service.dto.WardProposalVoteDTO;
import com.divisosoft.spotfix.web.rest.errors.BadRequestAlertException;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;
import tech.jhipster.web.util.HeaderUtil;
import tech.jhipster.web.util.PaginationUtil;
import tech.jhipster.web.util.ResponseUtil;

/**
 * REST controller for managing {@link com.divisosoft.spotfix.domain.WardProposalVote}.
 */
@RestController
@RequestMapping("/api/ward-proposal-votes")
public class WardProposalVoteResource {

    private static final Logger LOG = LoggerFactory.getLogger(WardProposalVoteResource.class);

    private static final String ENTITY_NAME = "wardProposalVote";

    @Value("${jhipster.clientApp.name:spotfix}")
    private String applicationName;

    private final WardProposalVoteService wardProposalVoteService;

    private final WardProposalVoteRepository wardProposalVoteRepository;

    public WardProposalVoteResource(
        WardProposalVoteService wardProposalVoteService,
        WardProposalVoteRepository wardProposalVoteRepository
    ) {
        this.wardProposalVoteService = wardProposalVoteService;
        this.wardProposalVoteRepository = wardProposalVoteRepository;
    }

    /**
     * {@code POST  /ward-proposal-votes} : Create a new wardProposalVote.
     *
     * @param wardProposalVoteDTO the wardProposalVoteDTO to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new wardProposalVoteDTO, or with status {@code 400 (Bad Request)} if the wardProposalVote has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<WardProposalVoteDTO> createWardProposalVote(@Valid @RequestBody WardProposalVoteDTO wardProposalVoteDTO)
        throws URISyntaxException {
        LOG.debug("REST request to save WardProposalVote : {}", wardProposalVoteDTO);
        if (wardProposalVoteDTO.getId() != null) {
            throw new BadRequestAlertException("A new wardProposalVote cannot already have an ID", ENTITY_NAME, "idexists");
        }
        wardProposalVoteDTO = wardProposalVoteService.save(wardProposalVoteDTO);
        return ResponseEntity.created(new URI("/api/ward-proposal-votes/" + wardProposalVoteDTO.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, wardProposalVoteDTO.getId().toString()))
            .body(wardProposalVoteDTO);
    }

    /**
     * {@code PUT  /ward-proposal-votes/:id} : Updates an existing wardProposalVote.
     *
     * @param id the id of the wardProposalVoteDTO to save.
     * @param wardProposalVoteDTO the wardProposalVoteDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated wardProposalVoteDTO,
     * or with status {@code 400 (Bad Request)} if the wardProposalVoteDTO is not valid,
     * or with status {@code 500 (Internal Server Error)} if the wardProposalVoteDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<WardProposalVoteDTO> updateWardProposalVote(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody WardProposalVoteDTO wardProposalVoteDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to update WardProposalVote : {}, {}", id, wardProposalVoteDTO);
        if (wardProposalVoteDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, wardProposalVoteDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!wardProposalVoteRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        wardProposalVoteDTO = wardProposalVoteService.update(wardProposalVoteDTO);
        return ResponseEntity.ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, wardProposalVoteDTO.getId().toString()))
            .body(wardProposalVoteDTO);
    }

    /**
     * {@code PATCH  /ward-proposal-votes/:id} : Partial updates given fields of an existing wardProposalVote, field will ignore if it is null
     *
     * @param id the id of the wardProposalVoteDTO to save.
     * @param wardProposalVoteDTO the wardProposalVoteDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated wardProposalVoteDTO,
     * or with status {@code 400 (Bad Request)} if the wardProposalVoteDTO is not valid,
     * or with status {@code 404 (Not Found)} if the wardProposalVoteDTO is not found,
     * or with status {@code 500 (Internal Server Error)} if the wardProposalVoteDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<WardProposalVoteDTO> partialUpdateWardProposalVote(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody WardProposalVoteDTO wardProposalVoteDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to partial update WardProposalVote partially : {}, {}", id, wardProposalVoteDTO);
        if (wardProposalVoteDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, wardProposalVoteDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!wardProposalVoteRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<WardProposalVoteDTO> result = wardProposalVoteService.partialUpdate(wardProposalVoteDTO);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, wardProposalVoteDTO.getId().toString())
        );
    }

    /**
     * {@code GET  /ward-proposal-votes} : get all the Ward Proposal Votes.
     *
     * @param pageable the pagination information.
     * @param eagerload flag to eager load entities from relationships (This is applicable for many-to-many).
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of Ward Proposal Votes in body.
     */
    @GetMapping("")
    public ResponseEntity<List<WardProposalVoteDTO>> getAllWardProposalVotes(
        @org.springdoc.core.annotations.ParameterObject Pageable pageable,
        @RequestParam(name = "eagerload", required = false, defaultValue = "true") boolean eagerload
    ) {
        LOG.debug("REST request to get a page of WardProposalVotes");
        Page<WardProposalVoteDTO> page;
        if (eagerload) {
            page = wardProposalVoteService.findAllWithEagerRelationships(pageable);
        } else {
            page = wardProposalVoteService.findAll(pageable);
        }
        HttpHeaders headers = PaginationUtil.generatePaginationHttpHeaders(ServletUriComponentsBuilder.fromCurrentRequest(), page);
        return ResponseEntity.ok().headers(headers).body(page.getContent());
    }

    /**
     * {@code GET  /ward-proposal-votes/:id} : get the "id" wardProposalVote.
     *
     * @param id the id of the wardProposalVoteDTO to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the wardProposalVoteDTO, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<WardProposalVoteDTO> getWardProposalVote(@PathVariable("id") Long id) {
        LOG.debug("REST request to get WardProposalVote : {}", id);
        Optional<WardProposalVoteDTO> wardProposalVoteDTO = wardProposalVoteService.findOne(id);
        return ResponseUtil.wrapOrNotFound(wardProposalVoteDTO);
    }

    /**
     * {@code DELETE  /ward-proposal-votes/:id} : delete the "id" wardProposalVote.
     *
     * @param id the id of the wardProposalVoteDTO to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteWardProposalVote(@PathVariable("id") Long id) {
        LOG.debug("REST request to delete WardProposalVote : {}", id);
        wardProposalVoteService.delete(id);
        return ResponseEntity.noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
