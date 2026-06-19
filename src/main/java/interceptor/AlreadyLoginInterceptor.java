/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package interceptor;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Users;
import org.springframework.web.servlet.HandlerInterceptor;

/**
 *
 * @author admin
 */
public class AlreadyLoginInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(
            HttpServletRequest request,
            HttpServletResponse response,
            Object handler
    ) throws Exception {
        HttpSession session = request.getSession(false);
        if (session != null) {
            Users admin = (Users) session.getAttribute("admin");
            Users user = (Users) session.getAttribute("user");

            if (admin != null) {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            }

            if (user != null) {
                response.sendRedirect(request.getContextPath() + "/auth/account");
            }

        }
        return true;
    }
}
