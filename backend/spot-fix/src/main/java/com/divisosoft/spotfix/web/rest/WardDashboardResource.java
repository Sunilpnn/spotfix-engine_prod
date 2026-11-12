package com.divisosoft.spotfix.web.rest;
import com.divisosoft.spotfix.service.WardDashboardService;
import com.divisosoft.spotfix.service.dto.WardDashboardDTO;

import tech.jhipster.web.util.ResponseUtil;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/ward-dashboard")

public class WardDashboardResource {

    private final WardDashboardService wardDashboardService;
    private static final Logger log = LoggerFactory.getLogger(WardDashboardResource.class);

    public WardDashboardResource(WardDashboardService wardDashboardService){
        this.wardDashboardService = wardDashboardService;
    }                                                       
    
    /**
     * GET /api/ward-dashboard
     * Get dashboard statistics for all wards.
     */
    
    @GetMapping
    public ResponseEntity<List<WardDashboardDTO>> getAllWardDashboard() {
        log.debug("REST request to get dashboard statistics for all wards");
        List<WardDashboardDTO> wardDashboardList = wardDashboardService.getAllWardDashboard();
        return ResponseEntity.ok().body(wardDashboardList);
    }
    @GetMapping("/ward/{wardId}")
public ResponseEntity<WardDashboardDTO>getWardDashboardByWardId(@PathVariable Long wardId ){
    
    log.debug("REST request to get dashboard statistics for ward with ID: {}", wardId);
    
   return  ResponseUtil.wrapOrNotFound(wardDashboardService.getWardDashboardById(wardId));
}
}
