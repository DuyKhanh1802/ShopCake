<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<div class="page-bg">
    <section class="page-title">
        <div>
            <h1>Quản lý sản phẩm</h1>
            <p>Thêm, sửa, xóa sản phẩm bánh</p>
        </div>

        <a href="${pageContext.request.contextPath}/admin/productAd/add"
           class="btn-add">
            <i class="fa fa-plus"></i> Thêm sản phẩm
        </a>
    </section>

    <div class="product-card">

        <div class="product-top">
            <div>
                <strong>Danh sách sản phẩm</strong>
                <div class="total">Tổng cộng: ${products.size()}</div>
            </div>

            <form method="get" action="${pageContext.request.contextPath}/admin/productAd" class="search-form">
                <div class="search-box">
                    <i class="fa fa-search"></i>
                    <input type="text" 
                           name="search"
                           placeholder="Tìm kiếm sản phẩm..."
                           value="${searchKeyword}"
                           value="${price}">
                    <button type="submit" class="btn-search">Tìm</button>
                </div>
            </form>
        </div>

        <table class="product-table">
            <thead>
                <tr>
                    <th>Hình ảnh</th>
                    <th>Tên sản phẩm</th>
                    <th>Danh mục</th>
                    <th>Giá</th>
                    <th>Kho</th>
                    <th>Trạng thái</th>
                    <th>Thao tác</th>
                </tr>
            </thead>

            <tbody>

                <c:forEach items="${products}" var="p">
                    <tr>

                        <td>
                            <img src="${p.image}" width="60">
                        </td>

                        <td><b>${p.productName}</b></td>

                        <td>${p.categoryId.categoryName}</td>

                        <td>${p.price} đ</td>

                        <td>${p.stockQuantity}</td>

                        <td>
                            <c:if test="${p.stockQuantity > 0}">
                                <span class="status green">Còn hàng</span>
                            </c:if>

                            <c:if test="${p.stockQuantity == 0}">
                                <span class="status red">Hết hàng</span>
                            </c:if>
                        </td>

                        <td class="actions">

                            <a href="${pageContext.request.contextPath}/admin/productAd/edit/${p.productId}">
                                <i class="fa fa-pen"></i>
                            </a>

                            <a href="${pageContext.request.contextPath}/admin/productAd/delete/${p.productId}"
                               onclick="return confirm('Xóa sản phẩm?')">
                                <i class="fa fa-trash"></i>
                            </a>

                        </td>

                    </tr>
                </c:forEach>

            </tbody>
        </table>

    </div>
</div>
<c:if test="${not empty message}">
    <div class="toast-message ${messageType}">
        <i class="fa ${messageType == 'success' ? 'fa-check-circle' : 'fa-exclamation-circle'}"></i>
        ${message}
    </div>

    <style>
        .toast-message {
            position: fixed;
            top: 100px;
            right: 20px !important;
            background: white;
            padding: 14px 22px;
            border-radius: 12px !important;
            box-shadow: 0 8px 24px rgba(13,31,60,0.12) !important;
            display: flex;
            align-items: center;
            gap: 12px !important;
            z-index: 9999;
            animation: slideInRight 0.4s ease-out !important;
        }

        .toast-message.success {
            border-left: 4px solid #2E7D5A;
        }
        .toast-message.success i {
            color: #2E7D5A;
            font-size: 19px;
        }
        .toast-message.error   {
            border-left: 4px solid #B83232;
        }
        .toast-message.error i {
            color: #B83232;
            font-size: 19px;
        }

        @keyframes slideInRight {
            from {
                transform: translateX(400px);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }

        @keyframes slideOut {
            to {
                opacity: 0;
                transform: translateX(400px);
            }
        }
    </style>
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

