package com.divisosoft.spotfix.service;

import com.divisosoft.spotfix.domain.Ticket;
import com.divisosoft.spotfix.domain.Ward;
import com.divisosoft.spotfix.domain.enumeration.TicketStatus;
import com.divisosoft.spotfix.repository.TicketRepository;
import com.divisosoft.spotfix.repository.WardRepository;
import com.divisosoft.spotfix.service.dto.WardDashboardDTO;

import java.util.Collections;
import java.util.Comparator;
import java.util.EnumMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional(readOnly = true)
public class WardDashboardService {

    private final TicketRepository ticketRepository;
    private final WardRepository wardRepository;

    public WardDashboardService(
        TicketRepository ticketRepository,
        WardRepository wardRepository
    ) {
        this.ticketRepository = ticketRepository;
        this.wardRepository = wardRepository;
    }

    private WardDashboardDTO buildDashboardDTO(
    Ward ward,
    List<Ticket> wardTickets
) {

    Map<TicketStatus, Long> statusCounts = wardTickets.stream()
        .collect(Collectors.groupingBy(
            Ticket::getStatus,
            () -> new EnumMap<>(TicketStatus.class),
            Collectors.counting()
        ));

    long total = wardTickets.size();

    long open = statusCounts.getOrDefault(TicketStatus.OPEN, 0L);
    long underReview = statusCounts.getOrDefault(TicketStatus.UNDER_REVIEW, 0L);
    long approved = statusCounts.getOrDefault(TicketStatus.APPROVED, 0L);
    long assigned = statusCounts.getOrDefault(TicketStatus.ASSIGNED, 0L);
    long inProgress = statusCounts.getOrDefault(TicketStatus.IN_PROGRESS, 0L);
    long resolved = statusCounts.getOrDefault(TicketStatus.RESOLVED, 0L);
    long rejected = statusCounts.getOrDefault(TicketStatus.REJECTED, 0L);
    long closed = statusCounts.getOrDefault(TicketStatus.CLOSED, 0L);

    double resolutionRate = total == 0
        ? 0.0
        : ((resolved + closed) * 100.0) / total;

    WardDashboardDTO dto = new WardDashboardDTO();

    dto.setWardId(ward.getId());
    dto.setWardNumber(ward.getWardNumber());
    dto.setWardName(ward.getName());

    dto.setTotalTickets(total);
    dto.setOpenTickets(open);
    dto.setUnderReviewTickets(underReview);
    dto.setApprovedTickets(approved);
    dto.setAssignedTickets(assigned);
    dto.setInProgressTickets(inProgress);
    dto.setResolvedTickets(resolved);
    dto.setRejectedTickets(rejected);
    dto.setClosedTickets(closed);

    dto.setResolutionRate(resolutionRate);

    return dto;
}

    public List<WardDashboardDTO> getAllWardDashboard() {

        // 1. Fetch active tickets belonging to a ward
        List<Ticket> tickets = ticketRepository.findAll()
            .stream()
            .filter(ticket -> !Boolean.TRUE.equals(ticket.getDeleted()))
            .filter(ticket -> ticket.getWard() != null)
            .filter(ticket -> ticket.getWard().getId() != null)
            .toList();

        // 2. Group tickets by ward ID
        Map<Long, List<Ticket>> ticketsByWard =
            tickets.stream()
                .collect(Collectors.groupingBy(
                    ticket -> ticket.getWard().getId()
                ));

        // 3. Fetch all wards
        List<Ward> wards = wardRepository.findAll();

        // 4. Generate dashboard for every ward
      return wards.stream()
    .map(ward -> {

        List<Ticket> wardTickets = ticketsByWard.getOrDefault(
            ward.getId(),
            //Collections.emptyList()
            List.of()
        );

        return buildDashboardDTO(ward, wardTickets);
    })
    .sorted(Comparator.comparing(WardDashboardDTO::getWardNumber))
    .toList();
}
    public Optional<WardDashboardDTO> getWardDashboardById(Long wardId) {

    return wardRepository.findById(wardId)
        .map(ward -> {

            List<Ticket> wardTickets = ticketRepository.findAll()
                .stream()
                .filter(ticket -> Boolean.FALSE.equals(ticket.getDeleted()))
                .filter(ticket -> ticket.getWard() != null
                    && Objects.equals(ticket.getWard().getId(), wardId))
                .toList();

            return buildDashboardDTO(ward, wardTickets);
        });
}
}