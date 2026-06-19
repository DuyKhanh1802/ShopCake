<%-- 
    Document   : checkout
    Created on : Feb 13, 2026, 9:27:24 PM
    Author     : admin
--%>

<%@ page contentType="text/html;charset=UTF-8" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<section class="checkout-page">
    <div class="container">
        <h1 class="page-title">
            <i class="fa fa-credit-card"></i>
            Thanh Toán
        </h1>

        <form action="${pageContext.request.contextPath}/checkout" method="post">
            <div class="checkout-wrapper">
                <!-- LEFT: Thông tin giao hàng -->
                <div class="shipping-info">
                    <h2>
                        <i class="fa fa-map-marker-alt"></i>
                        Thông Tin Giao Hàng
                    </h2>

                    <div class="form-group">
                        <label for="fullName">
                            Họ và tên <span class="required">*</span>
                        </label>
                        <input type="text" 
                               id="fullName" 
                               name="fullName" 
                               value="${user.fullName}"
                               required>
                    </div>

                    <div class="form-group">
                        <label for="phone">
                            Số điện thoại <span class="required">*</span>
                        </label>
                        <input type="tel" 
                               id="phone" 
                               name="phone" 
                               value="${user.phone}"
                               required>
                    </div>

                    <div class="form-group">
                        <label for="address">
                            Địa chỉ <span class="required">*</span>
                        </label>
                        <input type="text" 
                               id="address" 
                               name="address" 
                               placeholder="Số nhà, tên đường"
                               required>
                    </div>

                    <div class="form-group">
                        <label for="city">
                            Tỉnh/Thành phố <span class="required">*</span>
                        </label>
                        <select id="city" name="city" required>
                            <option value="">-- Chọn Tỉnh/Thành phố --</option>
                            <option value="Hà Nội">Hà Nội</option>
                            <option value="Hồ Chí Minh">Hồ Chí Minh</option>
                            <option value="Đà Nẵng">Đà Nẵng</option>
                            <option value="Hải Phòng">Hải Phòng</option>
                            <option value="Cần Thơ">Cần Thơ</option>
                            <option value="Khác">Khác</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="note">
                            Ghi chú đơn hàng (tùy chọn)
                        </label>
                        <textarea id="note" 
                                  name="note" 
                                  rows="3" 
                                  placeholder="Ví dụ: Giao giờ hành chính, gọi trước khi đến..."></textarea>
                    </div>

                    <h2>
                        <i class="fa fa-credit-card"></i>
                        Phương Thức Thanh Toán
                    </h2>

                    <div class="payment-methods">
                        <label class="payment-option">
                            <input type="radio" 
                                   name="paymentMethod" 
                                   value="COD" 
                                   checked>
                            <div class="payment-card">
                                <i class="fa fa-money-bill-wave"></i>
                                <div>
                                    <strong>Thanh toán khi nhận hàng (COD)</strong>
                                    <p>Thanh toán bằng tiền mặt khi nhận hàng</p>
                                </div>
                            </div>
                        </label>

                        <label class="payment-option">
                            <input type="radio" 
                                   name="paymentMethod" 
                                   value="Banking">
                            <div class="payment-card">
                                <i class="fa fa-university"></i>
                                <div>
                                    <strong>Chuyển khoản ngân hàng</strong>
                                    <p>Chuyển khoản trước, giao hàng sau</p>
                                </div>
                            </div>
                        </label>

                        <label class="payment-option">
                            <input type="radio" 
                                   name="paymentMethod" 
                                   value="E-Wallet">
                            <div class="payment-card">
                                <i class="fa fa-wallet"></i>
                                <div>
                                    <strong>Ví điện tử</strong>
                                    <p>MoMo, ZaloPay, VNPay</p>
                                </div>
                            </div>
                        </label>
                    </div>
                </div>

                <!-- RIGHT: Đơn hàng -->
                <div class="order-summary">
                    <h2>
                        <i class="fa fa-shopping-bag"></i>
                        Đơn Hàng Của Bạn
                    </h2>

                    <div class="order-items">
                        <c:forEach items="${cartItems}" var="item">
                            <div class="order-item">
                                <img src="${item.productId.image}" alt="${item.productId.productName}">
                                <div class="item-info">
                                    <h4>${item.productId.productName}</h4>
                                    <p>Số lượng: ${item.quantity}</p>
                                </div>
                                <span class="item-price">
                                    <fmt:formatNumber value="${item.price * item.quantity}" pattern="#,###"/> đ
                                </span>
                            </div>
                        </c:forEach>
                    </div>

                    <div class="order-total">
                        <div class="total-row">
                            <span>Tạm tính:</span>
                            <span><fmt:formatNumber value="${subtotal}" pattern="#,###"/> đ</span>
                        </div>

                        <div class="total-row">
                            <span>Phí vận chuyển:</span>
                            <span class="${shippingFee == 0 ? 'free' : ''}">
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

                        <div class="total-divider"></div>

                        <div class="total-row final">
                            <span>Tổng cộng:</span>
                            <span><fmt:formatNumber value="${total}" pattern="#,###"/> đ</span>
                        </div>
                    </div>

                    <button type="submit" class="btn-place-order">
                        <i class="fa fa-check-circle"></i>
                        Đặt Hàng
                    </button>

                    <a href="${pageContext.request.contextPath}/cart" class="btn-back-cart">
                        <i class="fa fa-arrow-left"></i>
                        Quay lại giỏ hàng
                    </a>
                </div>
            </div>
        </form>
    </div>
</section>

<script>
function testVNPaySuccess() {
    window.location.href = '${pageContext.request.contextPath}/payment/vnpay-test-success?orderId=55';
}
</script>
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