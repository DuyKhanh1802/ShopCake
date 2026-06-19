<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<section class="order-success-page">
    <%-- Confetti Animation Background --%>
    <div class="confetti-container">
        <div class="confetti"></div>
        <div class="confetti"></div>
        <div class="confetti"></div>
        <div class="confetti"></div>
        <div class="confetti"></div>
        <div class="confetti"></div>
        <div class="confetti"></div>
        <div class="confetti"></div>
        <div class="confetti"></div>
        <div class="confetti"></div>
    </div>
    
    <div class="container">
        <div class="success-wrapper">
            
            <%-- Left Side: Success Animation --%>
            <div class="success-animation">
                <div class="success-checkmark">
                    <div class="check-icon">
                        <span class="icon-line line-tip"></span>
                        <span class="icon-line line-long"></span>
                        <div class="icon-circle"></div>
                        <div class="icon-fix"></div>
                    </div>
                </div>
                
                <h1 class="success-title">Đặt Hàng Thành Công!</h1>
                <p class="success-subtitle">
                    Cảm ơn bạn đã tin tưởng và mua hàng tại <strong>Sweet Bakery</strong>
                </p>
                
                <div class="order-number">
                    <span class="label">Mã đơn hàng:</span>
                    <span class="number">#${order.orderId}</span>
                </div>
                
                <%-- Timeline --%>
                <div class="order-timeline">
                    <div class="timeline-item active">
                        <div class="timeline-icon">
                            <i class="fa fa-check"></i>
                        </div>
                        <div class="timeline-content">
                            <h4>Đơn hàng đã đặt</h4>
                            <p>
                                <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                            </p>
                        </div>
                    </div>
                    
                    <div class="timeline-item">
                        <div class="timeline-icon">
                            <i class="fa fa-box"></i>
                        </div>
                        <div class="timeline-content">
                            <h4>Đang xử lý</h4>
                            <p>Dự kiến trong 1-2 giờ</p>
                        </div>
                    </div>
                    
                    <div class="timeline-item">
                        <div class="timeline-icon">
                            <i class="fa fa-truck"></i>
                        </div>
                        <div class="timeline-content">
                            <h4>Đang giao hàng</h4>
                            <p>Dự kiến 24-48 giờ</p>
                        </div>
                    </div>
                    
                    <div class="timeline-item">
                        <div class="timeline-icon">
                            <i class="fa fa-home"></i>
                        </div>
                        <div class="timeline-content">
                            <h4>Đã giao hàng</h4>
                            <p>Chúc bạn ngon miệng!</p>
                        </div>
                    </div>
                </div>
            </div>
            
            <%-- Right Side: Order Details --%>
            <div class="order-details-card">
                <%-- Header --%>
                <div class="card-header">
                    <i class="fa fa-receipt"></i>
                    <h2>Chi Tiết Đơn Hàng</h2>
                </div>
                
                <%-- Order Info --%>
                <div class="card-body">
                    <div class="info-section">
                        <div class="info-item">
                            <i class="fa fa-calendar-alt"></i>
                            <div>
                                <span class="label">Ngày đặt hàng</span>
                                <span class="value">
                                    <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                                </span>
                            </div>
                        </div>
                        
                        <div class="info-item">
                            <i class="fa fa-map-marker-alt"></i>
                            <div>
                                <span class="label">Địa chỉ giao hàng</span>
                                <span class="value">${order.shippingAddress}</span>
                            </div>
                        </div>
                        
                        <div class="info-item">
                            <i class="fa fa-credit-card"></i>
                            <div>
                                <span class="label">Thanh toán</span>
                                <span class="value">
                                    <c:choose>
                                        <c:when test="${order.paymentMethod == 'COD'}">
                                            Thanh toán khi nhận hàng (COD)
                                        </c:when>
                                        <c:when test="${order.paymentMethod == 'Banking'}">
                                            Chuyển khoản ngân hàng
                                        </c:when>
                                        <c:otherwise>
                                            ${order.paymentMethod}
                                        </c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                        </div>
                    </div>
                    
                    <%-- Products --%>
                    <div class="products-section">
                        <h3>
                            <i class="fa fa-shopping-bag"></i>
                            Sản Phẩm (${orderDetails.size()})
                        </h3>
                        
                        <div class="products-list">
                            <c:forEach items="${orderDetails}" var="item">
                                <div class="product-row">
                                    <div class="product-image">
                                        <img src="${item.productId.image}" 
                                             alt="${item.productId.productName}">
                                        <span class="quantity-badge">${item.quantity}</span>
                                    </div>
                                    
                                    <div class="product-info">
                                        <h4>${item.productId.productName}</h4>
                                        <p class="category">${item.productId.categoryId.categoryName}</p>
                                        <p class="unit-price">
                                            <fmt:formatNumber value="${item.price}" pattern="#,###"/>đ × ${item.quantity}
                                        </p>
                                    </div>
                                    
                                    <div class="product-total">
                                        <fmt:formatNumber value="${item.price * item.quantity}" pattern="#,###"/>đ
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                    
                    <%-- Total --%>
                    <div class="order-total-section">
                        <div class="total-row">
                            <span>Tổng tiền:</span>
                            <span class="total-amount">
                                <fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/>đ
                            </span>
                        </div>
                    </div>
                </div>
                
                <%-- Actions --%>
                <div class="card-actions">
                    <a href="${pageContext.request.contextPath}/order/detail/${order.orderId}" 
                       class="btn btn-primary">
                        <i class="fa fa-eye"></i>
                        <span>Xem Chi Tiết</span>
                    </a>
                    
                    <a href="${pageContext.request.contextPath}/product" 
                       class="btn btn-outline">
                        <i class="fa fa-shopping-bag"></i>
                        <span>Tiếp Tục Mua Sắm</span>
                    </a>
                </div>
            </div>
            
        </div>
        
        <%-- Bottom CTA --%>
        <div class="bottom-cta">
            <div class="cta-content">
                <i class="fa fa-heart"></i>
                <p>Cảm ơn bạn đã tin tưởng Sweet Bakery!</p>
                <p class="small">Chúng tôi sẽ liên hệ với bạn sớm nhất.</p>
            </div>
            
            <a href="${pageContext.request.contextPath}/order/history" class="btn-view-all">
                Xem Tất Cả Đơn Hàng
                <i class="fa fa-arrow-right"></i>
            </a>
        </div>
    </div>
</section>