<%-- 
    Document   : orderDetails
    Created on : Feb 14, 2026, 10:53:58 AM
    Author     : admin
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<section class="order-detail-page">
    <div class="container">
        
        <%-- PAGE HEADER --%>
        <div class="page-header">
            <a href="${pageContext.request.contextPath}/order/history" class="btn-back">
                <i class="fa fa-arrow-left"></i>
                Quay lại
            </a>
            
            <h1 class="page-title">
                Chi Tiết Đơn Hàng #${order.orderId}
            </h1>
            
            <span class="status-badge status-${order.status}">
                <c:choose>
                    <c:when test="${order.status == 'Pending'}">
                        <i class="fa fa-clock"></i> Chờ xử lý
                    </c:when>
                    <c:when test="${order.status == 'Processing'}">
                        <i class="fa fa-box"></i> Đang xử lý
                    </c:when>
                    <c:when test="${order.status == 'Completed'}">
                        <i class="fa fa-check-circle"></i> Hoàn thành
                    </c:when>
                    <c:when test="${order.status == 'Delivered'}">
                        <i class="fa fa-truck"></i> Đã giao hàng
                    </c:when>
                    <c:when test="${order.status == 'Cancelled'}">
                        <i class="fa fa-times-circle"></i> Đã hủy
                    </c:when>
                </c:choose>
            </span>
        </div>
        
        <%-- DETAIL WRAPPER --%>
        <div class="detail-wrapper">
            
            <%-- LEFT: THÔNG TIN ĐƠN HÀNG --%>
            <div class="order-info-section">
                
                <%-- Info Card --%>
                <div class="info-card">
                    <h3>
                        <i class="fa fa-info-circle"></i>
                        Thông Tin Đơn Hàng
                    </h3>
                    
                    <div class="info-row">
                        <strong>Mã đơn hàng:</strong>
                        <span>#${order.orderId}</span>
                    </div>
                    
                    <div class="info-row">
                        <strong>Ngày đặt:</strong>
                        <span>
                            <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                        </span>
                    </div>
                    
                    <div class="info-row">
                        <strong>Trạng thái:</strong>
                        <span class="status-text status-${order.status}">
                            <c:choose>
                                <c:when test="${order.status == 'Pending'}">Chờ xử lý</c:when>
                                <c:when test="${order.status == 'Processing'}">Đang xử lý</c:when>
                                <c:when test="${order.status == 'Completed'}">Hoàn thành</c:when>
                                <c:when test="${order.status == 'Delivered'}">Đã giao hàng</c:when>
                                <c:when test="${order.status == 'Cancelled'}">Đã hủy</c:when>
                            </c:choose>
                        </span>
                    </div>
                </div>
                
                <%-- Address Card --%>
                <div class="info-card">
                    <h3>
                        <i class="fa fa-map-marker-alt"></i>
                        Địa Chỉ Giao Hàng
                    </h3>
                    <p>${order.shippingAddress}</p>
                </div>
                
                <%-- Payment Card --%>
                <div class="info-card">
                    <h3>
                        <i class="fa fa-credit-card"></i>
                        Phương Thức Thanh Toán
                    </h3>
                    <p>${order.paymentMethod}</p>
                </div>
                
                <%-- Cancel Button (chỉ hiện khi Pending) --%>
                <c:if test="${order.status == 'Pending'}">
                    <form action="${pageContext.request.contextPath}/order/cancel/${order.orderId}" 
                          method="post"
                          onsubmit="return confirm('Bạn có chắc muốn hủy đơn hàng này?')">
                        <button type="submit" class="btn-cancel-order">
                            <i class="fa fa-times-circle"></i>
                            Hủy Đơn Hàng
                        </button>
                    </form>
                </c:if>
            </div>
            
            <%-- RIGHT: DANH SÁCH SẢN PHẨM --%>
            <div class="products-section">
                <h3>
                    <i class="fa fa-shopping-bag"></i>
                    Sản Phẩm Đã Đặt
                </h3>
                
                <div class="products-list">
                    <c:forEach items="${orderDetails}" var="item">
                        <div class="product-item">
                            <img src="${item.productId.image}" 
                                 alt="${item.productId.productName}"
                                 onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.png'">
                            
                            <div class="product-info">
                                <h4>${item.productId.productName}</h4>
                                <p class="product-category">
                                    ${item.productId.categoryId.categoryName}
                                </p>
                                <p class="product-price">
                                    <fmt:formatNumber value="${item.price}" pattern="#,###"/> đ × ${item.quantity}
                                </p>
                            </div>
                            
                            <div class="product-total">
                                <fmt:formatNumber value="${item.price * item.quantity}" pattern="#,###"/> đ
                            </div>
                        </div>
                    </c:forEach>
                </div>
                
                <%-- Order Summary --%>
                <div class="order-summary">
                    <div class="summary-row">
                        <span>Tổng tiền:</span>
                        <span class="total-amount">
                            <fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/> đ
                        </span>
                    </div>
                </div>
            </div>
            
        </div>
    </div>
</section>