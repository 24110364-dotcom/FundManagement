
package vn.iotstar.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;

import vn.iotstar.entity.FundTask;
import vn.iotstar.service.FundTaskService;

@Controller
@RequestMapping("/admin/tasks")
public class AdminTaskController {

    @Autowired
    private FundTaskService taskService;

    private boolean isAdmin(HttpSession session) {
        return session.getAttribute("user") != null
                && "ADMIN".equals(session.getAttribute("role"));
    }

    // Danh sach, tim kiem va phan trang
    @GetMapping
    public String listTasks(
            @RequestParam(defaultValue = "") String keyword,
            @RequestParam(defaultValue = "0") int page,
            HttpSession session,
            Model model) {

        if (!isAdmin(session)) {
            return "redirect:/login";
        }

        Page<FundTask> taskPage =
                taskService.searchTasks(keyword, page);

        model.addAttribute("tasks", taskPage.getContent());
        model.addAttribute("currentPage", taskPage.getNumber());
        model.addAttribute("totalPages", taskPage.getTotalPages());
        model.addAttribute("totalItems", taskPage.getTotalElements());
        model.addAttribute("keyword", keyword);

        return "admin/tasks";
    }

    // Xem chi tiet nhiem vu
    @GetMapping("/{id}")
    public String detail(
            @PathVariable("id") Long id,
            HttpSession session,
            Model model) {

        if (!isAdmin(session)) {
            return "redirect:/login";
        }

        FundTask task = taskService.findById(id);

        if (task == null) {
            return "redirect:/admin/tasks";
        }

        model.addAttribute("task", task);

        return "admin/task-detail";
    }

    // Duyet nhiem vu
    @PostMapping("/{id}/approve")
    public String approve(
            @PathVariable("id") Long id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!isAdmin(session)) {
            return "redirect:/login";
        }

        try {
            taskService.approveTask(id);

            redirectAttributes.addFlashAttribute(
                    "success", "Duyệt nhiệm vụ thành công!");

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());
        }

        return "redirect:/admin/tasks/" + id;
    }

    // Tu choi nhiem vu
    @PostMapping("/{id}/reject")
    public String reject(
            @PathVariable("id") Long id,
            @RequestParam("reason") String reason,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!isAdmin(session)) {
            return "redirect:/login";
        }

        try {
            taskService.rejectTask(id, reason);

            redirectAttributes.addFlashAttribute(
                    "success", "Đã từ chối nhiệm vụ!");

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());
        }

        return "redirect:/admin/tasks/" + id;
    }
}
