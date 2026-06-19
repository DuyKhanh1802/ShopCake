<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<div class="page-bg">
    <section class="page-title">
        <div>
            <h1>Thêm danh mục</h1>
            <p>Nhập thông tin danh mục mới</p>
        </div>
    </section>

    <div class="form-box">
        <form action="${pageContext.request.contextPath}/admin/categories/add" method="post">
            <label for="name">Tên danh mục *</label>
            <input type="text" id="name" name="categoryName"
                   value="${category.categoryName}"
                   placeholder="Cupcake..." required>
            <label for="description">Mô tả</label>
            <textarea id="description" name="description"
                      value="${category.description}"
                      placeholder="Mô tả danh mục..."></textarea>
            <div class="form-actions">
                <a href="${pageContext.request.contextPath}/admin/categories" class="btn-cancel">Hủy</a>
                <button type="submit" class="btn-add" >Thêm danh mục</button>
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