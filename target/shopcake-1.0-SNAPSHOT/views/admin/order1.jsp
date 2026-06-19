<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<div class="page-bg">

    <%-- Page Title --%>
    <section class="page-title">
        <div>
            <h1>Quản Lý Đơn Hàng</h1>
            <p>Theo dõi và xử lý đơn hàng của khách</p>
        </div>
    </section>

    <%-- Toast --%>
   

    <%-- Stats --%>
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-top">
                <span class="stat-label">Tổng Đơn</span>
                <div class="stat-icon total"><i class="fa fa-layer-group"></i></div>
            </div>
            <div class="stat-value">${totalOrders}</div>
            <div class="stat-bar"><div class="stat-bar-fill total" style="width:100%"></div></div>
        </div>
        <div class="stat-card">
            <div class="stat-top">
                <span class="stat-label">Chờ Xử Lý</span>
                <div class="stat-icon pending"><i class="fa fa-hourglass-half"></i></div>
            </div>
            <div class="stat-value">${pendingOrders}</div>
            <div class="stat-bar"><div class="stat-bar-fill pending" style="width:${totalOrders > 0 ? pendingOrders * 100 / totalOrders : 0}%"></div></div>
        </div>
        <div class="stat-card">
            <div class="stat-top">
                <span class="stat-label">Đang Xử Lý</span>
                <div class="stat-icon processing"><i class="fa fa-cog"></i></div>
            </div>
            <div class="stat-value">${processingOrders}</div>
            <div class="stat-bar"><div class="stat-bar-fill processing" style="width:${totalOrders > 0 ? processingOrders * 100 / totalOrders : 0}%"></div></div>
        </div>
        <div class="stat-card">
            <div class="stat-top">
                <span class="stat-label">Đang Giao</span>
                <div class="stat-icon delivered"><i class="fa fa-truck"></i></div>
            </div>
            <div class="stat-value">${deliveredOrders}</div>
            <div class="stat-bar"><div class="stat-bar-fill delivered" style="width:${totalOrders > 0 ? deliveredOrders * 100 / totalOrders : 0}%"></div></div>
        </div>
        <div class="stat-card">
            <div class="stat-top">
                <span class="stat-label">Hoàn Thành</span>
                <div class="stat-icon completed"><i class="fa fa-check-circle"></i></div>
            </div>
            <div class="stat-value">${completedOrders}</div>
            <div class="stat-bar"><div class="stat-bar-fill completed" style="width:${totalOrders > 0 ? completedOrders * 100 / totalOrders : 0}%"></div></div>
        </div>
        <div class="stat-card">
            <div class="stat-top">
                <span class="stat-label">Đã Hủy</span>
                <div class="stat-icon cancelled"><i class="fa fa-ban"></i></div>
            </div>
            <div class="stat-value">${cancelledOrders}</div>
            <div class="stat-bar"><div class="stat-bar-fill cancelled" style="width:${totalOrders > 0 ? cancelledOrders * 100 / totalOrders : 0}%"></div></div>
        </div>
    </div>

    <%-- Table Box --%>
    <div class="product-card">
        <div class="table-controls">
            <div class="controls-left">
                <strong>Danh Sách Đơn Hàng</strong>
                <div class="total">${totalOrders} đơn hàng</div>
            </div>
            <div class="controls-right">
                <form method="get" action="${pageContext.request.contextPath}/admin/orders">
                    <input type="hidden" name="status" value="${selectedStatus}">
                    <div class="search-box">
                        <i class="fa fa-search"></i>
                        <input type="text" name="search"
                               placeholder="Tìm theo mã, tên, SĐT..."
                               value="${searchKeyword}">
                        <button type="submit" class="btn-search">Tìm</button>
                    </div>
                </form>
                <form method="get" action="${pageContext.request.contextPath}/admin/orders">
                    <input type="hidden" name="search" value="${searchKeyword}">
                    <div class="filter-wrap">
                        <select name="status">
                            <option value="all"        ${empty selectedStatus || selectedStatus == 'all'        ? 'selected' : ''}>Tất Cả</option>
                            <option value="Pending"    ${selectedStatus == 'Pending'    ? 'selected' : ''}>Chờ Xử Lý</option>
                            <option value="Processing" ${selectedStatus == 'Processing' ? 'selected' : ''}>Đang Xử Lý</option>
                            <option value="Delivered"  ${selectedStatus == 'Delivered'  ? 'selected' : ''}>Đang Giao</option>
                            <option value="Completed"  ${selectedStatus == 'Completed'  ? 'selected' : ''}>Hoàn Thành</option>
                            <option value="Cancelled"  ${selectedStatus == 'Cancelled'  ? 'selected' : ''}>Đã Hủy</option>
                        </select>
                        <button type="submit" class="btn-filter">
                            <i class="fa fa-filter"></i> Lọc
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <div class="table-wrap">
            <table class="product-table">
                <thead>
                    <tr>
                        <th>Mã ĐH</th>
                        <th>Khách Hàng</th>
                        <th>Điện Thoại</th>
                        <th>Ngày Đặt</th>
                        <th>Tổng Tiền</th>
                        <th>Thanh Toán</th>
                        <th>Trạng Thái</th>
                        <th>Thao Tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty orders}">
                            <tr>
                                <td colspan="8">
                                    <div class="empty-inner">
                                        <i class="fa fa-box-open"></i>
                                        <p>Không có đơn hàng nào</p>
                                        <span>Thử thay đổi bộ lọc hoặc từ khóa tìm kiếm</span>
                                    </div>
                                </td>
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${orders}" var="order">
                                <tr>
                                    <td><span class="order-id">#${order.orderId}</span></td>
                                    <td><strong>${order.userId.fullName}</strong></td>
                                    <td>${order.userId.phone}</td>
                                    <td>
                                        <span class="time-val"><fmt:formatDate value="${order.orderDate}" pattern="HH:mm"/></span><br>
                                        <span class="date-sub"><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/></span>
                                    </td>
                                    <td><span class="price"><fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/>đ</span></td>
                                    <td>
                                        <span class="pay-badge ${order.paymentMethod == 'COD' ? 'cod' : order.paymentMethod == 'Banking' ? 'banking' : 'card'}">
                                            <c:choose>
                                                <c:when test="${order.paymentMethod == 'COD'}"><i class="fa fa-money-bill-wave"></i> COD</c:when>
                                                <c:when test="${order.paymentMethod == 'Banking'}"><i class="fa fa-university"></i> Banking</c:when>
                                                <c:otherwise><i class="fa fa-credit-card"></i> ${order.paymentMethod}</c:otherwise>
                                            </c:choose>
                                        </span>
                                    </td>
                                    <td>
                                        <span class="status-badge ${order.status}">
                                            <c:choose>
                                                <c:when test="${order.status == 'Pending'}"><i class="fa fa-hourglass-half"></i> Chờ Xử Lý</c:when>
                                                <c:when test="${order.status == 'Processing'}"><i class="fa fa-cog"></i> Đang Xử Lý</c:when>
                                                <c:when test="${order.status == 'Delivered'}"><i class="fa fa-truck"></i> Đang Giao</c:when>
                                                <c:when test="${order.status == 'Completed'}"><i class="fa fa-check-circle"></i> Hoàn Thành</c:when>
                                                <c:when test="${order.status == 'Cancelled'}"><i class="fa fa-ban"></i> Đã Hủy</c:when>
                                                <c:otherwise>${order.status}</c:otherwise>
                                            </c:choose>
                                        </span>
                                    </td>
                                    <td>
                                        <div class="actions">
                                            <a href="${pageContext.request.contextPath}/admin/orders/detail/${order.orderId}" title="Xem chi tiết">
                                                <i class="fa fa-eye"></i>
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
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