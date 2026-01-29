package com.nit.Controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.nit.Entity.Admin;
import com.nit.Service.AdminService;

@Controller
@RequestMapping("/admin")
@SessionAttributes("loggedAdmin") // Keeps logged-in admin in session
public class AdminController {

    @Autowired
    private AdminService adminService;

    // ===== SHOW REGISTER PAGE =====
    @GetMapping("/signup")
    public String showRegisterPage(Model model) {
        model.addAttribute("admin", new Admin());
        return "admin-register"; // maps to /WEB-INF/views/admin-register.jsp
    }

    // ===== PROCESS REGISTRATION =====
    @PostMapping("/signup")
    public String signup(@ModelAttribute Admin admin,
                         @RequestParam String cpassword,
                         Model model,
                         RedirectAttributes redirectAttributes) {

        // Check password confirmation
        if (!admin.getPassword().equals(cpassword)) {
            model.addAttribute("error", "Passwords do not match!");
            return "admin-register";
        }

        // Save admin
        adminService.save(admin);

        redirectAttributes.addFlashAttribute("msg", "Registration successful! Please login.");
        return "redirect:/admin/login";
    }

    // ===== SHOW LOGIN PAGE =====
    @GetMapping("/login")
    public String showLoginPage() {
        return "admin-login"; // maps to /WEB-INF/views/admin-login.jsp
    }

    // ===== PROCESS LOGIN =====
    @PostMapping("/login")
    public String login(@RequestParam String email,
                        @RequestParam String password,
                        Model model,
                        HttpSession session) {

        Admin admin = adminService.findByEmailAndPassword(email, password);
        if (admin != null) {
            session.setAttribute("loggedAdmin", admin);
            return "redirect:/admin/home";
        }

        model.addAttribute("error", "Invalid Credentials!");
        return "admin-login";
    }

    // ===== HOME PAGE =====
    @GetMapping("/home")
    public String adminHome(HttpSession session) {

        Admin admin = (Admin) session.getAttribute("loggedAdmin");

        if (admin == null) {
            return "redirect:/admin/login";
        }

        return "admin-home";
    }
    // ===== LOGOUT =====
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/admin/login";
    }
}
