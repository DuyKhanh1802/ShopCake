<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<div class="page-bg">
    <section class="page-title">
        <div>
            <h1>Thêm sản phẩm</h1>
            <p>Nhập thông tin sản phẩm mới</p>
        </div>
    </section>

    <div class="product-card">

        <form action="${pageContext.request.contextPath}/admin/productAd/add"
              method="post" >

            <div class="form-grid">

                <div>
                    <label>Tên sản phẩm *</label>
                    <input name="productName"
                           value="${products.productName}"
                           placeholder="Bánh kem..." required>
                </div>

                <div>
                    <label>Danh mục *</label>
                    <select name="categoryId.categoryId" required>
                        <option value="">-- Chọn danh mục --</option>
                        <c:forEach items="${categories}" var="c">
                            <option value="${c.categoryId}">
                                ${c.categoryName}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div>
                    <label>Giá bán *</label>
                    <input type="number"
                           value="${products.price}"
                           name="price" required>
                </div>

                <div>
                    <label>Số lượng *</label>
                    <input type="number" 
                           value="${products.stockQuantity}"
                           name="stockQuantity" required>
                </div>

                <div class="full">
                    <label>URL hình ảnh</label>
                    <input name="image" 
                           value="${products.image}"
                           placeholder="https://...">
                </div>

            </div>

            <div class="modal-footer">
                <a href="${pageContext.request.contextPath}/admin/productAd"
                   class="btn-cancel">Hủy</a>
                <button class="btn-submit">Thêm sản phẩm</button>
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