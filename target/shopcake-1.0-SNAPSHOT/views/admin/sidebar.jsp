<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<div class="sidebar">
    <h2>📦 Bakery Admin</h2>
    <a href="${pageContext.request.contextPath}/admin/dashboard" 
       class="${pageTitle == 'Dashboard' ? 'active' : ''}">
        Dashboard
    </a>
    <a href="${pageContext.request.contextPath}/admin/productAd"
       class="${pageTitle == 'Sản phẩm' ? 'active' : ''}">
        Quản lý sản phẩm
    </a>
    <a href="${pageContext.request.contextPath}/admin/categories"
       class="${pageTitle == 'Danh mục' ? 'active' : ''}">
        Danh mục bánh
    </a>
    <a href="${pageContext.request.contextPath}/admin/orders"
       class="${pageTitle == 'Đơn hàng' ? 'active' : ''}">
        Quản lý đơn hàng
    </a>
    <a href="${pageContext.request.contextPath}/admin/user"
       class="${pageTitle == 'Người dùng' ? 'active' : ''}">
        Quản lý người dùng
    </a>
    <a href="${pageContext.request.contextPath}/admin/role"
       class="${pageTitle == 'Vai trò' || pageTitle == 'Thêm vai trò' || pageTitle == 'Cập nhật vai trò' ? 'active' : ''}">
        Vai trò
    </a>
    <a href="${pageContext.request.contextPath}/admin/revenue"
       class="${pageTitle == 'Doanh thu' ? 'active' : ''}">
        Báo cáo doanh thu
    </a>
    <br>
    <a style="color:red" href="${pageContext.request.contextPath}/auth/logout">
        Đăng xuất
    </a>
</div>