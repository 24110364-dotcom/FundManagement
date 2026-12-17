package vn.iotstar.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import vn.iotstar.entity.Project;

public interface ProjectRepository
        extends JpaRepository<Project, Long> {

    Page<Project> findByProjectNameContainingIgnoreCaseOrProjectCodeContainingIgnoreCase(
            String name, String code, Pageable pageable);

    boolean existsByProjectCode(String projectCode);

    boolean existsByCategory_CategoryId(Long categoryId);
}
