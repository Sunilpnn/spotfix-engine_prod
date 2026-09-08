package com.divisosoft.spotfix.web.rest;

import com.divisosoft.spotfix.repository.PointTransactionRepository;
import com.divisosoft.spotfix.service.PointTransactionService;
import com.divisosoft.spotfix.service.dto.PointTransactionDTO;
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
 * REST controller for managing {@link com.divisosoft.spotfix.domain.PointTransaction}.
 */
@RestController
@RequestMapping("/api/point-transactions")
public class PointTransactionResource {

    private static final Logger LOG = LoggerFactory.getLogger(PointTransactionResource.class);

    private static final String ENTITY_NAME = "pointTransaction";

    @Value("${jhipster.clientApp.name:spotfix}")
    private String applicationName;

    private final PointTransactionService pointTransactionService;

    private final PointTransactionRepository pointTransactionRepository;

    public PointTransactionResource(
        PointTransactionService pointTransactionService,
        PointTransactionRepository pointTransactionRepository
    ) {
        this.pointTransactionService = pointTransactionService;
        this.pointTransactionRepository = pointTransactionRepository;
    }

    /**
     * {@code POST  /point-transactions} : Create a new pointTransaction.
     *
     * @param pointTransactionDTO the pointTransactionDTO to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new pointTransactionDTO, or with status {@code 400 (Bad Request)} if the pointTransaction has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<PointTransactionDTO> createPointTransaction(@Valid @RequestBody PointTransactionDTO pointTransactionDTO)
        throws URISyntaxException {
        LOG.debug("REST request to save PointTransaction : {}", pointTransactionDTO);
        if (pointTransactionDTO.getId() != null) {
            throw new BadRequestAlertException("A new pointTransaction cannot already have an ID", ENTITY_NAME, "idexists");
        }
        pointTransactionDTO = pointTransactionService.save(pointTransactionDTO);
        return ResponseEntity.created(new URI("/api/point-transactions/" + pointTransactionDTO.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, pointTransactionDTO.getId().toString()))
            .body(pointTransactionDTO);
    }

    /**
     * {@code PUT  /point-transactions/:id} : Updates an existing pointTransaction.
     *
     * @param id the id of the pointTransactionDTO to save.
     * @param pointTransactionDTO the pointTransactionDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated pointTransactionDTO,
     * or with status {@code 400 (Bad Request)} if the pointTransactionDTO is not valid,
     * or with status {@code 500 (Internal Server Error)} if the pointTransactionDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<PointTransactionDTO> updatePointTransaction(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody PointTransactionDTO pointTransactionDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to update PointTransaction : {}, {}", id, pointTransactionDTO);
        if (pointTransactionDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, pointTransactionDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!pointTransactionRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        pointTransactionDTO = pointTransactionService.update(pointTransactionDTO);
        return ResponseEntity.ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, pointTransactionDTO.getId().toString()))
            .body(pointTransactionDTO);
    }

    /**
     * {@code PATCH  /point-transactions/:id} : Partial updates given fields of an existing pointTransaction, field will ignore if it is null
     *
     * @param id the id of the pointTransactionDTO to save.
     * @param pointTransactionDTO the pointTransactionDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated pointTransactionDTO,
     * or with status {@code 400 (Bad Request)} if the pointTransactionDTO is not valid,
     * or with status {@code 404 (Not Found)} if the pointTransactionDTO is not found,
     * or with status {@code 500 (Internal Server Error)} if the pointTransactionDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<PointTransactionDTO> partialUpdatePointTransaction(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody PointTransactionDTO pointTransactionDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to partial update PointTransaction partially : {}, {}", id, pointTransactionDTO);
        if (pointTransactionDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, pointTransactionDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!pointTransactionRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<PointTransactionDTO> result = pointTransactionService.partialUpdate(pointTransactionDTO);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, pointTransactionDTO.getId().toString())
        );
    }

    /**
     * {@code GET  /point-transactions} : get all the Point Transactions.
     *
     * @param pageable the pagination information.
     * @param eagerload flag to eager load entities from relationships (This is applicable for many-to-many).
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of Point Transactions in body.
     */
    @GetMapping("")
    public ResponseEntity<List<PointTransactionDTO>> getAllPointTransactions(
        @org.springdoc.core.annotations.ParameterObject Pageable pageable,
        @RequestParam(name = "eagerload", required = false, defaultValue = "true") boolean eagerload
    ) {
        LOG.debug("REST request to get a page of PointTransactions");
        Page<PointTransactionDTO> page;
        if (eagerload) {
            page = pointTransactionService.findAllWithEagerRelationships(pageable);
        } else {
            page = pointTransactionService.findAll(pageable);
        }
        HttpHeaders headers = PaginationUtil.generatePaginationHttpHeaders(ServletUriComponentsBuilder.fromCurrentRequest(), page);
        return ResponseEntity.ok().headers(headers).body(page.getContent());
    }

    /**
     * {@code GET  /point-transactions/:id} : get the "id" pointTransaction.
     *
     * @param id the id of the pointTransactionDTO to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the pointTransactionDTO, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<PointTransactionDTO> getPointTransaction(@PathVariable("id") Long id) {
        LOG.debug("REST request to get PointTransaction : {}", id);
        Optional<PointTransactionDTO> pointTransactionDTO = pointTransactionService.findOne(id);
        return ResponseUtil.wrapOrNotFound(pointTransactionDTO);
    }

    /**
     * {@code DELETE  /point-transactions/:id} : delete the "id" pointTransaction.
     *
     * @param id the id of the pointTransactionDTO to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deletePointTransaction(@PathVariable("id") Long id) {
        LOG.debug("REST request to delete PointTransaction : {}", id);
        pointTransactionService.delete(id);
        return ResponseEntity.noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
