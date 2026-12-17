package vn.iotstar.service;

import java.time.LocalDate;
import java.util.Map;

public interface DashboardService {

    Map<String, Object> getDashboardData(
            LocalDate startDate,
            LocalDate endDate);

}

