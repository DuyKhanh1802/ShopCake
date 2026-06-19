/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import java.util.List;
import model.Users;
import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import service.UsersService;
import constant.*;
import jakarta.validation.Valid;
import model.Roles;
import org.springframework.validation.BindingResult;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import service.RolesService;

@Controller
@RequestMapping("/admin")
public class AdminUserController {

    @Autowired
    private UsersService userService;

    @Autowired
    private RolesService roleService;

    @GetMapping("/user")
    public String list(Model model,
            @RequestParam(value = "search", required = false) String search
    ) {

        List<Users> users = userService.findAll();
        if (search != null && !search.isEmpty()) {
            String searchLower = search.toLowerCase();
            users = users.stream()
                    .filter(u -> (u.getFullName() != null && u.getFullName().contains(searchLower))
                    || (u.getEmail() != null && u.getEmail().contains(searchLower))
                    || (u.getPhone() != null && u.getPhone().contains(searchLower))
                    ).toList();
        }
        model.addAttribute("searchKeyword", search);
        model.addAttribute("users", users);
        model.addAttribute("total", users.size());
        long active = users.stream()
                .filter(u -> u.getStatus()).count();
        model.addAttribute("active", active);

        long admin = users.stream()
                .filter(u -> u.getRoleId().getRoleId() == 1)
                .count();

        model.addAttribute("admin", admin);
        model.addAttribute("customer", users.size() - admin);

        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.USER);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.USER);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.USER);
        return ViewPathConstants.ADMIN_LAYOUT;
    }

    @GetMapping("/user/add")
    public String addUser(Model model) {
        model.addAttribute("user", new Users());
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ADD_USER);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.ADD_USER_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.USER_MODAL);
        return ViewPathConstants.ADMIN_LAYOUT;
    }

    @PostMapping("/user/add")
    public String saveUser(@Valid @ModelAttribute Users user,
            BindingResult result,
            Model model,
            RedirectAttributes ra) {
        if (result.hasErrors()) {
            String error = result.getAllErrors().get(0).getDefaultMessage();
            model.addAttribute(MessageConstants.MESSAGE, error);
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("user", user);

            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ADD_USER);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.ADD_USER_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.USER_MODAL);
            return ViewPathConstants.ADMIN_LAYOUT;

        }

        try {
            String hashed = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
            user.setPassword(hashed);
            user.setStatus(true);
            userService.create(user);
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Thêm thành công");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
            return "redirect:" + UrlConstants.ADMIN_USER;
        } catch (IllegalArgumentException e) {
            model.addAttribute(MessageConstants.MESSAGE, e.getMessage());
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ADD_USER);
            model.addAttribute("user", user);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.ADD_USER_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.USER_MODAL);
            return ViewPathConstants.ADMIN_LAYOUT;
        }
    }

    // ================= FORM EDIT =================
    @GetMapping("/user/edit/{id}")
    public String editUser(@PathVariable("id") int id, Model model) {
        model.addAttribute("user", userService.getById(id));
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.EDIT_USER);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.EDIT_USER_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.USER_MODAL);
        return ViewPathConstants.ADMIN_LAYOUT;
    }

    // ================= UPDATE =================
    @PostMapping("/user/edit")
    public String updateUser(@Valid @ModelAttribute Users user,
            BindingResult result,
            RedirectAttributes ra,
            Model model) {
        if (result.hasErrors()) {
            String error = result.getAllErrors().get(0).getDefaultMessage();
            model.addAttribute(MessageConstants.MESSAGE, error);
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("user", user);
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.EDIT_USER);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.EDIT_USER_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.USER_MODAL);
            return ViewPathConstants.ADMIN_LAYOUT;
        }
        try {
            user.setStatus(true);
            userService.update(user);
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Cập nhật thành công");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
            return "redirect:" + UrlConstants.ADMIN_USER;
        } catch (IllegalArgumentException e) {
            model.addAttribute(MessageConstants.MESSAGE, e.getMessage());
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("user", user);
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.EDIT_USER);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.EDIT_USER_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.USER_MODAL);
            return ViewPathConstants.ADMIN_LAYOUT;
        }
    }

    // ================= DELETE =================
    @GetMapping("/user/delete/{id}")
    public String deleteUser(@PathVariable("id") int id,
            RedirectAttributes ra) {
        ra.addFlashAttribute(MessageConstants.MESSAGE, "Xóa thành công");
        ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
        userService.delete(id);
        return "redirect:" + UrlConstants.ADMIN_USER;
    }

    @GetMapping("/role")
    public String role(Model model) {

        List<Roles> roles = roleService.findAll();
        model.addAttribute("roles", roles);

        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ROLE);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.ROLE_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ROLE);
        return ViewPathConstants.ADMIN_LAYOUT;
    }

    @GetMapping("/role/add")
    public String addRole(Model model) {
        model.addAttribute("role", new Roles());
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ADD_ROLE);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.ADD_ROLE_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ROLE_MODAl);
        return ViewPathConstants.ADMIN_LAYOUT;
    }

    @PostMapping("/role/add")
    public String saveRole(@Valid @ModelAttribute Roles role,
            BindingResult result,
            Model model,
            RedirectAttributes ra) {
        if (result.hasErrors()) {
            String error = result.getAllErrors().get(0).getDefaultMessage();
            model.addAttribute(MessageConstants.MESSAGE, error);
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("role", role);
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ADD_ROLE);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.ADD_ROLE_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ROLE_MODAl);
            return ViewPathConstants.ADMIN_LAYOUT;
        }

        try {
            roleService.create(role);
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Thêm thành công");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
            return "redirect:" + UrlConstants.ADMIN_ROLE;
        } catch (IllegalArgumentException e) {
            model.addAttribute(MessageConstants.MESSAGE, e.getMessage());
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("role", role);
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.ADD_ROLE);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.ADD_ROLE_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ROLE_MODAl);
            return ViewPathConstants.ADMIN_LAYOUT;
        }
    }

    @GetMapping("/role/edit/{id}")
    public String editRole(@PathVariable("id") int id, Model model) {
        model.addAttribute("role", roleService.findById(id));
        model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.EDIT_ROLE);
        model.addAttribute(ViewConstants.BODY, ViewPathConstants.EDIT_ROLE_PAGE);
        model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ROLE_MODAl);
        return ViewPathConstants.ADMIN_LAYOUT;
    }

    @PostMapping("/role/edit")
    public String updateRole(@Valid @ModelAttribute Roles role,
            BindingResult result,
            Model model,
            RedirectAttributes ra) {
        if (result.hasErrors()) {
            String error = result.getAllErrors().get(0).getDefaultMessage();
            model.addAttribute(MessageConstants.MESSAGE, error);
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("role", role);
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.EDIT_ROLE);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.EDIT_ROLE_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ROLE_MODAl);
            return ViewPathConstants.ADMIN_LAYOUT;
        }

        try {
            roleService.update(role);
            ra.addFlashAttribute(MessageConstants.MESSAGE, "Cập nhật thành công");
            ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
            return "redirect:" + UrlConstants.ADMIN_ROLE;
        } catch (IllegalArgumentException e) {
            model.addAttribute(MessageConstants.MESSAGE, e.getMessage());
            model.addAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.ERROR);
            model.addAttribute("role", role);
            model.addAttribute(ViewConstants.PAGE_TITLE, PageTitleConstants.EDIT_ROLE);
            model.addAttribute(ViewConstants.BODY, ViewPathConstants.EDIT_ROLE_PAGE);
            model.addAttribute(ViewConstants.PAGE_CSS, CssConstants.ROLE_MODAl);
            return ViewPathConstants.ADMIN_LAYOUT;
        }
    }

    @GetMapping("/role/delete/{id}")
    public String deleteRole(@PathVariable("id") int id,
            RedirectAttributes ra) {
        ra.addFlashAttribute(MessageConstants.MESSAGE, "Xóa thành công");
        ra.addFlashAttribute(MessageConstants.MESSAGE_TYPE, MessageConstants.SUCCESS);
        roleService.delete(id);
        return "redirect:" + UrlConstants.ADMIN_ROLE;
    }
}
