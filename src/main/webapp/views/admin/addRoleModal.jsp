<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="page-bg">
    <section class="page-title">
        <div>
            <h1>Thêm vai trò</h1>
            <p>Nhập thông tin vai trò mới</p>
        </div>
    </section>

    <div class="form-box">
        <form method="post" action="${pageContext.request.contextPath}/admin/role/add">
            <label>Tên vai trò *</label>
            <input name="roleName" value="${role.roleName}" placeholder="VD: Manager, Moderator..." required>
            <div class="form-actions">
                <a href="${pageContext.request.contextPath}/admin/role" class="btn-cancel">Hủy</a>
                <button type="submit" class="btn-add">Thêm vai trò</button>
            </div>
        </form>
    </div>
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