<%@ page contentType="text/html;charset=UTF-8" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<section class="auth-page">
    <div class="auth-container">

        <div class="auth-card">
            <h2 class="auth-title">Đăng Ký</h2>
            <p class="auth-subtitle">Tạo tài khoản mới</p>

            <form action="${pageContext.request.contextPath}/auth/register"
                  method="post"
                  class="auth-form">

                <div class="form-group">
                    <label>Họ và tên <span>*</span></label>
                    <input type="text"
                           name="fullName"
                           placeholder="Nguyễn Văn A"
                           value="${user.fullName}"
                           required>
                </div>

                <div class="form-group">
                    <c:if test="${msg != null}">
                        <p style="color: red">${msg}</p>
                    </c:if>

                    <label>Email <span>*</span></label>
                    <input type="email"
                           name="email"
                           value="${user.email}"
                           placeholder="email@example.com"
                           required>
                </div>

                <div class="form-group">
                    <label>Mật khẩu <span>*</span></label>
                    <input type="password"
                           name="password"
                           value="${user.password}"
                           placeholder="Nhập mật khẩu"
                           required>
                </div>

                <div class="form-group">
                    <label>Nhập lại mật khẩu <span>*</span></label>
                    <input type="password"
                           name="confirmPassword"
                           placeholder="Nhập lại mật khẩu"
                           required>
                </div>

                <button type="submit" class="btn-primary">
                    Đăng Ký
                </button>
            </form>

            <p class="auth-footer">
                Đã có tài khoản?
                <a href="${pageContext.request.contextPath}/auth/login">Đăng nhập</a>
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
