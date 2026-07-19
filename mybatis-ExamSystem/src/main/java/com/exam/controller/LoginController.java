package com.exam.controller;

import com.exam.entity.User;
import com.exam.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpSession;

@Controller
public class LoginController {

    @Autowired
    private UserService userService;

    // 新增：根路径“/”直接跳登录页（核心修改）
    @RequestMapping("/")
    public String root() {
        return "redirect:/toLogin"; // 重定向到已有的登录页映射，保持逻辑统一
    }

    // 原有登录页跳转（不变）
    @RequestMapping("/toLogin")
    public String toLogin() {
        return "login"; // 假设视图解析器配置正确，对应 /WEB-INF/views/login.jsp
    }

    // 登录逻辑（不变）
    @PostMapping("/login")
    public String login(String username, String password, Model model, HttpSession session) {
        try {
            User user = userService.login(username, password);
            session.setAttribute("loginUser", user);
            // 根据角色跳转到对应首页（管理员/学生）
            return user.getRole() == 1 ? "redirect:/admin/index" : "redirect:/student/index";
        } catch (Exception e) {
            model.addAttribute("errorMsg", e.getMessage());
            return "login"; // 登录失败返回登录页并显示错误
        }
    }

    // 优化登出逻辑：统一跳转到登录页（原代码跳转到login.jsp可能路径错误）
    @RequestMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate(); // 清除session
        return "redirect:/toLogin"; // 登出后重定向到登录页，与登录流程保持一致
    }
}