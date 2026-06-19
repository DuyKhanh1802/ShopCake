package interceptor;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Users;
import org.springframework.web.servlet.HandlerInterceptor;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
public class UserInterceptor implements HandlerInterceptor{
    
    @Override
    public boolean preHandle(
            HttpServletRequest request,
            HttpServletResponse response,
            Object handler
    ) throws Exception {

        HttpSession session = request.getSession();
        Users user = (Users) session.getAttribute("user");

        if (user == null) {
            // Chưa login → đá về trang login
            response.sendRedirect(request.getContextPath() + "/auth/login");
            return false; // ← Chặn, không cho vào controller
        }    

        return true; // ← Cho phép vào controller
    }
    
}
