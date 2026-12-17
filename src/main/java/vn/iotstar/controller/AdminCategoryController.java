
package vn.iotstar.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;

import vn.iotstar.entity.Category;
import vn.iotstar.service.CategoryService;

@Controller
@RequestMapping("/admin/categories")
public class AdminCategoryController {

    @Autowired
    private CategoryService categoryService;

    private boolean isAdmin(HttpSession session) {
        return session.getAttribute("user") != null
                && "ADMIN".equals(session.getAttribute("role"));
    }

    // Danh sach, tim kiem va phan trang
    @GetMapping
    public String list(
            @RequestParam(defaultValue = "") String keyword,
            @RequestParam(defaultValue = "0") int page,
            HttpSession session,
            Model model) {

        if (!isAdmin(session)) {
            return "redirect:/login";
        }

        Page<Category> categoryPage =
                categoryService.search(keyword, page);

        model.addAttribute("categories",
                categoryPage.getContent());

        model.addAttribute("currentPage",
                categoryPage.getNumber());

        model.addAttribute("totalPages",
                categoryPage.getTotalPages());

        model.addAttribute("totalItems",
                categoryPage.getTotalElements());

        model.addAttribute("keyword", keyword);

        return "admin/categories";
    }

    // Hien thi form them danh muc
    @GetMapping("/add")
    public String add(
            HttpSession session,
            Model model) {

        if (!isAdmin(session)) {
            return "redirect:/login";
        }

        model.addAttribute("category", new Category());

        return "admin/category-form";
    }

    // Hien thi form sua danh muc
    @GetMapping("/edit/{id}")
    public String edit(
            @PathVariable("id") Long id,
            HttpSession session,
            Model model) {

        if (!isAdmin(session)) {
            return "redirect:/login";
        }

        Category category = categoryService.findById(id);

        if (category == null) {
            return "redirect:/admin/categories";
        }

        model.addAttribute("category", category);

        return "admin/category-form";
    }

    // Luu danh muc
    @PostMapping("/save")
    public String save(
            @ModelAttribute("category") Category category,
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes) {

        if (!isAdmin(session)) {
            return "redirect:/login";
        }

        try {

            categoryService.save(category);

            redirectAttributes.addFlashAttribute(
                    "success", "Lưu danh mục thành công!");

            return "redirect:/admin/categories";

        } catch (IllegalArgumentException e) {

            model.addAttribute("error", e.getMessage());

            return "admin/category-form";
        }
    }

    // Xoa danh muc
    @PostMapping("/delete/{id}")
    public String delete(
            @PathVariable("id") Long id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!isAdmin(session)) {
            return "redirect:/login";
        }

        try {

            categoryService.delete(id);

            redirectAttributes.addFlashAttribute(
                    "success", "Xóa danh mục thành công!");

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());
        }

        return "redirect:/admin/categories";
    }
}

