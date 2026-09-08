package com.divisosoft.spotfix.web.rest;

import com.divisosoft.spotfix.repository.WardBudgetAllocationRepository;
import com.divisosoft.spotfix.service.WardBudgetAllocationService;
import com.divisosoft.spotfix.service.dto.WardBudgetAllocationDTO;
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
 * REST controller for managing {@link com.divisosoft.spotfix.domain.WardBudgetAllocation}.
 */
@RestController
@RequestMapping("/api/ward-budget-allocations")
public class WardBudgetAllocationResource {

    private static final Logger LOG = LoggerFactory.getLogger(WardBudgetAllocationResource.class);

    private static final String ENTITY_NAME = "wardBudgetAllocation";

    @Value("${jhipster.clientApp.name:spotfix}")
    private String applicationName;

    private final WardBudgetAllocationService wardBudgetAllocationService;

    private final WardBudgetAllocationRepository wardBudgetAllocationRepository;

    public WardBudgetAllocationResource(
        WardBudgetAllocationService wardBudgetAllocationService,
        WardBudgetAllocationRepository wardBudgetAllocationRepository
    ) {
        this.wardBudgetAllocationService = wardBudgetAllocationService;
        this.wardBudgetAllocationRepository = wardBudgetAllocationRepository;
    }

    /**
     * {@code POST  /ward-budget-allocations} : Create a new wardBudgetAllocation.
     *
     * @param wardBudgetAllocationDTO the wardBudgetAllocationDTO to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new wardBudgetAllocationDTO, or with status {@code 400 (Bad Request)} if the wardBudgetAllocation has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<WardBudgetAllocationDTO> createWardBudgetAllocation(
        @Valid @RequestBody WardBudgetAllocationDTO wardBudgetAllocationDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to save WardBudgetAllocation : {}", wardBudgetAllocationDTO);
        if (wardBudgetAllocationDTO.getId() != null) {
            throw new BadRequestAlertException("A new wardBudgetAllocation cannot already have an ID", ENTITY_NAME, "idexists");
        }
        wardBudgetAllocationDTO = wardBudgetAllocationService.save(wardBudgetAllocationDTO);
        return ResponseEntity.created(new URI("/api/ward-budget-allocations/" + wardBudgetAllocationDTO.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, wardBudgetAllocationDTO.getId().toString()))
            .body(wardBudgetAllocationDTO);
    }

    /**
     * {@code PUT  /ward-budget-allocations/:id} : Updates an existing wardBudgetAllocation.
     *
     * @param id the id of the wardBudgetAllocationDTO to save.
     * @param wardBudgetAllocationDTO the wardBudgetAllocationDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated wardBudgetAllocationDTO,
     * or with status {@code 400 (Bad Request)} if the wardBudgetAllocationDTO is not valid,
     * or with status {@code 500 (Internal Server Error)} if the wardBudgetAllocationDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<WardBudgetAllocationDTO> updateWardBudgetAllocation(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody WardBudgetAllocationDTO wardBudgetAllocationDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to update WardBudgetAllocation : {}, {}", id, wardBudgetAllocationDTO);
        if (wardBudgetAllocationDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, wardBudgetAllocationDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!wardBudgetAllocationRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        wardBudgetAllocationDTO = wardBudgetAllocationService.update(wardBudgetAllocationDTO);
        return ResponseEntity.ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, wardBudgetAllocationDTO.getId().toString()))
            .body(wardBudgetAllocationDTO);
    }

    /**
     * {@code PATCH  /ward-budget-allocations/:id} : Partial updates given fields of an existing wardBudgetAllocation, field will ignore if it is null
     *
     * @param id the id of the wardBudgetAllocationDTO to save.
     * @param wardBudgetAllocationDTO the wardBudgetAllocationDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated wardBudgetAllocationDTO,
     * or with status {@code 400 (Bad Request)} if the wardBudgetAllocationDTO is not valid,
     * or with status {@code 404 (Not Found)} if the wardBudgetAllocationDTO is not found,
     * or with status {@code 500 (Internal Server Error)} if the wardBudgetAllocationDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<WardBudgetAllocationDTO> partialUpdateWardBudgetAllocation(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody WardBudgetAllocationDTO wardBudgetAllocationDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to partial update WardBudgetAllocation partially : {}, {}", id, wardBudgetAllocationDTO);
        if (wardBudgetAllocationDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, wardBudgetAllocationDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!wardBudgetAllocationRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<WardBudgetAllocationDTO> result = wardBudgetAllocationService.partialUpdate(wardBudgetAllocationDTO);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, wardBudgetAllocationDTO.getId().toString())
        );
    }

    /**
     * {@code GET  /ward-budget-allocations} : get all the Ward Budget Allocations.
     *
     * @param pageable the pagination information.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of Ward Budget Allocations in body.
     */
    @GetMapping("")
    public ResponseEntity<List<WardBudgetAllocationDTO>> getAllWardBudgetAllocations(
        @org.springdoc.core.annotations.ParameterObject Pageable pageable
    ) {
        LOG.debug("REST request to get a page of WardBudgetAllocations");
        Page<WardBudgetAllocationDTO> page = wardBudgetAllocationService.findAll(pageable);
        HttpHeaders headers = PaginationUtil.generatePaginationHttpHeaders(ServletUriComponentsBuilder.fromCurrentRequest(), page);
        return ResponseEntity.ok().headers(headers).body(page.getContent());
    }

    /**
     * {@code GET  /ward-budget-allocations/:id} : get the "id" wardBudgetAllocation.
     *
     * @param id the id of the wardBudgetAllocationDTO to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the wardBudgetAllocationDTO, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<WardBudgetAllocationDTO> getWardBudgetAllocation(@PathVariable("id") Long id) {
        LOG.debug("REST request to get WardBudgetAllocation : {}", id);
        Optional<WardBudgetAllocationDTO> wardBudgetAllocationDTO = wardBudgetAllocationService.findOne(id);
        return ResponseUtil.wrapOrNotFound(wardBudgetAllocationDTO);
    }

    /**
     * {@code DELETE  /ward-budget-allocations/:id} : delete the "id" wardBudgetAllocation.
     *
     * @param id the id of the wardBudgetAllocationDTO to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteWardBudgetAllocation(@PathVariable("id") Long id) {
        LOG.debug("REST request to delete WardBudgetAllocation : {}", id);
        wardBudgetAllocationService.delete(id);
        return ResponseEntity.noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
