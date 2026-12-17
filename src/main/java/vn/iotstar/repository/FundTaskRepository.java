package vn.iotstar.repository;

import java.time.LocalDate;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import vn.iotstar.entity.FundTask;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface FundTaskRepository
        extends JpaRepository<FundTask, Long> {

    List<FundTask> findByDeadlineBetween(
            LocalDate startDate,
            LocalDate endDate);
    @Query("""
    	    SELECT t FROM FundTask t
    	    WHERE LOWER(t.taskName) LIKE LOWER(CONCAT('%', :keyword, '%'))
    	       OR CAST(t.taskId AS string) LIKE CONCAT('%', :keyword, '%')
    	    """)
    	Page<FundTask> searchTasks(
    	        @Param("keyword") String keyword,
    	        Pageable pageable);

    	boolean existsByProject_ProjectId(Long projectId);

    

}
