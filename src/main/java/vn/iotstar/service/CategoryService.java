package vn.iotstar.service;

import java.util.List;

import org.springframework.data.domain.Page;

import vn.iotstar.entity.Category;

public interface CategoryService {

    List<Category> findAll();

    Category findById(Long id);

    Page<Category> search(String keyword, int page);

    void save(Category category);

    void delete(Long id);
}
