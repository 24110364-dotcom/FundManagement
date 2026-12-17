
package vn.iotstar.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;

import vn.iotstar.entity.Project;
import vn.iotstar.entity.Category;
import vn.iotstar.service.ProjectService;
import vn.iotstar.service.CategoryService;

@Controller
@RequestMapping("/admin/projects")
public class AdminProjectController {

    @Autowired
    private ProjectService projectService;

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

        Page<Project> projectPage =
                projectService.search(keyword, page);

        model.addAttribute("projects",
                projectPage.getContent());

        model.addAttribute("currentPage",
                projectPage.getNumber());

        model.addAttribute("totalPages",
                projectPage.getTotalPages());

        model.addAttribute("totalItems",
                projectPage.getTotalElements());

        model.addAttribute("keyword", keyword);

        return "admin/projects";
    }

    // Hien thi form them Project
    @GetMapping("/add")
    public String add(
            HttpSession session,
            Model model) {

        if (!isAdmin(session)) {
            return "redirect:/login";
        }

        model.addAttribute("project", new Project());
        model.addAttribute("categories",
                categoryService.findAll());

        return "admin/project-form";
    }

    // Hien thi form sua Project
    @GetMapping("/edit/{id}")
    public String edit(
            @PathVariable("id") Long id,
            HttpSession session,
            Model model) {

        if (!isAdmin(session)) {
            return "redirect:/login";
        }

        Project project = projectService.findById(id);

        if (project == null) {
            return "redirect:/admin/projects";
        }

        model.addAttribute("project", project);
        model.addAttribute("categories",
                categoryService.findAll());

        return "admin/project-form";
    }

    // Luu Project
    @PostMapping("/save")
    public String save(
            @ModelAttribute("project") Project project,
            @RequestParam("categoryId") Long categoryId,
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes) {

        if (!isAdmin(session)) {
            return "redirect:/login";
        }

        try {

            Category category =
                    categoryService.findById(categoryId);

            if (category == null) {
                throw new IllegalArgumentException(
                        "Category không tồn tại!");
            }

            project.setCategory(category);

            projectService.save(project);

            redirectAttributes.addFlashAttribute(
                    "success", "Lưu Project thành công!");

            return "redirect:/admin/projects";

        } catch (IllegalArgumentException e) {

            model.addAttribute("error", e.getMessage());

            model.addAttribute("categories",
                    categoryService.findAll());

            return "admin/project-form";
        }
    }

    // Xoa Project
    @PostMapping("/delete/{id}")
    public String delete(
            @PathVariable("id") Long id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!isAdmin(session)) {
            return "redirect:/login";
        }

        try {

            projectService.delete(id);

            redirectAttributes.addFlashAttribute(
                    "success", "Xóa Project thành công!");

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());
        }

        return "redirect:/admin/projects";
    }
}
