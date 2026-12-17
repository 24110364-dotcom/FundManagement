
package vn.iotstar.service.impl;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.UUID;
import java.awt.image.BufferedImage;

import javax.imageio.ImageIO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import vn.iotstar.entity.FundTask;
import vn.iotstar.repository.FundTaskRepository;
import vn.iotstar.service.FundTaskService;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import java.time.LocalDate;

import vn.iotstar.entity.ClassFund;
import vn.iotstar.entity.FundMember;
import vn.iotstar.entity.Project;

import vn.iotstar.repository.ClassFundRepository;
import vn.iotstar.repository.FundMemberRepository;
import vn.iotstar.repository.ProjectRepository;
@Service
public class FundTaskServiceImpl implements FundTaskService {

    @Autowired
    private FundTaskRepository taskRepository;
    @Autowired
    private ClassFundRepository classFundRepository;

    @Autowired
    private FundMemberRepository fundMemberRepository;

    @Autowired
    private ProjectRepository projectRepository;

    private final Path uploadDir = Paths.get("uploads/evidence")
            .toAbsolutePath().normalize();

    @Override
    public FundTask findById(Long id) {
        return taskRepository.findById(id).orElse(null);
    }

    @Override
    public void uploadEvidence(Long id, MultipartFile file)
            throws IOException {

        FundTask task = findById(id);

        if (task == null) {
            throw new IllegalArgumentException(
                    "Nhiệm vụ không tồn tại!");
        }

        if (file == null || file.isEmpty()) {
            throw new IllegalArgumentException(
                    "Vui lòng chọn hình minh chứng!");
        }

        if (file.getSize() > 5 * 1024 * 1024) {
            throw new IllegalArgumentException(
                    "Dung lượng ảnh không được vượt quá 5MB!");
        }

        BufferedImage image;

        try (var input = file.getInputStream()) {
            image = ImageIO.read(input);
        }

        if (image == null) {
            throw new IllegalArgumentException(
                    "File tải lên không phải hình ảnh hợp lệ!");
        }

        // Tao thu muc neu chua ton tai
        Files.createDirectories(uploadDir);

        // Tao ten file duy nhat
        String fileName = UUID.randomUUID().toString() + ".png";

        Path filePath = uploadDir.resolve(fileName);

        // Luu anh vao thu muc
        if (!ImageIO.write(image, "png", filePath.toFile())) {
            throw new IOException("Không thể lưu hình ảnh!");
        }

        // Cap nhat duong dan anh trong database
        task.setEvidenceImage("/uploads/evidence/" + fileName);

        task.setApprovalStatus("PENDING");
        task.setRejectionReason(null);

        taskRepository.save(task);
    }
    @Override
    public Page<FundTask> searchTasks(String keyword, int page) {

        PageRequest pageable = PageRequest.of(
                Math.max(page, 0),
                10,
                Sort.by("taskId").descending());

        if (keyword == null || keyword.isBlank()) {
            return taskRepository.findAll(pageable);
        }

        return taskRepository.searchTasks(
                keyword.trim(), pageable);
    }

    @Override
    public void approveTask(Long id) {

        FundTask task = findById(id);

        if (task == null) {
            throw new IllegalArgumentException(
                    "Nhiệm vụ không tồn tại!");
        }

        if (task.getEvidenceImage() == null
                || task.getEvidenceImage().isBlank()) {
            throw new IllegalArgumentException(
                    "Nhiệm vụ chưa có hình minh chứng!");
        }

        task.setApprovalStatus("APPROVED");
        task.setRejectionReason(null);

        taskRepository.save(task);
    }

    @Override
    public void rejectTask(Long id, String reason) {

        FundTask task = findById(id);

        if (task == null) {
            throw new IllegalArgumentException(
                    "Nhiệm vụ không tồn tại!");
        }

        if (reason == null || reason.isBlank()) {
            throw new IllegalArgumentException(
                    "Vui lòng nhập lý do từ chối!");
        }

        if (reason.trim().length() > 1000) {
            throw new IllegalArgumentException(
                    "Lý do không được vượt quá 1000 ký tự!");
        }

        task.setApprovalStatus("REJECTED");
        task.setRejectionReason(reason.trim());

        taskRepository.save(task);
    }
    @Override
    public FundTask createTask(
            String taskName,
            LocalDate deadline,
            Long fundId,
            Long projectId,
            Long memberId) {

        if (taskName == null || taskName.isBlank()) {
            throw new IllegalArgumentException(
                    "Vui lòng nhập tên nhiệm vụ!");
        }

        if (taskName.trim().length() > 255) {
            throw new IllegalArgumentException(
                    "Tên nhiệm vụ quá dài!");
        }

        if (deadline == null) {
            throw new IllegalArgumentException(
                    "Vui lòng chọn hạn hoàn thành!");
        }

        ClassFund fund = classFundRepository
                .findById(fundId)
                .orElseThrow(() -> new IllegalArgumentException(
                        "Quỹ không tồn tại!"));

        Project project = projectRepository
                .findById(projectId)
                .orElseThrow(() -> new IllegalArgumentException(
                        "Project không tồn tại!"));

        FundMember member = fundMemberRepository
                .findById(memberId)
                .orElseThrow(() -> new IllegalArgumentException(
                        "Thành viên không tồn tại!"));

        FundTask task = new FundTask();

        task.setTaskName(taskName.trim());
        task.setDeadline(deadline);
        task.setFund(fund);
        task.setProject(project);
        task.setMember(member);

        task.setStatus("PENDING");
        task.setApprovalStatus("PENDING");
        task.setRejectionReason(null);

        return taskRepository.save(task);
    }


}
