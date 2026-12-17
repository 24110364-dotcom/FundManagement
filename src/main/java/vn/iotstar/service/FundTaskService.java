package vn.iotstar.service;

import java.io.IOException;

import org.springframework.web.multipart.MultipartFile;

import vn.iotstar.entity.FundTask;
import org.springframework.data.domain.Page;
import java.time.LocalDate;

public interface FundTaskService {

    FundTask findById(Long id);

    void uploadEvidence(Long id, MultipartFile file)
            throws IOException;
    Page<FundTask> searchTasks(String keyword, int page);

    void approveTask(Long id);

    void rejectTask(Long id, String reason);
    FundTask createTask(
            String taskName,
            LocalDate deadline,
            Long fundId,
            Long projectId,
            Long memberId);


}
