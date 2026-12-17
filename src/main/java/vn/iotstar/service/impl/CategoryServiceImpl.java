
package vn.iotstar.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import vn.iotstar.entity.Category;
import vn.iotstar.repository.CategoryRepository;
import vn.iotstar.repository.ProjectRepository;
import vn.iotstar.service.CategoryService;

@Service
public class CategoryServiceImpl implements CategoryService {

    @Autowired
    private CategoryRepository categoryRepository;

    @Autowired
    private ProjectRepository projectRepository;

    @Override
    public List<Category> findAll() {
        return categoryRepository.findAll(
                Sort.by("categoryName").ascending());
    }

    @Override
    public Category findById(Long id) {
        return categoryRepository.findById(id).orElse(null);
    }

    @Override
    public Page<Category> search(String keyword, int page) {

        PageRequest pageable = PageRequest.of(
                Math.max(page, 0),
                10,
                Sort.by("categoryId").descending());

        if (keyword == null || keyword.isBlank()) {
            return categoryRepository.findAll(pageable);
        }

        return categoryRepository
                .findByCategoryNameContainingIgnoreCaseOrCategoryCodeContainingIgnoreCase(
                        keyword.trim(),
                        keyword.trim(),
                        pageable);
    }

    @Override
    @Transactional
    public void save(Category category) {

        if (category.getCategoryCode() == null
                || category.getCategoryCode().isBlank()) {
            throw new IllegalArgumentException(
                    "Vui lòng nhập mã danh mục!");
        }

        if (category.getCategoryName() == null
                || category.getCategoryName().isBlank()) {
            throw new IllegalArgumentException(
                    "Vui lòng nhập tên danh mục!");
        }

        category.setCategoryCode(
                category.getCategoryCode().trim());

        category.setCategoryName(
                category.getCategoryName().trim());

        if (category.getCategoryCode().length() > 50
                || category.getCategoryName().length() > 150
                || (category.getDescription() != null
                && category.getDescription().length() > 500)) {
            throw new IllegalArgumentException(
                    "Thông tin danh mục vượt quá độ dài cho phép!");
        }

        if (category.getCategoryId() == null) {

            if (categoryRepository.existsByCategoryCode(
                    category.getCategoryCode())) {

                throw new IllegalArgumentException(
                        "Mã danh mục đã tồn tại!");
            }

        } else {

            Category oldCategory =
                    findById(category.getCategoryId());

            if (oldCategory == null) {
                throw new IllegalArgumentException(
                        "Danh mục không tồn tại!");
            }

            if (!oldCategory.getCategoryCode()
                    .equalsIgnoreCase(category.getCategoryCode())
                    && categoryRepository.existsByCategoryCode(
                            category.getCategoryCode())) {

                throw new IllegalArgumentException(
                        "Mã danh mục đã tồn tại!");
            }
        }

        categoryRepository.save(category);
    }

    @Override
    @Transactional
    public void delete(Long id) {

        if (!categoryRepository.existsById(id)) {
            throw new IllegalArgumentException(
                    "Danh mục không tồn tại!");
        }

        if (projectRepository.existsByCategory_CategoryId(id)) {
            throw new IllegalArgumentException(
                    "Không thể xóa danh mục đang chứa Project!");
        }

        categoryRepository.deleteById(id);
    }
}

