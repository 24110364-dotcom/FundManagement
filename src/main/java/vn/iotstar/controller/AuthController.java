
package vn.iotstar.controller;

import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.HttpServletRequest;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import vn.iotstar.entity.FundMember;
import vn.iotstar.service.FundMemberService;

@Controller
public class AuthController {

    private final FundMemberService memberService;

    public AuthController(FundMemberService memberService) {
        this.memberService = memberService;
    }

    // Hiển thị trang đăng ký
    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    // Xử lý đăng ký
    @PostMapping("/register")
    public String register(
            @RequestParam String fullName,
            @RequestParam String email,
            @RequestParam String password,
            Model model) {

        FundMember member = new FundMember();
        member.setFullName(fullName);
        member.setEmail(email);
        member.setPassword(password);

        if (!memberService.register(member)) {
            model.addAttribute("error",
                    "Email đã tồn tại hoặc thông tin không hợp lệ!");
            return "register";
        }

        return "redirect:/login?registered=true";
    }

    // Hiển thị trang đăng nhập
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    // Xử lý đăng nhập
    @PostMapping("/login")
    public String login(
            @RequestParam String email,
            @RequestParam String password,
            HttpServletRequest request,
            Model model) {

        FundMember member = memberService.login(email, password);

        if (member == null) {
            model.addAttribute("error",
                    "Email hoặc mật khẩu không chính xác!");
            return "login";
        }

        request.getSession().invalidate();

        HttpSession session = request.getSession(true);

        session.setAttribute("user", member.getFullName());
        session.setAttribute("userId", member.getMemberId());
        session.setAttribute("email", member.getEmail());
        session.setAttribute("role", member.getRole());

        if ("ADMIN".equals(member.getRole())) {
            return "redirect:/admin";
        }

        return "redirect:/dashboard";
    }

    // Xử lý đăng xuất
    @GetMapping("/logout")
    public String logout(HttpServletRequest request) {
        HttpSession session = request.getSession(false);

        if (session != null) {
            session.invalidate();
        }

        return "redirect:/login";
    }
    @GetMapping("/profile")
    public String profile(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        return "profile";
    }
}

