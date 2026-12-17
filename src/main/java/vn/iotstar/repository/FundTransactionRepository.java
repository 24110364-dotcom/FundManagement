
package vn.iotstar.repository;

import java.time.LocalDate;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import vn.iotstar.entity.FundTransaction;

public interface FundTransactionRepository
        extends JpaRepository<FundTransaction, Long> {

    List<FundTransaction> findAllByOrderByTransactionDateDesc();

    List<FundTransaction>
        findByTransactionDateBetweenOrderByTransactionDateDesc(
            LocalDate startDate,
            LocalDate endDate);

}
