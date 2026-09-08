package com.divisosoft.spotfix.web.rest;

import com.divisosoft.spotfix.repository.WardTenureRepository;
import com.divisosoft.spotfix.service.WardTenureService;
import com.divisosoft.spotfix.service.dto.WardTenureDTO;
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
 * REST controller for managing {@link com.divisosoft.spotfix.domain.WardTenure}.
 */
@RestController
@RequestMapping("/api/ward-tenures")
public class WardTenureResource {

    private static final Logger LOG = LoggerFactory.getLogger(WardTenureResource.class);

    private static final String ENTITY_NAME = "wardTenure";

    @Value("${jhipster.clientApp.name:spotfix}")
    private String applicationName;

    private final WardTenureService wardTenureService;

    private final WardTenureRepository wardTenureRepository;

    public WardTenureResource(WardTenureService wardTenureService, WardTenureRepository wardTenureRepository) {
        this.wardTenureService = wardTenureService;
        this.wardTenureRepository = wardTenureRepository;
    }

    /**
     * {@code POST  /ward-tenures} : Create a new wardTenure.
     *
     * @param wardTenureDTO the wardTenureDTO to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new wardTenureDTO, or with status {@code 400 (Bad Request)} if the wardTenure has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<WardTenureDTO> createWardTenure(@Valid @RequestBody WardTenureDTO wardTenureDTO) throws URISyntaxException {
        LOG.debug("REST request to save WardTenure : {}", wardTenureDTO);
        if (wardTenureDTO.getId() != null) {
            throw new BadRequestAlertException("A new wardTenure cannot already have an ID", ENTITY_NAME, "idexists");
        }
        wardTenureDTO = wardTenureService.save(wardTenureDTO);
        return ResponseEntity.created(new URI("/api/ward-tenures/" + wardTenureDTO.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, wardTenureDTO.getId().toString()))
            .body(wardTenureDTO);
    }

    /**
     * {@code PUT  /ward-tenures/:id} : Updates an existing wardTenure.
     *
     * @param id the id of the wardTenureDTO to save.
     * @param wardTenureDTO the wardTenureDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated wardTenureDTO,
     * or with status {@code 400 (Bad Request)} if the wardTenureDTO is not valid,
     * or with status {@code 500 (Internal Server Error)} if the wardTenureDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<WardTenureDTO> updateWardTenure(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody WardTenureDTO wardTenureDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to update WardTenure : {}, {}", id, wardTenureDTO);
        if (wardTenureDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, wardTenureDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!wardTenureRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        wardTenureDTO = wardTenureService.update(wardTenureDTO);
        return ResponseEntity.ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, wardTenureDTO.getId().toString()))
            .body(wardTenureDTO);
    }

    /**
     * {@code PATCH  /ward-tenures/:id} : Partial updates given fields of an existing wardTenure, field will ignore if it is null
     *
     * @param id the id of the wardTenureDTO to save.
     * @param wardTenureDTO the wardTenureDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated wardTenureDTO,
     * or with status {@code 400 (Bad Request)} if the wardTenureDTO is not valid,
     * or with status {@code 404 (Not Found)} if the wardTenureDTO is not found,
     * or with status {@code 500 (Internal Server Error)} if the wardTenureDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<WardTenureDTO> partialUpdateWardTenure(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody WardTenureDTO wardTenureDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to partial update WardTenure partially : {}, {}", id, wardTenureDTO);
        if (wardTenureDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, wardTenureDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!wardTenureRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<WardTenureDTO> result = wardTenureService.partialUpdate(wardTenureDTO);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, wardTenureDTO.getId().toString())
        );
    }

    /**
     * {@code GET  /ward-tenures} : get all the Ward Tenures.
     *
     * @param pageable the pagination information.
     * @param eagerload flag to eager load entities from relationships (This is applicable for many-to-many).
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of Ward Tenures in body.
     */
    @GetMapping("")
    public ResponseEntity<List<WardTenureDTO>> getAllWardTenures(
        @org.springdoc.core.annotations.ParameterObject Pageable pageable,
        @RequestParam(name = "eagerload", required = false, defaultValue = "true") boolean eagerload
    ) {
        LOG.debug("REST request to get a page of WardTenures");
        Page<WardTenureDTO> page;
        if (eagerload) {
            page = wardTenureService.findAllWithEagerRelationships(pageable);
        } else {
            page = wardTenureService.findAll(pageable);
        }
        HttpHeaders headers = PaginationUtil.generatePaginationHttpHeaders(ServletUriComponentsBuilder.fromCurrentRequest(), page);
        return ResponseEntity.ok().headers(headers).body(page.getContent());
    }

    /**
     * {@code GET  /ward-tenures/:id} : get the "id" wardTenure.
     *
     * @param id the id of the wardTenureDTO to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the wardTenureDTO, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<WardTenureDTO> getWardTenure(@PathVariable("id") Long id) {
        LOG.debug("REST request to get WardTenure : {}", id);
        Optional<WardTenureDTO> wardTenureDTO = wardTenureService.findOne(id);
        return ResponseUtil.wrapOrNotFound(wardTenureDTO);
    }

    /**
     * {@code DELETE  /ward-tenures/:id} : delete the "id" wardTenure.
     *
     * @param id the id of the wardTenureDTO to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteWardTenure(@PathVariable("id") Long id) {
        LOG.debug("REST request to delete WardTenure : {}", id);
        wardTenureService.delete(id);
        return ResponseEntity.noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
