
package vn.iotstar.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import vn.iotstar.service.ClassFundService;
import jakarta.servlet.http.HttpSession;
@Controller
public class HomeController {

    private final ClassFundService fundService;

    public HomeController(ClassFundService fundService) {
        this.fundService = fundService;
    }

    @GetMapping({"/", "/home"})
    public String home(Model model) {
        model.addAttribute("funds", fundService.findAll());
        return "home";
    }


    @GetMapping("/admin")
    public String adminHome(HttpSession session) {

        if (session.getAttribute("user") == null) {
           return "redirect:/login";
    }

        if (!"ADMIN".equals(session.getAttribute("role"))) {
           return "redirect:/dashboard";
    }

        return "admin/home";
    }

}

