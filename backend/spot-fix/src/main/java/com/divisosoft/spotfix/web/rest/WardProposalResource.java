package com.divisosoft.spotfix.web.rest;

import com.divisosoft.spotfix.repository.WardProposalRepository;
import com.divisosoft.spotfix.service.WardProposalQueryService;
import com.divisosoft.spotfix.service.WardProposalService;
import com.divisosoft.spotfix.service.criteria.WardProposalCriteria;
import com.divisosoft.spotfix.service.dto.WardProposalDTO;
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
 * REST controller for managing {@link com.divisosoft.spotfix.domain.WardProposal}.
 */
@RestController
@RequestMapping("/api/ward-proposals")
public class WardProposalResource {

    private static final Logger LOG = LoggerFactory.getLogger(WardProposalResource.class);

    private static final String ENTITY_NAME = "wardProposal";

    @Value("${jhipster.clientApp.name:spotfix}")
    private String applicationName;

    private final WardProposalService wardProposalService;

    private final WardProposalRepository wardProposalRepository;

    private final WardProposalQueryService wardProposalQueryService;

    public WardProposalResource(
        WardProposalService wardProposalService,
        WardProposalRepository wardProposalRepository,
        WardProposalQueryService wardProposalQueryService
    ) {
        this.wardProposalService = wardProposalService;
        this.wardProposalRepository = wardProposalRepository;
        this.wardProposalQueryService = wardProposalQueryService;
    }

    /**
     * {@code POST  /ward-proposals} : Create a new wardProposal.
     *
     * @param wardProposalDTO the wardProposalDTO to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new wardProposalDTO, or with status {@code 400 (Bad Request)} if the wardProposal has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<WardProposalDTO> createWardProposal(@Valid @RequestBody WardProposalDTO wardProposalDTO)
        throws URISyntaxException {
        LOG.debug("REST request to save WardProposal : {}", wardProposalDTO);
        if (wardProposalDTO.getId() != null) {
            throw new BadRequestAlertException("A new wardProposal cannot already have an ID", ENTITY_NAME, "idexists");
        }
        wardProposalDTO = wardProposalService.save(wardProposalDTO);
        return ResponseEntity.created(new URI("/api/ward-proposals/" + wardProposalDTO.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, wardProposalDTO.getId().toString()))
            .body(wardProposalDTO);
    }

    /**
     * {@code PUT  /ward-proposals/:id} : Updates an existing wardProposal.
     *
     * @param id the id of the wardProposalDTO to save.
     * @param wardProposalDTO the wardProposalDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated wardProposalDTO,
     * or with status {@code 400 (Bad Request)} if the wardProposalDTO is not valid,
     * or with status {@code 500 (Internal Server Error)} if the wardProposalDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<WardProposalDTO> updateWardProposal(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody WardProposalDTO wardProposalDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to update WardProposal : {}, {}", id, wardProposalDTO);
        if (wardProposalDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, wardProposalDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!wardProposalRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        wardProposalDTO = wardProposalService.update(wardProposalDTO);
        return ResponseEntity.ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, wardProposalDTO.getId().toString()))
            .body(wardProposalDTO);
    }

    /**
     * {@code PATCH  /ward-proposals/:id} : Partial updates given fields of an existing wardProposal, field will ignore if it is null
     *
     * @param id the id of the wardProposalDTO to save.
     * @param wardProposalDTO the wardProposalDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated wardProposalDTO,
     * or with status {@code 400 (Bad Request)} if the wardProposalDTO is not valid,
     * or with status {@code 404 (Not Found)} if the wardProposalDTO is not found,
     * or with status {@code 500 (Internal Server Error)} if the wardProposalDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<WardProposalDTO> partialUpdateWardProposal(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody WardProposalDTO wardProposalDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to partial update WardProposal partially : {}, {}", id, wardProposalDTO);
        if (wardProposalDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, wardProposalDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!wardProposalRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<WardProposalDTO> result = wardProposalService.partialUpdate(wardProposalDTO);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, wardProposalDTO.getId().toString())
        );
    }

    /**
     * {@code GET  /ward-proposals} : get all the Ward Proposals.
     *
     * @param pageable the pagination information.
     * @param criteria the criteria which the requested entities should match.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of Ward Proposals in body.
     */
    @GetMapping("")
    public ResponseEntity<List<WardProposalDTO>> getAllWardProposals(
        WardProposalCriteria criteria,
        @org.springdoc.core.annotations.ParameterObject Pageable pageable
    ) {
        LOG.debug("REST request to get WardProposals by criteria: {}", criteria);

        Page<WardProposalDTO> page = wardProposalQueryService.findByCriteria(criteria, pageable);
        HttpHeaders headers = PaginationUtil.generatePaginationHttpHeaders(ServletUriComponentsBuilder.fromCurrentRequest(), page);
        return ResponseEntity.ok().headers(headers).body(page.getContent());
    }

    /**
     * {@code GET  /ward-proposals/count} : count all the wardProposals.
     *
     * @param criteria the criteria which the requested entities should match.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the count in body.
     */
    @GetMapping("/count")
    public ResponseEntity<Long> countWardProposals(WardProposalCriteria criteria) {
        LOG.debug("REST request to count WardProposals by criteria: {}", criteria);
        return ResponseEntity.ok().body(wardProposalQueryService.countByCriteria(criteria));
    }

    /**
     * {@code GET  /ward-proposals/:id} : get the "id" wardProposal.
     *
     * @param id the id of the wardProposalDTO to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the wardProposalDTO, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<WardProposalDTO> getWardProposal(@PathVariable("id") Long id) {
        LOG.debug("REST request to get WardProposal : {}", id);
        Optional<WardProposalDTO> wardProposalDTO = wardProposalService.findOne(id);
        return ResponseUtil.wrapOrNotFound(wardProposalDTO);
    }

    /**
     * {@code DELETE  /ward-proposals/:id} : delete the "id" wardProposal.
     *
     * @param id the id of the wardProposalDTO to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteWardProposal(@PathVariable("id") Long id) {
        LOG.debug("REST request to delete WardProposal : {}", id);
        wardProposalService.delete(id);
        return ResponseEntity.noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
