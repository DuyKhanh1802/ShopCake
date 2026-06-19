<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<div class="page-bg">
    <section class="page-title">
        <div>
            <h1>Cập nhật danh mục</h1>
            <p>Chỉnh sửa thông tin danh mục</p>
        </div>
    </section>

    <div class="form-box">
        <form method="post" action="${pageContext.request.contextPath}/admin/categories/edit">
            <input type="hidden" name="categoryId" value="${category.categoryId}">
            <label>Tên danh mục *</label>
            <input name="categoryName" value="${category.categoryName}" required>
            <label>Mô tả</label>
            <textarea name="description">${category.description}</textarea>
            <div class="form-actions">
                <a href="${pageContext.request.contextPath}/admin/categories" class="btn-cancel">Hủy</a>
                <button type="submit" class="btn-add">Cập nhật</button>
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