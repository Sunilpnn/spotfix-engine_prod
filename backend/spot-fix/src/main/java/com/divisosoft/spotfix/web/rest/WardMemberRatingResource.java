package com.divisosoft.spotfix.web.rest;

import com.divisosoft.spotfix.repository.WardMemberRatingRepository;
import com.divisosoft.spotfix.service.WardMemberRatingQueryService;
import com.divisosoft.spotfix.service.WardMemberRatingService;
import com.divisosoft.spotfix.service.criteria.WardMemberRatingCriteria;
import com.divisosoft.spotfix.service.dto.WardMemberRatingDTO;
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
 * REST controller for managing {@link com.divisosoft.spotfix.domain.WardMemberRating}.
 */
@RestController
@RequestMapping("/api/ward-member-ratings")
public class WardMemberRatingResource {

    private static final Logger LOG = LoggerFactory.getLogger(WardMemberRatingResource.class);

    private static final String ENTITY_NAME = "wardMemberRating";

    @Value("${jhipster.clientApp.name:spotfix}")
    private String applicationName;

    private final WardMemberRatingService wardMemberRatingService;

    private final WardMemberRatingRepository wardMemberRatingRepository;

    private final WardMemberRatingQueryService wardMemberRatingQueryService;

    public WardMemberRatingResource(
        WardMemberRatingService wardMemberRatingService,
        WardMemberRatingRepository wardMemberRatingRepository,
        WardMemberRatingQueryService wardMemberRatingQueryService
    ) {
        this.wardMemberRatingService = wardMemberRatingService;
        this.wardMemberRatingRepository = wardMemberRatingRepository;
        this.wardMemberRatingQueryService = wardMemberRatingQueryService;
    }

    /**
     * {@code POST  /ward-member-ratings} : Create a new wardMemberRating.
     *
     * @param wardMemberRatingDTO the wardMemberRatingDTO to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new wardMemberRatingDTO, or with status {@code 400 (Bad Request)} if the wardMemberRating has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<WardMemberRatingDTO> createWardMemberRating(@Valid @RequestBody WardMemberRatingDTO wardMemberRatingDTO)
        throws URISyntaxException {
        LOG.debug("REST request to save WardMemberRating : {}", wardMemberRatingDTO);
        if (wardMemberRatingDTO.getId() != null) {
            throw new BadRequestAlertException("A new wardMemberRating cannot already have an ID", ENTITY_NAME, "idexists");
        }
        wardMemberRatingDTO = wardMemberRatingService.save(wardMemberRatingDTO);
        return ResponseEntity.created(new URI("/api/ward-member-ratings/" + wardMemberRatingDTO.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, wardMemberRatingDTO.getId().toString()))
            .body(wardMemberRatingDTO);
    }

    /**
     * {@code PUT  /ward-member-ratings/:id} : Updates an existing wardMemberRating.
     *
     * @param id the id of the wardMemberRatingDTO to save.
     * @param wardMemberRatingDTO the wardMemberRatingDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated wardMemberRatingDTO,
     * or with status {@code 400 (Bad Request)} if the wardMemberRatingDTO is not valid,
     * or with status {@code 500 (Internal Server Error)} if the wardMemberRatingDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<WardMemberRatingDTO> updateWardMemberRating(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody WardMemberRatingDTO wardMemberRatingDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to update WardMemberRating : {}, {}", id, wardMemberRatingDTO);
        if (wardMemberRatingDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, wardMemberRatingDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!wardMemberRatingRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        wardMemberRatingDTO = wardMemberRatingService.update(wardMemberRatingDTO);
        return ResponseEntity.ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, wardMemberRatingDTO.getId().toString()))
            .body(wardMemberRatingDTO);
    }

    /**
     * {@code PATCH  /ward-member-ratings/:id} : Partial updates given fields of an existing wardMemberRating, field will ignore if it is null
     *
     * @param id the id of the wardMemberRatingDTO to save.
     * @param wardMemberRatingDTO the wardMemberRatingDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated wardMemberRatingDTO,
     * or with status {@code 400 (Bad Request)} if the wardMemberRatingDTO is not valid,
     * or with status {@code 404 (Not Found)} if the wardMemberRatingDTO is not found,
     * or with status {@code 500 (Internal Server Error)} if the wardMemberRatingDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<WardMemberRatingDTO> partialUpdateWardMemberRating(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody WardMemberRatingDTO wardMemberRatingDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to partial update WardMemberRating partially : {}, {}", id, wardMemberRatingDTO);
        if (wardMemberRatingDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, wardMemberRatingDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!wardMemberRatingRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<WardMemberRatingDTO> result = wardMemberRatingService.partialUpdate(wardMemberRatingDTO);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, wardMemberRatingDTO.getId().toString())
        );
    }

    /**
     * {@code GET  /ward-member-ratings} : get all the Ward Member Ratings.
     *
     * @param pageable the pagination information.
     * @param criteria the criteria which the requested entities should match.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of Ward Member Ratings in body.
     */
    @GetMapping("")
    public ResponseEntity<List<WardMemberRatingDTO>> getAllWardMemberRatings(
        WardMemberRatingCriteria criteria,
        @org.springdoc.core.annotations.ParameterObject Pageable pageable
    ) {
        LOG.debug("REST request to get WardMemberRatings by criteria: {}", criteria);

        Page<WardMemberRatingDTO> page = wardMemberRatingQueryService.findByCriteria(criteria, pageable);
        HttpHeaders headers = PaginationUtil.generatePaginationHttpHeaders(ServletUriComponentsBuilder.fromCurrentRequest(), page);
        return ResponseEntity.ok().headers(headers).body(page.getContent());
    }

    /**
     * {@code GET  /ward-member-ratings/count} : count all the wardMemberRatings.
     *
     * @param criteria the criteria which the requested entities should match.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the count in body.
     */
    @GetMapping("/count")
    public ResponseEntity<Long> countWardMemberRatings(WardMemberRatingCriteria criteria) {
        LOG.debug("REST request to count WardMemberRatings by criteria: {}", criteria);
        return ResponseEntity.ok().body(wardMemberRatingQueryService.countByCriteria(criteria));
    }

    /**
     * {@code GET  /ward-member-ratings/:id} : get the "id" wardMemberRating.
     *
     * @param id the id of the wardMemberRatingDTO to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the wardMemberRatingDTO, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<WardMemberRatingDTO> getWardMemberRating(@PathVariable("id") Long id) {
        LOG.debug("REST request to get WardMemberRating : {}", id);
        Optional<WardMemberRatingDTO> wardMemberRatingDTO = wardMemberRatingService.findOne(id);
        return ResponseUtil.wrapOrNotFound(wardMemberRatingDTO);
    }

    /**
     * {@code DELETE  /ward-member-ratings/:id} : delete the "id" wardMemberRating.
     *
     * @param id the id of the wardMemberRatingDTO to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteWardMemberRating(@PathVariable("id") Long id) {
        LOG.debug("REST request to delete WardMemberRating : {}", id);
        wardMemberRatingService.delete(id);
        return ResponseEntity.noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
