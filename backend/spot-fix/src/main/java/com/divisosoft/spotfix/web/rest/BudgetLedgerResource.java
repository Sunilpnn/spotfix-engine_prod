package com.divisosoft.spotfix.web.rest;

import com.divisosoft.spotfix.repository.BudgetLedgerRepository;
import com.divisosoft.spotfix.service.BudgetLedgerQueryService;
import com.divisosoft.spotfix.service.BudgetLedgerService;
import com.divisosoft.spotfix.service.criteria.BudgetLedgerCriteria;
import com.divisosoft.spotfix.service.dto.BudgetLedgerDTO;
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
 * REST controller for managing {@link com.divisosoft.spotfix.domain.BudgetLedger}.
 */
@RestController
@RequestMapping("/api/budget-ledgers")
public class BudgetLedgerResource {

    private static final Logger LOG = LoggerFactory.getLogger(BudgetLedgerResource.class);

    private static final String ENTITY_NAME = "budgetLedger";

    @Value("${jhipster.clientApp.name:spotfix}")
    private String applicationName;

    private final BudgetLedgerService budgetLedgerService;

    private final BudgetLedgerRepository budgetLedgerRepository;

    private final BudgetLedgerQueryService budgetLedgerQueryService;

    public BudgetLedgerResource(
        BudgetLedgerService budgetLedgerService,
        BudgetLedgerRepository budgetLedgerRepository,
        BudgetLedgerQueryService budgetLedgerQueryService
    ) {
        this.budgetLedgerService = budgetLedgerService;
        this.budgetLedgerRepository = budgetLedgerRepository;
        this.budgetLedgerQueryService = budgetLedgerQueryService;
    }

    /**
     * {@code POST  /budget-ledgers} : Create a new budgetLedger.
     *
     * @param budgetLedgerDTO the budgetLedgerDTO to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new budgetLedgerDTO, or with status {@code 400 (Bad Request)} if the budgetLedger has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<BudgetLedgerDTO> createBudgetLedger(@Valid @RequestBody BudgetLedgerDTO budgetLedgerDTO)
        throws URISyntaxException {
        LOG.debug("REST request to save BudgetLedger : {}", budgetLedgerDTO);
        if (budgetLedgerDTO.getId() != null) {
            throw new BadRequestAlertException("A new budgetLedger cannot already have an ID", ENTITY_NAME, "idexists");
        }
        budgetLedgerDTO = budgetLedgerService.save(budgetLedgerDTO);
        return ResponseEntity.created(new URI("/api/budget-ledgers/" + budgetLedgerDTO.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, budgetLedgerDTO.getId().toString()))
            .body(budgetLedgerDTO);
    }

    /**
     * {@code PUT  /budget-ledgers/:id} : Updates an existing budgetLedger.
     *
     * @param id the id of the budgetLedgerDTO to save.
     * @param budgetLedgerDTO the budgetLedgerDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated budgetLedgerDTO,
     * or with status {@code 400 (Bad Request)} if the budgetLedgerDTO is not valid,
     * or with status {@code 500 (Internal Server Error)} if the budgetLedgerDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<BudgetLedgerDTO> updateBudgetLedger(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody BudgetLedgerDTO budgetLedgerDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to update BudgetLedger : {}, {}", id, budgetLedgerDTO);
        if (budgetLedgerDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, budgetLedgerDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!budgetLedgerRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        budgetLedgerDTO = budgetLedgerService.update(budgetLedgerDTO);
        return ResponseEntity.ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, budgetLedgerDTO.getId().toString()))
            .body(budgetLedgerDTO);
    }

    /**
     * {@code PATCH  /budget-ledgers/:id} : Partial updates given fields of an existing budgetLedger, field will ignore if it is null
     *
     * @param id the id of the budgetLedgerDTO to save.
     * @param budgetLedgerDTO the budgetLedgerDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated budgetLedgerDTO,
     * or with status {@code 400 (Bad Request)} if the budgetLedgerDTO is not valid,
     * or with status {@code 404 (Not Found)} if the budgetLedgerDTO is not found,
     * or with status {@code 500 (Internal Server Error)} if the budgetLedgerDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<BudgetLedgerDTO> partialUpdateBudgetLedger(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody BudgetLedgerDTO budgetLedgerDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to partial update BudgetLedger partially : {}, {}", id, budgetLedgerDTO);
        if (budgetLedgerDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, budgetLedgerDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!budgetLedgerRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<BudgetLedgerDTO> result = budgetLedgerService.partialUpdate(budgetLedgerDTO);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, budgetLedgerDTO.getId().toString())
        );
    }

    /**
     * {@code GET  /budget-ledgers} : get all the Budget Ledgers.
     *
     * @param pageable the pagination information.
     * @param criteria the criteria which the requested entities should match.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of Budget Ledgers in body.
     */
    @GetMapping("")
    public ResponseEntity<List<BudgetLedgerDTO>> getAllBudgetLedgers(
        BudgetLedgerCriteria criteria,
        @org.springdoc.core.annotations.ParameterObject Pageable pageable
    ) {
        LOG.debug("REST request to get BudgetLedgers by criteria: {}", criteria);

        Page<BudgetLedgerDTO> page = budgetLedgerQueryService.findByCriteria(criteria, pageable);
        HttpHeaders headers = PaginationUtil.generatePaginationHttpHeaders(ServletUriComponentsBuilder.fromCurrentRequest(), page);
        return ResponseEntity.ok().headers(headers).body(page.getContent());
    }

    /**
     * {@code GET  /budget-ledgers/count} : count all the budgetLedgers.
     *
     * @param criteria the criteria which the requested entities should match.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the count in body.
     */
    @GetMapping("/count")
    public ResponseEntity<Long> countBudgetLedgers(BudgetLedgerCriteria criteria) {
        LOG.debug("REST request to count BudgetLedgers by criteria: {}", criteria);
        return ResponseEntity.ok().body(budgetLedgerQueryService.countByCriteria(criteria));
    }

    /**
     * {@code GET  /budget-ledgers/:id} : get the "id" budgetLedger.
     *
     * @param id the id of the budgetLedgerDTO to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the budgetLedgerDTO, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<BudgetLedgerDTO> getBudgetLedger(@PathVariable("id") Long id) {
        LOG.debug("REST request to get BudgetLedger : {}", id);
        Optional<BudgetLedgerDTO> budgetLedgerDTO = budgetLedgerService.findOne(id);
        return ResponseUtil.wrapOrNotFound(budgetLedgerDTO);
    }

    /**
     * {@code DELETE  /budget-ledgers/:id} : delete the "id" budgetLedger.
     *
     * @param id the id of the budgetLedgerDTO to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteBudgetLedger(@PathVariable("id") Long id) {
        LOG.debug("REST request to delete BudgetLedger : {}", id);
        budgetLedgerService.delete(id);
        return ResponseEntity.noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
