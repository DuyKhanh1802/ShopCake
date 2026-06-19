/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import org.springframework.stereotype.Controller;
import repository.UsersRepository;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Roles;
import model.Users;
import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import service.UsersService;
import validation.Validation;
import constant.*;
import jakarta.validation.Valid;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;

/**
 *
 * @author admin
 */
@Controller
@RequestMapping("/auth")
public class AuthController {

    @Autowired
    private UsersService userService;

    @GetMapping("/login")
    public String getLogin(Model model) {

        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.LOGIN);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.LOGIN_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.LOGIN_Register);
        return ViewPathConstants.USER_LAYOUT;
    }

    @GetMapping("/register")
    public String getRegister(Model model) {
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.LOGIN);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.REGISTER_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.LOGIN_Register);
        return ViewPathConstants.USER_LAYOUT;
    }

    @PostMapping("/login")
    public String postLogin(
            @RequestParam("email") String email, // 
            @RequestParam("password") String password, 
            @RequestParam(value = "rememberMe", required = false) String rememberMe,
            HttpServletResponse response,
            HttpSession session,
            Model model,
            RedirectAttributes ra
    ) {
 
        if (email == null || email.trim().isEmpty()) {
            model.addAttribute("message", "Email không được để trống!");
            model.addAttribute("messageType", "error");
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.LOGIN);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.LOGIN_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.LOGIN_Register);
            return ViewPathConstants.USER_LAYOUT;
        }

        if (password == null || password.trim().isEmpty()) {
            model.addAttribute("message", "Mật khẩu không được để trống!");
            model.addAttribute("messageType", "error");
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.LOGIN);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.LOGIN_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.LOGIN_Register);
            return ViewPathConstants.USER_LAYOUT;
        }

        Users user = userService.findByMail(email.trim());

        if (user == null) {
            model.addAttribute("message", "Email hoặc mật khẩu không đúng!");
            model.addAttribute("messageType", "error");
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.LOGIN);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.LOGIN_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.LOGIN_Register);
            return ViewPathConstants.USER_LAYOUT;
        }

        if (!BCrypt.checkpw(password, user.getPassword())) {
            model.addAttribute("message", "Email hoặc mật khẩu không đúng!");
            model.addAttribute("messageType", "error");
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.LOGIN);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.LOGIN_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.LOGIN_Register);
            return ViewPathConstants.USER_LAYOUT;
        }

        if (!user.getStatus()) {
            model.addAttribute("message", "Tài khoản đã bị khóa!");
            model.addAttribute("messageType", "error");
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.LOGIN);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.LOGIN_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.LOGIN_Register);
            return ViewPathConstants.USER_LAYOUT;
        }

        session.setAttribute("user", user);

        if (rememberMe != null) {
            Cookie emailCookie = new Cookie("cookie_email", email);
            Cookie rememberCookie = new Cookie("remember_me", "true");

            emailCookie.setMaxAge(60 * 60 * 24 * 7);  // 7 ngày
            rememberCookie.setMaxAge(60 * 60 * 24 * 7);

            emailCookie.setPath("/");
            rememberCookie.setPath("/");

            response.addCookie(emailCookie);
            response.addCookie(rememberCookie);
        } else {
            Cookie emailCookie = new Cookie("cookie_email", null);
            Cookie rememberCookie = new Cookie("remember_me", null);

            emailCookie.setMaxAge(0);
            rememberCookie.setMaxAge(0);

            emailCookie.setPath("/");
            rememberCookie.setPath("/");

            response.addCookie(emailCookie);
            response.addCookie(rememberCookie);
        }
        if (user.getRoleId().getRoleId() == 1) {
            session.setAttribute("admin", user);
            return "redirect:/admin/dashboard";
        } else {
            return "redirect:" + UrlConstants.ACCOUNT;
        }
    }

    @PostMapping("/register")
    public String postRegister(
            @Valid @ModelAttribute Users user,
            BindingResult result,
            @RequestParam("confirmPassword") String confirmPassword,
            Model model,
            RedirectAttributes ra
    ) {
        if (result.hasErrors()) {
            String error = result.getAllErrors().get(0).getDefaultMessage();
            model.addAttribute(MessageConstants.MESSAGE, error);
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("user", user);
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.RESGITER);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.REGISTER_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.LOGIN_Register);
            return ViewPathConstants.USER_LAYOUT;

        }

        if (!user.getPassword().equals(confirmPassword)) {
            model.addAttribute("msg", "Mật khẩu không khớp");
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.REGISTER_PAGE);
            model.addAttribute("user", user);

            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.RESGITER);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.REGISTER_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.LOGIN_Register);
            return ViewPathConstants.USER_LAYOUT;
        }

        try {

            String pwdHash = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
            user.setPassword(pwdHash);

            Roles role = userService.findRoleByid(2);
            user.setRoleId(role);
            user.setStatus(true);

            ra.addFlashAttribute(MessageConstants.MESSAGE, "Đăng ký thành công");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
            userService.create(user);
            return "redirect:" + UrlConstants.LOGIN;
        } catch (IllegalArgumentException e) {
            model.addAttribute(MessageConstants.MESSAGE, e.getMessage());
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("user", user);

            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.RESGITER);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.REGISTER_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.LOGIN_Register);
            return ViewPathConstants.USER_LAYOUT;
        }

    }

    @GetMapping("/logout")
    public String postLogout(
            HttpSession session,
            HttpServletRequest request,
            HttpServletResponse response
    ) {

        if (session != null) {
            session.invalidate();
        }
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie c : cookies) {
                if ("cookie_email".equals(c.getName())
                        || "remember_me".equals(c.getName())) {
                    c.setValue("");
                    c.setMaxAge(0);
                    c.setPath("/");

                    response.addCookie(c);
                }
            }
        }
        return "redirect:" + UrlConstants.LOGIN;
    }
    
    @GetMapping("/account")
    public String account(HttpSession session, Model model) {

        Object user = session.getAttribute(SessionConstants.USER);
        if (user == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }

        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ACCOUNT);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.ACCOUNT_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ACCOUNT);
        model.addAttribute("user", user);

        return ViewPathConstants.USER_LAYOUT;
    }

    // Lưu chỉnh sửa thông tin
    @PostMapping("/account/update")
    public String updateAccount(
            @RequestParam("fullName") String fullName,
            @RequestParam("email") String email,
            @RequestParam("phone") String phone,
            HttpSession session,
            RedirectAttributes ra
    ) {

        Users user = (Users) session.getAttribute(SessionConstants.USER);
        if (user == null) {
            return "redirect:" + UrlConstants.LOGIN;
        }

        // cập nhật object
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPhone(phone);

        try {
            userService.update(user);

            Users userUpdate = userService.getById(user.getUserId());
            session.setAttribute(SessionConstants.USER, userUpdate);
            
            ra.addFlashAttribute("message", "Cập nhật thành công!");
            ra.addFlashAttribute("messageType", "success");
        } catch (IllegalArgumentException e) {
            ra.addFlashAttribute("message", e.getMessage());
            ra.addFlashAttribute("messageType", "error");
        }
        return "redirect:" + UrlConstants.ACCOUNT;
    }
}
