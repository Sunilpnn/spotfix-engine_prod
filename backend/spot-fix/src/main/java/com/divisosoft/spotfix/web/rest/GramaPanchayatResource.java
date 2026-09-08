package com.divisosoft.spotfix.web.rest;

import com.divisosoft.spotfix.repository.GramaPanchayatRepository;
import com.divisosoft.spotfix.service.GramaPanchayatService;
import com.divisosoft.spotfix.service.dto.GramaPanchayatDTO;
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
 * REST controller for managing {@link com.divisosoft.spotfix.domain.GramaPanchayat}.
 */
@RestController
@RequestMapping("/api/grama-panchayats")
public class GramaPanchayatResource {

    private static final Logger LOG = LoggerFactory.getLogger(GramaPanchayatResource.class);

    private static final String ENTITY_NAME = "gramaPanchayat";

    @Value("${jhipster.clientApp.name:spotfix}")
    private String applicationName;

    private final GramaPanchayatService gramaPanchayatService;

    private final GramaPanchayatRepository gramaPanchayatRepository;

    public GramaPanchayatResource(GramaPanchayatService gramaPanchayatService, GramaPanchayatRepository gramaPanchayatRepository) {
        this.gramaPanchayatService = gramaPanchayatService;
        this.gramaPanchayatRepository = gramaPanchayatRepository;
    }

    /**
     * {@code POST  /grama-panchayats} : Create a new gramaPanchayat.
     *
     * @param gramaPanchayatDTO the gramaPanchayatDTO to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new gramaPanchayatDTO, or with status {@code 400 (Bad Request)} if the gramaPanchayat has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<GramaPanchayatDTO> createGramaPanchayat(@Valid @RequestBody GramaPanchayatDTO gramaPanchayatDTO)
        throws URISyntaxException {
        LOG.debug("REST request to save GramaPanchayat : {}", gramaPanchayatDTO);
        if (gramaPanchayatDTO.getId() != null) {
            throw new BadRequestAlertException("A new gramaPanchayat cannot already have an ID", ENTITY_NAME, "idexists");
        }
        gramaPanchayatDTO = gramaPanchayatService.save(gramaPanchayatDTO);
        return ResponseEntity.created(new URI("/api/grama-panchayats/" + gramaPanchayatDTO.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, gramaPanchayatDTO.getId().toString()))
            .body(gramaPanchayatDTO);
    }

    /**
     * {@code PUT  /grama-panchayats/:id} : Updates an existing gramaPanchayat.
     *
     * @param id the id of the gramaPanchayatDTO to save.
     * @param gramaPanchayatDTO the gramaPanchayatDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated gramaPanchayatDTO,
     * or with status {@code 400 (Bad Request)} if the gramaPanchayatDTO is not valid,
     * or with status {@code 500 (Internal Server Error)} if the gramaPanchayatDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<GramaPanchayatDTO> updateGramaPanchayat(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody GramaPanchayatDTO gramaPanchayatDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to update GramaPanchayat : {}, {}", id, gramaPanchayatDTO);
        if (gramaPanchayatDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, gramaPanchayatDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!gramaPanchayatRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        gramaPanchayatDTO = gramaPanchayatService.update(gramaPanchayatDTO);
        return ResponseEntity.ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, gramaPanchayatDTO.getId().toString()))
            .body(gramaPanchayatDTO);
    }

    /**
     * {@code PATCH  /grama-panchayats/:id} : Partial updates given fields of an existing gramaPanchayat, field will ignore if it is null
     *
     * @param id the id of the gramaPanchayatDTO to save.
     * @param gramaPanchayatDTO the gramaPanchayatDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated gramaPanchayatDTO,
     * or with status {@code 400 (Bad Request)} if the gramaPanchayatDTO is not valid,
     * or with status {@code 404 (Not Found)} if the gramaPanchayatDTO is not found,
     * or with status {@code 500 (Internal Server Error)} if the gramaPanchayatDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<GramaPanchayatDTO> partialUpdateGramaPanchayat(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody GramaPanchayatDTO gramaPanchayatDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to partial update GramaPanchayat partially : {}, {}", id, gramaPanchayatDTO);
        if (gramaPanchayatDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, gramaPanchayatDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!gramaPanchayatRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<GramaPanchayatDTO> result = gramaPanchayatService.partialUpdate(gramaPanchayatDTO);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, gramaPanchayatDTO.getId().toString())
        );
    }

    /**
     * {@code GET  /grama-panchayats} : get all the Grama Panchayats.
     *
     * @param pageable the pagination information.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of Grama Panchayats in body.
     */
    @GetMapping("")
    public ResponseEntity<List<GramaPanchayatDTO>> getAllGramaPanchayats(
        @org.springdoc.core.annotations.ParameterObject Pageable pageable
    ) {
        LOG.debug("REST request to get a page of GramaPanchayats");
        Page<GramaPanchayatDTO> page = gramaPanchayatService.findAll(pageable);
        HttpHeaders headers = PaginationUtil.generatePaginationHttpHeaders(ServletUriComponentsBuilder.fromCurrentRequest(), page);
        return ResponseEntity.ok().headers(headers).body(page.getContent());
    }

    /**
     * {@code GET  /grama-panchayats/:id} : get the "id" gramaPanchayat.
     *
     * @param id the id of the gramaPanchayatDTO to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the gramaPanchayatDTO, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<GramaPanchayatDTO> getGramaPanchayat(@PathVariable("id") Long id) {
        LOG.debug("REST request to get GramaPanchayat : {}", id);
        Optional<GramaPanchayatDTO> gramaPanchayatDTO = gramaPanchayatService.findOne(id);
        return ResponseUtil.wrapOrNotFound(gramaPanchayatDTO);
    }

    /**
     * {@code DELETE  /grama-panchayats/:id} : delete the "id" gramaPanchayat.
     *
     * @param id the id of the gramaPanchayatDTO to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteGramaPanchayat(@PathVariable("id") Long id) {
        LOG.debug("REST request to delete GramaPanchayat : {}", id);
        gramaPanchayatService.delete(id);
        return ResponseEntity.noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
