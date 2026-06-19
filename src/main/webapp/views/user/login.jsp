<%@ page contentType="text/html;charset=UTF-8" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<section class="auth-page">

    <%
        String cookieEmail = "";
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if (cookie.getName().equals("cookie_email")) {
                    cookieEmail = cookie.getValue();
                }
            }
        }
    %>
    <div class="auth-container">

        <div class="auth-card">
            <h2 class="auth-title">Đăng Nhập</h2>
            <p class="auth-subtitle">Đăng nhập để tiếp tục</p>

            <form action="${pageContext.request.contextPath}/auth/login"
                  method="post"
                  class="auth-form">

                <div class="form-group">


                    <c:if test="${msg != null}">
                        <p style="color: red">${msg}</p>
                    </c:if>


                    <label>Email <span>*</span></label>
                    <input type="email"
                           name="email"
                           placeholder="email@example.com"
                           required 
                           
                           value="${requestScope.cookieEmail}"
                           >
                </div>

                <div class="form-group">
                    <label>Mật khẩu <span>*</span></label>
                    <input type="password"
                           name="password"
                           placeholder="Nhập mật khẩu"
                           required>
                </div>

                <div class="form-row">
                    <label class="checkbox">
                        <input type="checkbox" name="rememberMe"
                               <c:if test="${cookie.remember_me.value == 'true'}">checked</c:if>>
                               Ghi nhớ
                        </label>
                        <a href="#" class="forgot-link">Quên mật khẩu?</a>
                    </div>

                    <button type="submit" class="btn-primary">
                        Đăng Nhập
                    </button>
                </form>

                <p class="auth-footer">
                    Chưa có tài khoản?
                    <a href="${pageContext.request.contextPath}/auth/register">Đăng ký</a>
            </p>
        </div>

    </div>
</section>
<c:if test="${not empty message}">
    <div class="toast-message ${messageType}">
        <i class="fa ${messageType == 'success' ? 'fa-check-circle' : 'fa-exclamation-circle'}"></i>
        ${message}
    </div>
        
    <script>
        setTimeout(function () {
            const toast = document.querySelector('.toast-message');
            if (toast) {
                toast.style.animation = 'slideOut 0.3s ease-out';
                setTimeout(() => toast.remove(), 300);
            }
        }, 3000);
    </script>   
</c:if>              
