<%@ page contentType="text/html;charset=UTF-8" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<section class="cart-page">
    <div class="container">
        <h1 class="page-title">🛒 Giỏ Hàng Của Bạn</h1>

        <c:choose>
            <%-- Giỏ hàng có sản phẩm --%>
            <c:when test="${not empty cartItems}">
                <div class="cart-wrapper">
                    <%-- LEFT: Danh sách sản phẩm --%>
                    <div class="cart-items">
                        <div class="cart-header">
                            <h3>
                                <i class="fa fa-shopping-bag"></i>
                                Sản phẩm trong giỏ (${cartItems.size()})
                            </h3>
                            <a href="${pageContext.request.contextPath}/cart/clear" 
                               class="clear-cart"
                               onclick="return confirm('Bạn có chắc muốn xóa toàn bộ giỏ hàng?')">
                                <i class="fa fa-trash"></i> Xóa tất cả
                            </a>
                        </div>

                        <c:forEach items="${cartItems}" var="item" varStatus="status">
                            <div class="cart-item" style="animation-delay: ${status.index * 0.1}s">
                                <%-- Product Image --%>
                                <div class="item-image">
                                    <img src="${item.productId.image}" 
                                         alt="${item.productId.productName}"
                                         onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.png'">
                                </div>

                                <%-- Product Info --%>
                                <div class="item-info">
                                    <h3>${item.productId.productName}</h3>
                                    <p class="category">
                                        <i class="fa fa-tag"></i>
                                        ${item.productId.categoryId.categoryName}
                                    </p>
                                    <p class="price-unit">
                                        <fmt:formatNumber value="${item.price}" pattern="#,###"/> đ
                                    </p>
                                </div>

                                <%-- Quantity Control --%>
                                <div class="item-quantity">
                                    <label>Số lượng</label>
                                    <div class="quantity-control">
                                        <form action="${pageContext.request.contextPath}/cart/decrease/${item.orderDetailId}" 
                                              method="post" style="display:inline;">
                                            <button type="submit" class="qty-btn qty-minus" title="Giảm">
                                                <i class="fa fa-minus"></i>
                                            </button>
                                        </form>

                                        <input type="number" 
                                               value="${item.quantity}" 
                                               class="qty-input"
                                               readonly>

                                        <form action="${pageContext.request.contextPath}/cart/increase/${item.orderDetailId}" 
                                              method="post" style="display:inline;">
                                            <button type="submit" class="qty-btn qty-plus" title="Tăng">
                                                <i class="fa fa-plus"></i>
                                            </button>
                                        </form>
                                    </div>
                                </div>

                                <%-- Item Total --%>
                                <div class="item-total">
                                    <label>Thành tiền</label>
                                    <p class="total-price">
                                        <fmt:formatNumber value="${item.price * item.quantity}" pattern="#,###"/> đ
                                    </p>
                                </div>

                                <%-- Delete Button --%>
                                <a href="${pageContext.request.contextPath}/cart/remove/${item.orderDetailId}" 
                                   class="delete-btn"
                                   onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này?')"
                                   title="Xóa">
                                    <i class="fa fa-trash-alt"></i>
                                </a>
                            </div>
                        </c:forEach>
                    </div>

                    <%-- RIGHT: Order Summary --%>
                    <div class="order-summary">
                        <h2>
                            <i class="fa fa-receipt"></i>
                            Tổng Đơn Hàng
                        </h2>

                        <div class="summary-content">
                            <div class="summary-row">
                                <span>Tạm tính:</span>
                                <span class="amount">
                                    <fmt:formatNumber value="${subtotal}" pattern="#,###"/> đ
                                </span>
                            </div>

                            <div class="summary-row">
                                <span>
                                    Phí vận chuyển:
                                    <i class="fa fa-info-circle" title="Miễn phí cho đơn > 200.000đ"></i>
                                </span>
                                <span class="amount ${shippingFee == 0 ? 'free' : ''}">
                                    <c:choose>
                                        <c:when test="${shippingFee == 0}">
                                            Miễn phí
                                        </c:when>
                                        <c:otherwise>
                                            <fmt:formatNumber value="${shippingFee}" pattern="#,###"/> đ
                                        </c:otherwise>
                                    </c:choose>
                                </span>
                            </div>

                            <div class="summary-divider"></div>

                            <div class="summary-row total">
                                <span>Tổng cộng:</span>
                                <span class="amount">
                                    <fmt:formatNumber value="${total}" pattern="#,###"/> đ
                                </span>
                            </div>

                            <div class="summary-note">
                                <i class="fa fa-shield-alt"></i>
                                Giá đã bao gồm VAT
                            </div>
                        </div>

                        <div class="summary-actions">
                            <a href="${pageContext.request.contextPath}/checkout" 
                               class="btn-checkout">
                                <i class="fa fa-credit-card"></i>
                                Thanh Toán
                            </a>

                            <a href="${pageContext.request.contextPath}/page/product" 
                               class="btn-continue">
                                <i class="fa fa-arrow-left"></i>
                                Tiếp Tục Mua Sắm
                            </a>
                        </div>

                        <%-- Voucher Section (Optional) --%>
                        <div class="voucher-section">
                            <h4>
                                <i class="fa fa-ticket-alt"></i>
                                Mã giảm giá
                            </h4>
                            <div class="voucher-input">
                                <input type="text" placeholder="Nhập mã giảm giá">
                                <button class="btn-apply">Áp dụng</button>
                            </div>
                        </div>
                    </div>
                </div>
            </c:when>

            <%-- Giỏ hàng trống --%>
            <c:otherwise>
                <div class="empty-cart">
                    <div class="empty-icon">
                        <i class="fa fa-shopping-cart"></i>
                    </div>
                    <h3>Giỏ hàng của bạn đang trống</h3>
                    <p>Hãy thêm sản phẩm yêu thích vào giỏ hàng nhé!</p>
                    <a href="${pageContext.request.contextPath}/page/product" class="btn-shopping">
                        <i class="fa fa-shopping-bag"></i>
                        Khám phá sản phẩm
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<%-- Success/Error Messages --%>
<%-- Success/Error Messages --%>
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