
package vn.iotstar.controller;

import java.time.LocalDate;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpSession;
import vn.iotstar.service.DashboardService;

@Controller
public class DashboardController {

    @Autowired
    private DashboardService dashboardService;

    @GetMapping("/dashboard")
    public String dashboard(
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
            LocalDate startDate,

            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
            LocalDate endDate,

            HttpSession session,
            Model model) {

        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        model.addAttribute("startDate", startDate);
        model.addAttribute("endDate", endDate);

        if ((startDate == null && endDate != null)
                || (startDate != null && endDate == null)) {

            model.addAttribute("error",
                    "Vui lòng nhập đầy đủ hai ngày!");

            model.addAllAttributes(
                    dashboardService.getDashboardData(null, null));

        } else if (startDate != null && endDate != null
                && startDate.isAfter(endDate)) {

            model.addAttribute("error",
                    "Ngày bắt đầu không được sau ngày kết thúc!");

            model.addAllAttributes(
                    dashboardService.getDashboardData(null, null));

        } else {

            model.addAllAttributes(
                    dashboardService.getDashboardData(
                            startDate, endDate));
        }

        return "dashboard";
    }
}
