package com.divisosoft.spotfix.service.dto;
import java.io.Serializable;

/**

    DTO for ward-wise governance dashboard statistics.
    */
    public class WardDashboardDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    // Ward information
    private Long wardId;
    private Integer wardNumber;
    private String wardName;

    // Complaint statistics
    private Long totalTickets;
    private Long openTickets;
    private Long underReviewTickets;
    private Long approvedTickets;
    private Long assignedTickets;
    private Long inProgressTickets;
    private Long resolvedTickets;
    private Long rejectedTickets;
    private Long closedTickets;

    // Performance metrics
    private Double resolutionRate;

    public WardDashboardDTO() {
    }

    // Getters and Setters

    public Long getWardId() {
    return wardId;
    }

    public void setWardId(Long wardId) {
    this.wardId = wardId;
    }

    public Integer getWardNumber() {
    return wardNumber;
    }

    public void setWardNumber(Integer wardNumber) {
    this.wardNumber = wardNumber;
    }

    public String getWardName() {
    return wardName;
    }

    public void setWardName(String wardName) {
    this.wardName = wardName;
    }

    public Long getTotalTickets() {
    return totalTickets;
    }

    public void setTotalTickets(Long totalTickets) {
    this.totalTickets = totalTickets;
    }

    public Long getOpenTickets() {
    return openTickets;
    }

    public void setOpenTickets(Long openTickets) {
    this.openTickets = openTickets;
    }

    public Long getUnderReviewTickets() {
    return underReviewTickets;
    }

    public void setUnderReviewTickets(Long underReviewTickets) {
    this.underReviewTickets = underReviewTickets;
    }

    public Long getApprovedTickets() {
    return approvedTickets;
    }

    public void setApprovedTickets(Long approvedTickets) {
    this.approvedTickets = approvedTickets;
    }

    public Long getAssignedTickets() {
    return assignedTickets;
    }

    public void setAssignedTickets(Long assignedTickets) {
    this.assignedTickets = assignedTickets;
    }

    public Long getInProgressTickets() {
    return inProgressTickets;
    }

    public void setInProgressTickets(Long inProgressTickets) {
    this.inProgressTickets = inProgressTickets;
    }

    public Long getResolvedTickets() {
    return resolvedTickets;
    }

    public void setResolvedTickets(Long resolvedTickets) {
    this.resolvedTickets = resolvedTickets;
    }

    public Long getRejectedTickets() {
    return rejectedTickets;
    }

    public void setRejectedTickets(Long rejectedTickets) {
    this.rejectedTickets = rejectedTickets;
    }

    public Long getClosedTickets() {
    return closedTickets;
    }

    public void setClosedTickets(Long closedTickets) {
    this.closedTickets = closedTickets;
    }

    public Double getResolutionRate() {
    return resolutionRate;
    }

    public void setResolutionRate(Double resolutionRate) {
    this.resolutionRate = resolutionRate;
    }
}
