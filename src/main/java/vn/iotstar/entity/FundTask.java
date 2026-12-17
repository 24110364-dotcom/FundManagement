
package vn.iotstar.entity;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "fund_tasks")
public class FundTask {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long taskId;

    @ManyToOne
    @JoinColumn(name = "fund_id", nullable = false)
    private ClassFund fund;

    @ManyToOne
    @JoinColumn(name = "member_id", nullable = false)
    private FundMember member;

    @Column(nullable = false, length = 200)
    private String taskName;

    @Column(nullable = false)
    private LocalDate deadline;

    @Column(nullable = false, length = 30)
    private String status = "PENDING";
    
    @Column(length = 500)
    private String evidenceImage;
    @ManyToOne
    @JoinColumn(name = "project_id")
    private Project project;

    @Column(length = 30)
    private String approvalStatus = "PENDING";

    @Column(length = 1000)
    private String rejectionReason;

    public FundTask() {
    }

    public Long getTaskId() {
        return taskId;
    }

    public void setTaskId(Long taskId) {
        this.taskId = taskId;
    }

    public ClassFund getFund() {
        return fund;
    }

    public void setFund(ClassFund fund) {
        this.fund = fund;
    }

    public FundMember getMember() {
        return member;
    }

    public void setMember(FundMember member) {
        this.member = member;
    }

    public String getTaskName() {
        return taskName;
    }

    public void setTaskName(String taskName) {
        this.taskName = taskName;
    }

    public LocalDate getDeadline() {
        return deadline;
    }

    public void setDeadline(LocalDate deadline) {
        this.deadline = deadline;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
    public String getEvidenceImage() {
        return evidenceImage;
    }

    public void setEvidenceImage(String evidenceImage) {
        this.evidenceImage = evidenceImage;
    }
    public Project getProject() {
        return project;
    }

    public void setProject(Project project) {
        this.project = project;
    }

    public String getApprovalStatus() {
        return approvalStatus;
    }

    public void setApprovalStatus(String approvalStatus) {
        this.approvalStatus = approvalStatus;
    }

    public String getRejectionReason() {
        return rejectionReason;
    }

    public void setRejectionReason(String rejectionReason) {
        this.rejectionReason = rejectionReason;
    }
    
}
