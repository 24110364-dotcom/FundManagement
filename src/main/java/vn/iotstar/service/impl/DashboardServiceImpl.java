
package vn.iotstar.service.impl;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import vn.iotstar.entity.ClassFund;
import vn.iotstar.entity.FundTask;
import vn.iotstar.entity.FundTransaction;
import vn.iotstar.repository.ClassFundRepository;
import vn.iotstar.repository.FundMemberRepository;
import vn.iotstar.repository.FundTaskRepository;
import vn.iotstar.repository.FundTransactionRepository;
import vn.iotstar.service.DashboardService;

@Service
public class DashboardServiceImpl implements DashboardService {

    @Autowired
    private ClassFundRepository fundRepository;

    @Autowired
    private FundMemberRepository memberRepository;

    @Autowired
    private FundTaskRepository taskRepository;

    @Autowired
    private FundTransactionRepository transactionRepository;

    @Override
    public Map<String, Object> getDashboardData(
            LocalDate startDate, LocalDate endDate) {

        Map<String, Object> data = new HashMap<>();

        List<ClassFund> funds;
        List<FundTask> tasks;
        List<FundTransaction> transactions;

        // Loc du lieu theo khoang ngay
        if (startDate != null && endDate != null) {

            funds = fundRepository.findByCreatedDateBetween(
                    startDate, endDate);

            tasks = taskRepository.findByDeadlineBetween(
                    startDate, endDate);

            transactions = transactionRepository
                .findByTransactionDateBetweenOrderByTransactionDateDesc(
                    startDate, endDate);

        } else {

            funds = fundRepository.findAll();

            tasks = taskRepository.findAll();

            transactions = transactionRepository
                    .findAllByOrderByTransactionDateDesc();
        }

        // Thong ke thu chi
        BigDecimal totalIncome = BigDecimal.ZERO;
        BigDecimal totalExpense = BigDecimal.ZERO;

        for (FundTransaction transaction : transactions) {

            String type = transaction.getTransactionType();

            if ("THU".equalsIgnoreCase(type)
                    || "INCOME".equalsIgnoreCase(type)) {

                totalIncome = totalIncome.add(
                        transaction.getAmount());

            } else if ("CHI".equalsIgnoreCase(type)
                    || "EXPENSE".equalsIgnoreCase(type)) {

                totalExpense = totalExpense.add(
                        transaction.getAmount());
            }
        }

        BigDecimal balance = totalIncome.subtract(totalExpense);

        // Thong ke trang thai nhiem vu
        long pendingTasks = tasks.stream()
                .filter(t -> "PENDING".equalsIgnoreCase(t.getStatus()))
                .count();

        long inProgressTasks = tasks.stream()
                .filter(t -> "IN_PROGRESS".equalsIgnoreCase(t.getStatus()))
                .count();

        long completedTasks = tasks.stream()
                .filter(t -> "COMPLETED".equalsIgnoreCase(t.getStatus()))
                .count();

        // Truyen cac thong ke sang giao dien
        data.put("totalFunds", funds.size());
        data.put("totalMembers", memberRepository.count());
        data.put("totalTasks", tasks.size());
        data.put("totalTransactions", transactions.size());

        data.put("totalIncome", totalIncome);
        data.put("totalExpense", totalExpense);
        data.put("balance", balance);

        data.put("pendingTasks", pendingTasks);
        data.put("inProgressTasks", inProgressTasks);
        data.put("completedTasks", completedTasks);

        // Truyen danh sach du lieu
        data.put("funds", funds);
        data.put("members", memberRepository.findAll());
        data.put("tasks", tasks);
        data.put("transactions", transactions);

        return data;
    }
}
