<%-- 
    Document   : editProductModal
    Created on : Feb 5, 2026, 9:41:48 AM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>

<div class="page-bg">
    <section class="page-title">
        <div>
            <h1>Cập nhật sản phẩm</h1>
            <p>Chỉnh sửa thông tin sản phẩm</p>
        </div>
    </section>

    <div class="product-card">

        <form action="${pageContext.request.contextPath}/admin/productAd/edit" method="post">

            <input type="hidden" name="productId" value="${products.productId}">

            <div class="form-grid">

                <div>
                    <label>Tên sản phẩm *</label>
                    <input name="productName"
                          
                           value="${products.productName}" required>
                </div>

                <div>
                    <label>Danh mục *</label>
                    <select name="categoryId.categoryId" required>
                        <c:forEach items="${categories}" var="c">
                            <option value="${c.categoryId}"
                                    ${c.categoryId == product.categoryId.categoryId ? 'selected' : ''}>
                                ${c.categoryName}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div>
                    <label>Giá bán *</label>
                    <input type="number" name="price"
                           value="${products.price}" required>
                </div>

                <div>
                    <label>Số lượng *</label>
                    <input type="number" name="stockQuantity"
                           value="${products.stockQuantity}" required>
                </div>

                <div class="full">
                    <label>URL hình ảnh</label>
                    <input name="image"
                           value="${products.image}">
                </div>

            </div>

            <div class="modal-footer">
                <a href="${pageContext.request.contextPath}/admin/productAd"
                   class="btn-cancel">Hủy</a>
                <button class="btn-submit">Cập nhật</button>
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