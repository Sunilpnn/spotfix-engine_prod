package com.divisosoft.spotfix.service.impl;
import com.divisosoft.spotfix.domain.enumeration.TicketCategory;
import com.divisosoft.spotfix.domain.Department;
import com.divisosoft.spotfix.domain.Ticket;
import com.divisosoft.spotfix.repository.DepartmentRepository;
import com.divisosoft.spotfix.repository.TicketRepository;
import com.divisosoft.spotfix.service.TicketService;
import com.divisosoft.spotfix.service.dto.DepartmentDTO;
import com.divisosoft.spotfix.service.dto.TicketDTO;
import com.divisosoft.spotfix.service.mapper.TicketMapper;
import java.util.Locale;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service Implementation for managing {@link com.divisosoft.spotfix.domain.Ticket}.
 */
@Service
@Transactional
public class TicketServiceImpl implements TicketService {

    private static final Logger LOG = LoggerFactory.getLogger(TicketServiceImpl.class);

    private final TicketRepository ticketRepository;

    private final TicketMapper ticketMapper;

    private final DepartmentRepository departmentRepository;

    private final DepartmentServiceImpl departmentServiceImpl;

    public TicketServiceImpl(
        TicketRepository ticketRepository,
        TicketMapper ticketMapper,
        DepartmentRepository departmentRepository,
        DepartmentServiceImpl departmentServiceImpl
    ) {
        this.ticketRepository = ticketRepository;
        this.ticketMapper = ticketMapper;
        this.departmentRepository = departmentRepository;
        this.departmentServiceImpl = departmentServiceImpl;
    }

    @Override
    public TicketDTO save(TicketDTO ticketDTO) {
        LOG.debug("Request to save Ticket : {}", ticketDTO);
        Department department = resolveAndValidateDepartment(ticketDTO);

        Ticket ticket = ticketMapper.toEntity(ticketDTO);
        ticket.setAssignedDepartment(department);

        ticket = ticketRepository.save(ticket);

        String deptEmail = departmentServiceImpl.resolveContactEmail(department);
        String deptPhone = departmentServiceImpl.resolveContactPhone(department);
        LOG.debug(
            "Assigned department {} (email={}, phone={}) to ticket {}",
            department.getName(),
            deptEmail,
            deptPhone,
            ticket.getId()
        );

        return ticketMapper.toDto(ticket);
    }

    @Override
    public TicketDTO update(TicketDTO ticketDTO) {
        LOG.debug("Request to update Ticket : {}", ticketDTO);
        Department department = resolveAndValidateDepartment(ticketDTO);

        Ticket ticket = ticketMapper.toEntity(ticketDTO);
        ticket.setAssignedDepartment(department);

        ticket = ticketRepository.save(ticket);
        return ticketMapper.toDto(ticket);
    }

    @Override
    public Optional<TicketDTO> partialUpdate(TicketDTO ticketDTO) {
        LOG.debug("Request to partially update Ticket : {}", ticketDTO);

        return ticketRepository
            .findById(ticketDTO.getId())
            .map(existingTicket -> {
                ticketMapper.partialUpdate(existingTicket, ticketDTO);
                if (hasDepartmentRoutingInput(ticketDTO)) {
                    existingTicket.setAssignedDepartment(resolveAndValidateDepartment(ticketDTO));
                }
                return existingTicket;
            })
            .map(ticketRepository::save)
            .map(ticketMapper::toDto);
    }

    public Page<TicketDTO> findAllWithEagerRelationships(Pageable pageable) {
        return ticketRepository.findAllWithEagerRelationships(pageable).map(ticketMapper::toDto);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<TicketDTO> findOne(Long id) {
        LOG.debug("Request to get Ticket : {}", id);
        return ticketRepository.findOneWithEagerRelationships(id).map(ticketMapper::toDto);
    }

    @Override
    public void delete(Long id) {
        LOG.debug("Request to delete Ticket : {}", id);
        ticketRepository.deleteById(id);
    }

    private Long extractDepartmentId(TicketDTO ticketDTO) {
        DepartmentDTO assigned = ticketDTO.getAssignedDepartment();
        return assigned != null ? assigned.getId() : null;
    }

    private boolean hasDepartmentRoutingInput(TicketDTO ticketDTO) {
        return extractDepartmentId(ticketDTO) != null || ticketDTO.getCategory() != null;
    }

    private String resolveDepartmentNameFromTicket(TicketDTO ticketDTO) {
        String mapped = mapCategoryToDepartmentName(ticketDTO.getCategory());
        if (!"Administration".equals(mapped)) {
            return mapped;
        }

        String combinedText = (
            (ticketDTO.getTitle() != null ? ticketDTO.getTitle() : "") +
                " " +
                (ticketDTO.getDescription() != null ? ticketDTO.getDescription() : "")
        ).trim();

        return combinedText.isEmpty() ? "Administration" : mapCategoryToDepartmentName(combinedText);
    }

    private Department resolveAndValidateDepartment(TicketDTO ticketDTO) {
        Long departmentId = extractDepartmentId(ticketDTO);
        Department department;

        if (departmentId != null) {
            department = departmentRepository
                .findById(departmentId)
                .orElseThrow(() -> new IllegalArgumentException("Invalid department ID: " + departmentId));
        } else {
            String deptName = resolveDepartmentNameFromTicket(ticketDTO);
            department = departmentRepository
                .findByNameIgnoreCase(deptName)
                .orElseThrow(() -> new IllegalArgumentException("Department not found: " + deptName));
        }

        if (Boolean.FALSE.equals(department.getActive())) {
            throw new IllegalStateException("Department is inactive: " + department.getName());
        }

        return department;
    }

    private String mapCategoryToDepartmentName(Object category) {
        if (category == null) {
            return "Administration";
        }

        if (category instanceof TicketCategory enumCategory) {
            return switch (enumCategory) {
                case WATER_SUPPLY -> "Water";
                case ELECTRICITY, STREET_LIGHT -> "KSEB";
                case ROAD_DAMAGE, DRAINAGE, PUBLIC_INFRASTRUCTURE -> "Engineering";
                case GARBAGE, HEALTH_AND_SANITATION -> "Sanitation";
                case TREE -> "Forest";
                case OTHER -> "Administration";
            };
        }

        String value = category.toString().trim().toLowerCase(Locale.ROOT);

        // 1. WATER_SUPPLY -> Water
        if (
            containsAny(
                value,
                "water_supply",
                "water_leakage",
                "water",
                "leak",
                "pipe",
                "tap",
                "വെള്ളം",
                "കുടിവെള്ളം",
                "പൈപ്പ്",
                "पानी",
                "पाइप"
            )
        ) {
            return "Water";
        }

        // 2. ELECTRICITY & STREET_LIGHT -> KSEB
        if (
            containsAny(
                value,
                "electricity",
                "street_light",
                "streetlight",
                "kseb",
                "power",
                "transformer",
                "voltage",
                "wire",
                "വൈദ്യുതി",
                "കറണ്ട്",
                "തെരുവുവിളക്ക്",
                "बिजली",
                "लाइट",
                "ट्रांसफार्मर"
            )
        ) {
            return "KSEB";
        }

        // 3. ROAD_DAMAGE, DRAINAGE, PUBLIC_INFRASTRUCTURE -> Engineering
        if (
            containsAny(
                value,
                "road_damage",
                "drainage",
                "public_infrastructure",
                "engineering",
                "roads",
                "pothole",
                "bridge",
                "infrastructure",
                "pwd",
                "റോഡ്",
                "ഓട",
                "പാലം",
                "എഞ്ചിനീയറിംഗ്",
                "सड़क",
                "नाली",
                "पुल",
                "इंजीनियरिंग"
            )
        ) {
            return "Engineering";
        }

        // 4. GARBAGE & HEALTH_AND_SANITATION -> Sanitation
        if (
            containsAny(
                value,
                "garbage",
                "health_and_sanitation",
                "sanitation",
                "waste",
                "hygiene",
                "mosquito",
                "മാലിന്യം",
                "ശുചിത്വം",
                "ശുചീകരണം",
                "കൊതുക്",
                "कचरा",
                "सफाई",
                "स्वच्छता",
                "मच्छर"
            )
        ) {
            return "Sanitation";
        }

        // 5. TREE -> Forest
        if (
            containsAny(
                value,
                "tree",
                "forest",
                "wildlife",
                "elephant",
                "fallen_tree",
                "വനം",
                "കാട്",
                "ആന",
                "മരം",
                "वन",
                "जंगल",
                "हाथी",
                "पेड़"
            )
        ) {
            return "Forest";
        }

        // 6. OTHER (or unknown) -> Administration
        return "Administration";
    }

    private boolean containsAny(String text, String... keywords) {
        for (String keyword : keywords) {
            if (text.contains(keyword)) {
                return true;
            }
        }
        return false;
    }
}
