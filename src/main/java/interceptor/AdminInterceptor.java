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
public class AdminInterceptor implements HandlerInterceptor{
    
    @Override
    public boolean preHandle(
            HttpServletRequest request,
            HttpServletResponse response,
            Object handler
    ) throws Exception {

        HttpSession session = request.getSession();
        Users admin = (Users) session.getAttribute("admin");

        if (admin == null) {
            // Chưa login → đá về trang login
            response.sendRedirect(request.getContextPath() + "/auth/login");
            return false; // ← Chặn, không cho vào controller
        }

        if (admin.getRoleId().getRoleId() != 1) {
            // Không phải admin → đá về trang chủ
            response.sendRedirect(request.getContextPath() + "/page//home");
            return false;
        }

        return true; // ← Cho phép vào controller
    }
    
}
