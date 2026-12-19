package com.divisosoft.spotfix.service.impl;

import com.divisosoft.spotfix.domain.Department;
import com.divisosoft.spotfix.repository.DepartmentRepository;
import com.divisosoft.spotfix.service.DepartmentService;
import com.divisosoft.spotfix.service.dto.DepartmentDTO;
import com.divisosoft.spotfix.service.mapper.DepartmentMapper;
import java.util.Locale;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.core.env.Environment;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service Implementation for managing {@link com.divisosoft.spotfix.domain.Department}.
 */
@Service
@Transactional
public class DepartmentServiceImpl implements DepartmentService {

    private static final Logger LOG = LoggerFactory.getLogger(DepartmentServiceImpl.class);

    private final DepartmentRepository departmentRepository;

    private final DepartmentMapper departmentMapper;

    private final Environment env;

    public DepartmentServiceImpl(
        DepartmentRepository departmentRepository,
        DepartmentMapper departmentMapper,
        Environment env
    ) {
        this.departmentRepository = departmentRepository;
        this.departmentMapper = departmentMapper;
        this.env = env;
    }

    @Override
    public DepartmentDTO save(DepartmentDTO departmentDTO) {
        LOG.debug("Request to save Department : {}", departmentDTO);
        Department department = departmentMapper.toEntity(departmentDTO);
        department = departmentRepository.save(department);
        return enrichContacts(department, departmentMapper.toDto(department));
    }

    @Override
    public DepartmentDTO update(DepartmentDTO departmentDTO) {
        LOG.debug("Request to update Department : {}", departmentDTO);
        Department department = departmentMapper.toEntity(departmentDTO);
        department = departmentRepository.save(department);
        return enrichContacts(department, departmentMapper.toDto(department));
    }

    @Override
    public Optional<DepartmentDTO> partialUpdate(DepartmentDTO departmentDTO) {
        LOG.debug("Request to partially update Department : {}", departmentDTO);

        return departmentRepository
            .findById(departmentDTO.getId())
            .map(existingDepartment -> {
                departmentMapper.partialUpdate(existingDepartment, departmentDTO);
                return existingDepartment;
            })
            .map(departmentRepository::save)
            .map(department -> enrichContacts(department, departmentMapper.toDto(department)));
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<DepartmentDTO> findOne(Long id) {
        LOG.debug("Request to get Department : {}", id);
        return departmentRepository.findById(id).map(department -> enrichContacts(department, departmentMapper.toDto(department)));
    }

    @Override
    public void delete(Long id) {
        LOG.debug("Request to delete Department : {}", id);
        departmentRepository.deleteById(id);
    }

    public String resolveContactEmail(Department department) {
        return resolveContact(department.getContactEmail(), department.getName(), "EMAIL");
    }

    public String resolveContactPhone(Department department) {
        return resolveContact(department.getContactPhone(), department.getName(), "PHONE");
    }

    private DepartmentDTO enrichContacts(Department department, DepartmentDTO dto) {
        dto.setContactEmail(resolveContactEmail(department));
        dto.setContactPhone(resolveContactPhone(department));
        return dto;
    }

    private String resolveContact(String dbValue, String departmentName, String suffix) {
        if (dbValue != null && !dbValue.isBlank()) {
            return dbValue;
        }

        String normalizedSuffix = suffix.toUpperCase(Locale.ROOT);
        String deptKey = toEnvKey(departmentName) + "_" + normalizedSuffix;
        String adminKey = "ADMINISTRATION_" + normalizedSuffix;

        String value = readEnvValue(deptKey);
        if (value == null) {
            value = readEnvValue(adminKey);
        }
        return value;
    }

    private String readEnvValue(String key) {
        String fromSpring = env.getProperty(key);
        if (fromSpring != null && !fromSpring.isBlank()) {
            return fromSpring.trim();
        }
        String fromOs = System.getenv(key);
        if (fromOs != null && !fromOs.isBlank()) {
            return fromOs.trim();
        }
        return null;
    }

    private String toEnvKey(String departmentName) {
        if (departmentName == null || departmentName.isBlank()) {
            return "ADMINISTRATION";
        }
        return departmentName
            .trim()
            .toUpperCase(Locale.ROOT)
            .replaceAll("[^A-Z0-9]+", "_");
    }
}
