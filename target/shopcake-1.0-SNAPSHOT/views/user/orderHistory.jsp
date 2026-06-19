<%-- 
    Document   : order
    Created on : Feb 14, 2026, 10:50:50 AM
    Author     : admin
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<section class="order-history-page">
    <div class="container">
        <h1 class="page-title">
            <i class="fa fa-history"></i>
            Lịch Sử Đơn Hàng
        </h1>
        
        <c:choose>
            <%-- CÓ ĐƠN HÀNG --%>
            <c:when test="${not empty orders}">
                <div class="orders-list">
                    <c:forEach items="${orders}" var="order" varStatus="status">
                        <div class="order-card" style="animation-delay: ${status.index * 0.1}s">
                            
                            <%-- ORDER HEADER --%>
                            <div class="order-header">
                                <div class="order-info">
                                    <h3>Đơn hàng #${order.orderId}</h3>
                                    <p class="order-date">
                                        <i class="fa fa-calendar"></i>
                                        <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                                    </p>
                                </div>
                                
                                <div class="order-status">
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
                            </div>
                            
                            <%-- ORDER BODY --%>
                            <div class="order-body">
                                <div class="order-details">
                                    <div class="detail-row">
                                        <i class="fa fa-map-marker-alt"></i>
                                        <div>
                                            <strong>Địa chỉ giao hàng:</strong>
                                            <p>${order.shippingAddress}</p>
                                        </div>
                                    </div>
                                    
                                    <div class="detail-row">
                                        <i class="fa fa-credit-card"></i>
                                        <div>
                                            <strong>Phương thức thanh toán:</strong>
                                            <p>${order.paymentMethod}</p>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="order-total">
                                    <span>Tổng tiền:</span>
                                    <span class="total-amount">
                                        <fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/> đ
                                    </span>
                                </div>
                            </div>
                            
                            <%-- ORDER FOOTER --%>
                            <div class="order-footer">
                                <a href="${pageContext.request.contextPath}/order/detail/${order.orderId}" 
                                   class="btn-view-detail">
                                    <i class="fa fa-eye"></i>
                                    Xem chi tiết
                                </a>
                                
                                <c:if test="${order.status == 'Pending'}">
                                    <form action="${pageContext.request.contextPath}/order/cancel/${order.orderId}" 
                                          method="post" 
                                          style="display: inline;"
                                          onsubmit="return confirm('Bạn có chắc muốn hủy đơn hàng này?')">
                                        <button type="submit" class="btn-cancel">
                                            <i class="fa fa-times"></i>
                                            Hủy đơn
                                        </button>
                                    </form>
                                </c:if>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            
            <%-- CHƯA CÓ ĐƠN HÀNG --%>
            <c:otherwise>
                <div class="empty-orders">
                    <div class="empty-icon">
                        <i class="fa fa-shopping-bag"></i>
                    </div>
                    <h3>Bạn chưa có đơn hàng nào</h3>
                    <p>Hãy khám phá và mua sắm những sản phẩm tuyệt vời!</p>
                    <a href="${pageContext.request.contextPath}/product" class="btn-shopping">
                        <i class="fa fa-shopping-cart"></i>
                        Mua sắm ngay
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<%-- TOAST NOTIFICATION --%>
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