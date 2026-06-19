<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<div class="page-bg">
    <section class="page-title">
        <div>
            <h1>Cập nhật người dùng</h1>
            <p>Chỉnh sửa thông tin người dùng</p>
        </div>
    </section>

    <form action="${pageContext.request.contextPath}/admin/user/edit" method="post">
        <input type="hidden" name="userId" value="${user.userId}">
        <div class="form-grid">
            <div class="form-group">
                <label>Họ và tên *</label>
                <input name="fullName" value="${user.fullName}" required>
            </div>
            <div class="form-group">
                <label>Email *</label>
                <input name="email" value="${user.email}" >
            </div>
            <div class="form-group">
                <label>Số điện thoại</label>
                <input name="phone" value="${user.phone}">
            </div>
            <div class="form-group">
                <label>Vai trò *</label>
                <select name="roleId.roleId">
                    <option value="1" ${user.roleId.roleId == 1 ? 'selected' : ''}>Admin</option>
                    <option value="2" ${user.roleId.roleId == 2 ? 'selected' : ''}>Customer</option>
                </select>
            </div>
            <div class="form-group full">
                <label>Mật khẩu mới</label> 
                <input type="password" name="password" value="${user.password}" placeholder="Để trống nếu không muốn đổi">
                <div class="form-note">Để trống nếu không muốn đổi mật khẩu</div>
            </div>
        </div>
        <div class="form-actions">
            <a href="${pageContext.request.contextPath}/admin/user" class="btn-cancel">Hủy</a>
            <button type="submit" class="btn-submit">Cập nhật</button>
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