<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<div class="page-bg">

    <%-- Page Title --%>
    <section class="page-title">
        <div>
            <h1>Chi Tiết Đơn Hàng</h1>
            <p>Theo dõi và cập nhật trạng thái đơn hàng</p>
        </div>
        <div style="display:flex;align-items:center;gap:12px;flex-shrink:0;">
            <a href="${pageContext.request.contextPath}/admin/orders" class="btn-back">
                <i class="fa fa-arrow-left"></i> Quay lại
            </a>
            <span class="order-id-badge">#${order.orderId}</span>
            <span class="status-badge ${order.status}">
                <c:choose>
                    <c:when test="${order.status == 'Pending'}"><i class="fa fa-hourglass-half"></i> Chờ Xử Lý</c:when>
                    <c:when test="${order.status == 'Processing'}"><i class="fa fa-cog"></i> Đang Xử Lý</c:when>
                    <c:when test="${order.status == 'Delivered'}"><i class="fa fa-truck"></i> Đang Giao</c:when>
                    <c:when test="${order.status == 'Completed'}"><i class="fa fa-check-circle"></i> Hoàn Thành</c:when>
                    <c:when test="${order.status == 'Cancelled'}"><i class="fa fa-ban"></i> Đã Hủy</c:when>
                </c:choose>
            </span>
        </div>
    </section>

    <%-- Toast --%>
    <c:if test="${not empty message}">
        <div class="toast ${messageType}">
            <i class="fa ${messageType == 'success' ? 'fa-check-circle' : 'fa-exclamation-circle'}"></i>
            <span>${message}</span>
        </div>
    </c:if>

    <%-- Timeline --%>
    <div class="status-timeline">
        <div class="timeline-item ${order.status == 'Pending' || order.status == 'Processing' ||
                                     order.status == 'Delivered' || order.status == 'Completed' ? 'done' : ''}
                                  ${order.status == 'Pending' ? 'current' : ''}">
            <div class="tl-icon"><i class="fa fa-hourglass-half"></i></div>
            <span>Chờ Xử Lý</span>
        </div>
        <div class="tl-line ${order.status == 'Processing' || order.status == 'Delivered' || order.status == 'Completed' ? 'done' : ''}"></div>

        <div class="timeline-item ${order.status == 'Processing' || order.status == 'Delivered' || order.status == 'Completed' ? 'done' : ''}
                                  ${order.status == 'Processing' ? 'current' : ''}">
            <div class="tl-icon"><i class="fa fa-cog"></i></div>
            <span>Đang Xử Lý</span>
        </div>
        <div class="tl-line ${order.status == 'Delivered' || order.status == 'Completed' ? 'done' : ''}"></div>

        <div class="timeline-item ${order.status == 'Delivered' || order.status == 'Completed' ? 'done' : ''}
                                  ${order.status == 'Delivered' ? 'current' : ''}">
            <div class="tl-icon"><i class="fa fa-truck"></i></div>
            <span>Đang Giao</span>
        </div>
        <div class="tl-line ${order.status == 'Completed' ? 'done' : ''}"></div>

        <div class="timeline-item ${order.status == 'Completed' ? 'done current' : ''}">
            <div class="tl-icon"><i class="fa fa-check-circle"></i></div>
            <span>Hoàn Thành</span>
        </div>

        <c:if test="${order.status == 'Cancelled'}">
            <div class="tl-line cancelled"></div>
            <div class="timeline-item cancelled current">
                <div class="tl-icon"><i class="fa fa-ban"></i></div>
                <span>Đã Hủy</span>
            </div>
        </c:if>
    </div>

    <%-- Main Grid --%>
    <div class="detail-grid">

        <%-- CỘT TRÁI --%>
        <div class="col-left">
            <div class="card">
                <div class="card-header">
                    <div class="card-icon products"><i class="fa fa-shopping-basket"></i></div>
                    <h3>Sản Phẩm Đặt Mua</h3>
                    <span class="item-count">${orderDetails.size()} sản phẩm</span>
                </div>
                <div class="products-list">
                    <c:forEach items="${orderDetails}" var="detail" varStatus="loop">
                        <div class="product-row ${loop.last ? 'last' : ''}">
                            <div class="product-img">
                                <c:choose>
                                    <c:when test="${not empty detail.productId.image}">
                                        <img src="${pageContext.request.contextPath}/assets/images/${detail.productId.image}"
                                             alt="${detail.productId.productName}">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="img-placeholder"><i class="fa fa-birthday-cake"></i></div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="product-info">
                                <span class="product-name">${detail.productId.productName}</span>
                                <span class="product-price">
                                    <fmt:formatNumber value="${detail.price}" pattern="#,###"/>đ / cái
                                </span>
                            </div>
                            <div class="product-qty">
                                <span class="qty-label">SL</span>
                                <span class="qty-val">x${detail.quantity}</span>
                            </div>
                            <div class="product-total">
                                <fmt:formatNumber value="${detail.price * detail.quantity}" pattern="#,###"/>đ
                            </div>
                        </div>
                    </c:forEach>
                </div>
                <div class="order-summary">
                    <div class="summary-row">
                        <span>Tạm tính</span>
                        <span><fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/>đ</span>
                    </div>
                    <div class="summary-row">
                        <span>Phí vận chuyển</span>
                        <span class="free-ship">
                            <c:choose>
                                <c:when test="${order.totalPrice >= 200000}">Miễn phí</c:when>
                                <c:otherwise>30,000đ</c:otherwise>
                            </c:choose>
                        </span>
                    </div>
                    <div class="summary-row total">
                        <span>Tổng cộng</span>
                        <span class="total-price">
                            <c:choose>
                                <c:when test="${order.totalPrice >= 200000}">
                                    <fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/>đ
                                </c:when>
                                <c:otherwise>
                                    <fmt:formatNumber value="${order.totalPrice + 30000}" pattern="#,###"/>đ
                                </c:otherwise>
                            </c:choose>
                        </span>
                    </div>
                </div>
            </div>
        </div>

        <%-- CỘT PHẢI --%>
        <div class="col-right">

            <div class="card">
                <div class="card-header">
                    <div class="card-icon customer"><i class="fa fa-user"></i></div>
                    <h3>Thông Tin Khách Hàng</h3>
                </div>
                <div class="info-list">
                    <div class="info-item">
                        <i class="fa fa-user-circle"></i>
                        <div><span class="info-label">Họ tên</span><span class="info-val">${order.userId.fullName}</span></div>
                    </div>
                    <div class="info-item">
                        <i class="fa fa-envelope"></i>
                        <div><span class="info-label">Email</span><span class="info-val">${order.userId.email}</span></div>
                    </div>
                    <div class="info-item">
                        <i class="fa fa-phone"></i>
                        <div><span class="info-label">Điện thoại</span><span class="info-val">${order.userId.phone}</span></div>
                    </div>
                    <div class="info-item">
                        <i class="fa fa-map-marker-alt"></i>
                        <div><span class="info-label">Địa chỉ giao hàng</span><span class="info-val">${order.shippingAddress}</span></div>
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header">
                    <div class="card-icon order-info"><i class="fa fa-receipt"></i></div>
                    <h3>Thông Tin Đơn Hàng</h3>
                </div>
                <div class="info-list">
                    <div class="info-item">
                        <i class="fa fa-hashtag"></i>
                        <div><span class="info-label">Mã đơn hàng</span><span class="info-val mono">#${order.orderId}</span></div>
                    </div>
                    <div class="info-item">
                        <i class="fa fa-calendar-alt"></i>
                        <div>
                            <span class="info-label">Ngày đặt</span>
                            <span class="info-val"><fmt:formatDate value="${order.orderDate}" pattern="HH:mm - dd/MM/yyyy"/></span>
                        </div>
                    </div>
                    <div class="info-item">
                        <i class="fa fa-credit-card"></i>
                        <div>
                            <span class="info-label">Thanh toán</span>
                            <span class="pay-badge ${order.paymentMethod == 'COD' ? 'cod' : order.paymentMethod == 'Banking' ? 'banking' : 'card'}">
                                <c:choose>
                                    <c:when test="${order.paymentMethod == 'COD'}"><i class="fa fa-money-bill-wave"></i> COD</c:when>
                                    <c:when test="${order.paymentMethod == 'Banking'}"><i class="fa fa-university"></i> Banking</c:when>
                                    <c:otherwise><i class="fa fa-credit-card"></i> ${order.paymentMethod}</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                    </div>
                </div>
            </div>

            <c:if test="${order.status != 'Completed' && order.status != 'Cancelled'}">
                <div class="card update-card">
                    <div class="card-header">
                        <div class="card-icon update-icon"><i class="fa fa-edit"></i></div>
                        <h3>Cập Nhật Trạng Thái</h3>
                    </div>
                    <form method="post" action="${pageContext.request.contextPath}/admin/orders/updateStatus/${order.orderId}">
                        <div class="update-form">
                            <div class="select-custom">
                                <select name="newStatus" required>
                                    <option value="">-- Chọn trạng thái --</option>
                                    <c:if test="${order.status != 'Processing'}"><option value="Processing">⚙️ Đang Xử Lý</option></c:if>
                                    <c:if test="${order.status != 'Delivered'}"><option value="Delivered">🚚 Đang Giao</option></c:if>
                                    <option value="Completed">✅ Hoàn Thành</option>
                                    <option value="Cancelled">❌ Hủy Đơn</option>
                                </select>
                                <i class="fa fa-chevron-down"></i>
                            </div>
                            <button type="submit" class="btn-update">
                                <i class="fa fa-save"></i> Lưu
                            </button>
                        </div>
                    </form>
                </div>
            </c:if>

        </div>
    </div>
</div>
