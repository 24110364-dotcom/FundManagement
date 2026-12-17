package vn.iotstar.repository;

import java.time.LocalDate;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import vn.iotstar.entity.ClassFund;

public interface ClassFundRepository
        extends JpaRepository<ClassFund, Long> {

    List<ClassFund> findByCreatedDateBetween(
            LocalDate startDate,
            LocalDate endDate);

}
