
package vn.iotstar.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import vn.iotstar.entity.Project;
import vn.iotstar.repository.ProjectRepository;
import vn.iotstar.repository.CategoryRepository;
import vn.iotstar.repository.FundTaskRepository;
import vn.iotstar.service.ProjectService;

@Service
public class ProjectServiceImpl implements ProjectService {

    @Autowired
    private ProjectRepository projectRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    @Autowired
    private FundTaskRepository taskRepository;

    @Override
    public List<Project> findAll() {
        return projectRepository.findAll(
                Sort.by("projectName").ascending());
    }

    @Override
    public Project findById(Long id) {
        return projectRepository.findById(id).orElse(null);
    }

    @Override
    public Page<Project> search(String keyword, int page) {

        PageRequest pageable = PageRequest.of(
                Math.max(page, 0),
                10,
                Sort.by("projectId").descending());

        if (keyword == null || keyword.isBlank()) {
            return projectRepository.findAll(pageable);
        }

        return projectRepository
                .findByProjectNameContainingIgnoreCaseOrProjectCodeContainingIgnoreCase(
                        keyword.trim(),
                        keyword.trim(),
                        pageable);
    }

    @Override
    @Transactional
    public void save(Project project) {

        if (project.getProjectCode() == null
                || project.getProjectCode().isBlank()) {
            throw new IllegalArgumentException(
                    "Vui lòng nhập mã Project!");
        }

        if (project.getProjectName() == null
                || project.getProjectName().isBlank()) {
            throw new IllegalArgumentException(
                    "Vui lòng nhập tên Project!");
        }

        if (project.getCategory() == null
                || project.getCategory().getCategoryId() == null
                || !categoryRepository.existsById(
                        project.getCategory().getCategoryId())) {

            throw new IllegalArgumentException(
                    "Vui lòng chọn Category hợp lệ!");
        }

        project.setCategory(categoryRepository.findById(
                project.getCategory().getCategoryId()).orElseThrow());

        project.setProjectCode(
                project.getProjectCode().trim());

        project.setProjectName(
                project.getProjectName().trim());

        if (project.getProjectCode().length() > 50
                || project.getProjectName().length() > 150
                || (project.getDescription() != null
                && project.getDescription().length() > 500)) {

            throw new IllegalArgumentException(
                    "Thông tin Project vượt quá độ dài cho phép!");
        }

        if (project.getProjectId() == null) {

            if (projectRepository.existsByProjectCode(
                    project.getProjectCode())) {

                throw new IllegalArgumentException(
                        "Mã Project đã tồn tại!");
            }

        } else {

            Project oldProject =
                    findById(project.getProjectId());

            if (oldProject == null) {
                throw new IllegalArgumentException(
                        "Project không tồn tại!");
            }

            if (!oldProject.getProjectCode()
                    .equalsIgnoreCase(project.getProjectCode())
                    && projectRepository.existsByProjectCode(
                            project.getProjectCode())) {

                throw new IllegalArgumentException(
                        "Mã Project đã tồn tại!");
            }
        }

        projectRepository.save(project);
    }

    @Override
    @Transactional
    public void delete(Long id) {

        if (!projectRepository.existsById(id)) {
            throw new IllegalArgumentException(
                    "Project không tồn tại!");
        }

        if (taskRepository.existsByProject_ProjectId(id)) {
            throw new IllegalArgumentException(
                    "Không thể xóa Project đang chứa nhiệm vụ!");
        }

        projectRepository.deleteById(id);
    }
}
