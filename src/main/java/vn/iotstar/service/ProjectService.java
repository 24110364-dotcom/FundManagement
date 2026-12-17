package vn.iotstar.service;

import java.util.List;

import org.springframework.data.domain.Page;

import vn.iotstar.entity.Project;

public interface ProjectService {

    List<Project> findAll();

    Project findById(Long id);

    Page<Project> search(String keyword, int page);

    void save(Project project);

    void delete(Long id);
}
