
package vn.iotstar.controller;

import java.io.IOException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;

import vn.iotstar.entity.FundTask;
import vn.iotstar.service.FundTaskService;
import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

import vn.iotstar.service.ProjectService;
import vn.iotstar.repository.ClassFundRepository;

@Controller
public class FundTaskController {

    @Autowired
    private FundTaskService taskService;
    @Autowired
    private ProjectService projectService;

    @Autowired
    private ClassFundRepository classFundRepository;

    // Hien thi chi tiet nhiem vu
    @GetMapping("/tasks/{id}")
    public String taskDetail(
            @PathVariable("id") Long id,
            HttpSession session,
            Model model) {

        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        FundTask task = taskService.findById(id);

        if (task == null) {
            return "redirect:/dashboard";
        }

        model.addAttribute("task", task);

        return "task-detail";
    }

    // Xu ly upload hinh minh chung
    @PostMapping("/tasks/{id}/upload")
    public String uploadEvidence(
            @PathVariable("id") Long id,
            @RequestParam("file") MultipartFile file,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        FundTask task = taskService.findById(id);

        if (task == null) {
            return "redirect:/dashboard";
        }

        Long userId = (Long) session.getAttribute("userId");
        String role = (String) session.getAttribute("role");

        if (!"ADMIN".equals(role)
                && !task.getMember().getMemberId().equals(userId)) {

            redirectAttributes.addFlashAttribute("error",
                    "Bạn không có quyền cập nhật nhiệm vụ này!");

            return "redirect:/tasks/" + id;
        }

        try {

            taskService.uploadEvidence(id, file);

            redirectAttributes.addFlashAttribute("success",
                    "Tải hình minh chứng thành công!");

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());

        } catch (IOException e) {

            redirectAttributes.addFlashAttribute("error",
                    "Không thể lưu hình minh chứng!");
        }

        return "redirect:/tasks/" + id;
    }
    @GetMapping("/tasks/add")
    public String addTask(
            HttpSession session,
            Model model) {

        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        model.addAttribute("funds",
                classFundRepository.findAll());

        model.addAttribute("projects",
                projectService.findAll());

        return "task-form";
    }
    @PostMapping("/tasks/save")
    public String saveTask(
            @RequestParam("taskName") String taskName,

            @RequestParam("deadline")
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
            LocalDate deadline,

            @RequestParam("fundId") Long fundId,

            @RequestParam("projectId") Long projectId,

            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (session.getAttribute("user") == null
                || session.getAttribute("userId") == null) {

            return "redirect:/login";
        }

        Long memberId =
                (Long) session.getAttribute("userId");

        try {

        	FundTask task = taskService.createTask(
                    taskName,
                    deadline,
                    fundId,
                    projectId,
                    memberId);

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Khai báo nhiệm vụ thành công! "
                    + "Vui lòng tải lên hình minh chứng.");

            return "redirect:/tasks/" + task.getTaskId();

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());

            return "redirect:/tasks/add";
        }
    }


}
