package com.divisosoft.spotfix.web.rest;
import com.divisosoft.spotfix.service.WardDashboardService;
import com.divisosoft.spotfix.service.dto.WardDashboardDTO;

import java.util.List;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/ward-dashboard")

public class WardDashboardResource {

    private final WardDashboardService wardDashboardService;
    public WardDashboardResource(WardDashboardService wardDashboardService){
        this.wardDashboardService = wardDashboardService;
    }                                                       
    
    /**
     * GET /api/ward-dashboard
     * Get dashboard statistics for all wards.
     */
    
    @GetMapping
    public List<WardDashboardDTO> getAllWardDashboard() {
        return wardDashboardService.getAllWardDashBoard();
    }
}
