package com.divisosoft.spotfix.web.rest;

import com.divisosoft.spotfix.repository.MilestoneAuditRepository;
import com.divisosoft.spotfix.service.MilestoneAuditQueryService;
import com.divisosoft.spotfix.service.MilestoneAuditService;
import com.divisosoft.spotfix.service.criteria.MilestoneAuditCriteria;
import com.divisosoft.spotfix.service.dto.MilestoneAuditDTO;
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
 * REST controller for managing {@link com.divisosoft.spotfix.domain.MilestoneAudit}.
 */
@RestController
@RequestMapping("/api/milestone-audits")
public class MilestoneAuditResource {

    private static final Logger LOG = LoggerFactory.getLogger(MilestoneAuditResource.class);

    private static final String ENTITY_NAME = "milestoneAudit";

    @Value("${jhipster.clientApp.name:spotfix}")
    private String applicationName;

    private final MilestoneAuditService milestoneAuditService;

    private final MilestoneAuditRepository milestoneAuditRepository;

    private final MilestoneAuditQueryService milestoneAuditQueryService;

    public MilestoneAuditResource(
        MilestoneAuditService milestoneAuditService,
        MilestoneAuditRepository milestoneAuditRepository,
        MilestoneAuditQueryService milestoneAuditQueryService
    ) {
        this.milestoneAuditService = milestoneAuditService;
        this.milestoneAuditRepository = milestoneAuditRepository;
        this.milestoneAuditQueryService = milestoneAuditQueryService;
    }

    /**
     * {@code POST  /milestone-audits} : Create a new milestoneAudit.
     *
     * @param milestoneAuditDTO the milestoneAuditDTO to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new milestoneAuditDTO, or with status {@code 400 (Bad Request)} if the milestoneAudit has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<MilestoneAuditDTO> createMilestoneAudit(@Valid @RequestBody MilestoneAuditDTO milestoneAuditDTO)
        throws URISyntaxException {
        LOG.debug("REST request to save MilestoneAudit : {}", milestoneAuditDTO);
        if (milestoneAuditDTO.getId() != null) {
            throw new BadRequestAlertException("A new milestoneAudit cannot already have an ID", ENTITY_NAME, "idexists");
        }
        milestoneAuditDTO = milestoneAuditService.save(milestoneAuditDTO);
        return ResponseEntity.created(new URI("/api/milestone-audits/" + milestoneAuditDTO.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, milestoneAuditDTO.getId().toString()))
            .body(milestoneAuditDTO);
    }

    /**
     * {@code PUT  /milestone-audits/:id} : Updates an existing milestoneAudit.
     *
     * @param id the id of the milestoneAuditDTO to save.
     * @param milestoneAuditDTO the milestoneAuditDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated milestoneAuditDTO,
     * or with status {@code 400 (Bad Request)} if the milestoneAuditDTO is not valid,
     * or with status {@code 500 (Internal Server Error)} if the milestoneAuditDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<MilestoneAuditDTO> updateMilestoneAudit(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody MilestoneAuditDTO milestoneAuditDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to update MilestoneAudit : {}, {}", id, milestoneAuditDTO);
        if (milestoneAuditDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, milestoneAuditDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!milestoneAuditRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        milestoneAuditDTO = milestoneAuditService.update(milestoneAuditDTO);
        return ResponseEntity.ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, milestoneAuditDTO.getId().toString()))
            .body(milestoneAuditDTO);
    }

    /**
     * {@code PATCH  /milestone-audits/:id} : Partial updates given fields of an existing milestoneAudit, field will ignore if it is null
     *
     * @param id the id of the milestoneAuditDTO to save.
     * @param milestoneAuditDTO the milestoneAuditDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated milestoneAuditDTO,
     * or with status {@code 400 (Bad Request)} if the milestoneAuditDTO is not valid,
     * or with status {@code 404 (Not Found)} if the milestoneAuditDTO is not found,
     * or with status {@code 500 (Internal Server Error)} if the milestoneAuditDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<MilestoneAuditDTO> partialUpdateMilestoneAudit(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody MilestoneAuditDTO milestoneAuditDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to partial update MilestoneAudit partially : {}, {}", id, milestoneAuditDTO);
        if (milestoneAuditDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, milestoneAuditDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!milestoneAuditRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<MilestoneAuditDTO> result = milestoneAuditService.partialUpdate(milestoneAuditDTO);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, milestoneAuditDTO.getId().toString())
        );
    }

    /**
     * {@code GET  /milestone-audits} : get all the Milestone Audits.
     *
     * @param pageable the pagination information.
     * @param criteria the criteria which the requested entities should match.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of Milestone Audits in body.
     */
    @GetMapping("")
    public ResponseEntity<List<MilestoneAuditDTO>> getAllMilestoneAudits(
        MilestoneAuditCriteria criteria,
        @org.springdoc.core.annotations.ParameterObject Pageable pageable
    ) {
        LOG.debug("REST request to get MilestoneAudits by criteria: {}", criteria);

        Page<MilestoneAuditDTO> page = milestoneAuditQueryService.findByCriteria(criteria, pageable);
        HttpHeaders headers = PaginationUtil.generatePaginationHttpHeaders(ServletUriComponentsBuilder.fromCurrentRequest(), page);
        return ResponseEntity.ok().headers(headers).body(page.getContent());
    }

    /**
     * {@code GET  /milestone-audits/count} : count all the milestoneAudits.
     *
     * @param criteria the criteria which the requested entities should match.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the count in body.
     */
    @GetMapping("/count")
    public ResponseEntity<Long> countMilestoneAudits(MilestoneAuditCriteria criteria) {
        LOG.debug("REST request to count MilestoneAudits by criteria: {}", criteria);
        return ResponseEntity.ok().body(milestoneAuditQueryService.countByCriteria(criteria));
    }

    /**
     * {@code GET  /milestone-audits/:id} : get the "id" milestoneAudit.
     *
     * @param id the id of the milestoneAuditDTO to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the milestoneAuditDTO, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<MilestoneAuditDTO> getMilestoneAudit(@PathVariable("id") Long id) {
        LOG.debug("REST request to get MilestoneAudit : {}", id);
        Optional<MilestoneAuditDTO> milestoneAuditDTO = milestoneAuditService.findOne(id);
        return ResponseUtil.wrapOrNotFound(milestoneAuditDTO);
    }

    /**
     * {@code DELETE  /milestone-audits/:id} : delete the "id" milestoneAudit.
     *
     * @param id the id of the milestoneAuditDTO to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteMilestoneAudit(@PathVariable("id") Long id) {
        LOG.debug("REST request to delete MilestoneAudit : {}", id);
        milestoneAuditService.delete(id);
        return ResponseEntity.noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
