package com.divisosoft.spotfix.web.rest;

import com.divisosoft.spotfix.repository.ProxyDelegationRepository;
import com.divisosoft.spotfix.service.ProxyDelegationQueryService;
import com.divisosoft.spotfix.service.ProxyDelegationService;
import com.divisosoft.spotfix.service.criteria.ProxyDelegationCriteria;
import com.divisosoft.spotfix.service.dto.ProxyDelegationDTO;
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
 * REST controller for managing {@link com.divisosoft.spotfix.domain.ProxyDelegation}.
 */
@RestController
@RequestMapping("/api/proxy-delegations")
public class ProxyDelegationResource {

    private static final Logger LOG = LoggerFactory.getLogger(ProxyDelegationResource.class);

    private static final String ENTITY_NAME = "proxyDelegation";

    @Value("${jhipster.clientApp.name:spotfix}")
    private String applicationName;

    private final ProxyDelegationService proxyDelegationService;

    private final ProxyDelegationRepository proxyDelegationRepository;

    private final ProxyDelegationQueryService proxyDelegationQueryService;

    public ProxyDelegationResource(
        ProxyDelegationService proxyDelegationService,
        ProxyDelegationRepository proxyDelegationRepository,
        ProxyDelegationQueryService proxyDelegationQueryService
    ) {
        this.proxyDelegationService = proxyDelegationService;
        this.proxyDelegationRepository = proxyDelegationRepository;
        this.proxyDelegationQueryService = proxyDelegationQueryService;
    }

    /**
     * {@code POST  /proxy-delegations} : Create a new proxyDelegation.
     *
     * @param proxyDelegationDTO the proxyDelegationDTO to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new proxyDelegationDTO, or with status {@code 400 (Bad Request)} if the proxyDelegation has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<ProxyDelegationDTO> createProxyDelegation(@Valid @RequestBody ProxyDelegationDTO proxyDelegationDTO)
        throws URISyntaxException {
        LOG.debug("REST request to save ProxyDelegation : {}", proxyDelegationDTO);
        if (proxyDelegationDTO.getId() != null) {
            throw new BadRequestAlertException("A new proxyDelegation cannot already have an ID", ENTITY_NAME, "idexists");
        }
        proxyDelegationDTO = proxyDelegationService.save(proxyDelegationDTO);
        return ResponseEntity.created(new URI("/api/proxy-delegations/" + proxyDelegationDTO.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, proxyDelegationDTO.getId().toString()))
            .body(proxyDelegationDTO);
    }

    /**
     * {@code PUT  /proxy-delegations/:id} : Updates an existing proxyDelegation.
     *
     * @param id the id of the proxyDelegationDTO to save.
     * @param proxyDelegationDTO the proxyDelegationDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated proxyDelegationDTO,
     * or with status {@code 400 (Bad Request)} if the proxyDelegationDTO is not valid,
     * or with status {@code 500 (Internal Server Error)} if the proxyDelegationDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<ProxyDelegationDTO> updateProxyDelegation(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody ProxyDelegationDTO proxyDelegationDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to update ProxyDelegation : {}, {}", id, proxyDelegationDTO);
        if (proxyDelegationDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, proxyDelegationDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!proxyDelegationRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        proxyDelegationDTO = proxyDelegationService.update(proxyDelegationDTO);
        return ResponseEntity.ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, proxyDelegationDTO.getId().toString()))
            .body(proxyDelegationDTO);
    }

    /**
     * {@code PATCH  /proxy-delegations/:id} : Partial updates given fields of an existing proxyDelegation, field will ignore if it is null
     *
     * @param id the id of the proxyDelegationDTO to save.
     * @param proxyDelegationDTO the proxyDelegationDTO to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated proxyDelegationDTO,
     * or with status {@code 400 (Bad Request)} if the proxyDelegationDTO is not valid,
     * or with status {@code 404 (Not Found)} if the proxyDelegationDTO is not found,
     * or with status {@code 500 (Internal Server Error)} if the proxyDelegationDTO couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<ProxyDelegationDTO> partialUpdateProxyDelegation(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody ProxyDelegationDTO proxyDelegationDTO
    ) throws URISyntaxException {
        LOG.debug("REST request to partial update ProxyDelegation partially : {}, {}", id, proxyDelegationDTO);
        if (proxyDelegationDTO.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, proxyDelegationDTO.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!proxyDelegationRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<ProxyDelegationDTO> result = proxyDelegationService.partialUpdate(proxyDelegationDTO);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, proxyDelegationDTO.getId().toString())
        );
    }

    /**
     * {@code GET  /proxy-delegations} : get all the Proxy Delegations.
     *
     * @param pageable the pagination information.
     * @param criteria the criteria which the requested entities should match.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of Proxy Delegations in body.
     */
    @GetMapping("")
    public ResponseEntity<List<ProxyDelegationDTO>> getAllProxyDelegations(
        ProxyDelegationCriteria criteria,
        @org.springdoc.core.annotations.ParameterObject Pageable pageable
    ) {
        LOG.debug("REST request to get ProxyDelegations by criteria: {}", criteria);

        Page<ProxyDelegationDTO> page = proxyDelegationQueryService.findByCriteria(criteria, pageable);
        HttpHeaders headers = PaginationUtil.generatePaginationHttpHeaders(ServletUriComponentsBuilder.fromCurrentRequest(), page);
        return ResponseEntity.ok().headers(headers).body(page.getContent());
    }

    /**
     * {@code GET  /proxy-delegations/count} : count all the proxyDelegations.
     *
     * @param criteria the criteria which the requested entities should match.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the count in body.
     */
    @GetMapping("/count")
    public ResponseEntity<Long> countProxyDelegations(ProxyDelegationCriteria criteria) {
        LOG.debug("REST request to count ProxyDelegations by criteria: {}", criteria);
        return ResponseEntity.ok().body(proxyDelegationQueryService.countByCriteria(criteria));
    }

    /**
     * {@code GET  /proxy-delegations/:id} : get the "id" proxyDelegation.
     *
     * @param id the id of the proxyDelegationDTO to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the proxyDelegationDTO, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<ProxyDelegationDTO> getProxyDelegation(@PathVariable("id") Long id) {
        LOG.debug("REST request to get ProxyDelegation : {}", id);
        Optional<ProxyDelegationDTO> proxyDelegationDTO = proxyDelegationService.findOne(id);
        return ResponseUtil.wrapOrNotFound(proxyDelegationDTO);
    }

    /**
     * {@code DELETE  /proxy-delegations/:id} : delete the "id" proxyDelegation.
     *
     * @param id the id of the proxyDelegationDTO to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteProxyDelegation(@PathVariable("id") Long id) {
        LOG.debug("REST request to delete ProxyDelegation : {}", id);
        proxyDelegationService.delete(id);
        return ResponseEntity.noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
