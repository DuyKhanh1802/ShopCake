<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<div class="page-bg">
    <section class="page-title">
        <div>
            <h1>Thêm người dùng</h1>
            <p>Nhập thông tin người dùng mới</p>
        </div>
    </section>

    <form action="${pageContext.request.contextPath}/admin/user/add" method="post">
        <div class="form-grid">
            <div class="form-group">
                <label>Họ và tên *</label>
                <input name="fullName" value="${user.fullName}" placeholder="Nguyễn Văn A" required>
            </div>
            <div class="form-group">
                <label>Email *</label>
                <input name="email" type="email" value="${user.email}" placeholder="example@email.com" required>
            </div>
            <div class="form-group">
                <label>Số điện thoại</label>
                <input name="phone" type="number" value="${user.phone}" placeholder="0912 345 678">
            </div>
            <div class="form-group">
                <label>Vai trò *</label>
                <select name="roleId.roleId">
                    <option value="">-- Chọn vai trò --</option>
                    <option value="1">Admin</option>
                    <option value="2">Customer</option>
                </select>
            </div>
            <div class="form-group full">
                <label>Mật khẩu *</label>
                <input type="password" value="${user.password}" name="password" placeholder="Nhập mật khẩu" required>
            </div>
        </div>
        <div class="form-actions">
            <a href="${pageContext.request.contextPath}/admin/user" class="btn-cancel">Hủy</a>
            <button type="submit" class="btn-submit">Thêm người dùng</button>
        </div>
    </form>
</div>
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