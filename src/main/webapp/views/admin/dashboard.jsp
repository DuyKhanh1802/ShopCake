<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<div class="dashboard-bg">

<div class="page-header">
    <h1>Dashboard</h1>
    <p>Tổng quan tháng này</p>
</div>

<%-- 4 Stat Cards --%>
<div class="stats-grid">

    <div class="stat-box revenue">
        <div class="stat-icon"><i class="fa fa-dollar-sign"></i></div>
        <div class="stat-content">
            <h3>Doanh Thu Tháng Này</h3>
            <div class="stat-number">
                <fmt:formatNumber value="${totalRevenue}" pattern="#,###"/>đ
            </div>
        </div>
    </div>

    <div class="stat-box orders">
        <div class="stat-icon"><i class="fa fa-shopping-cart"></i></div>
        <div class="stat-content">
            <h3>Đơn Hàng Tháng Này</h3>
            <div class="stat-number">${totalOrders}</div>
        </div>
    </div>

    <div class="stat-box customers">
        <div class="stat-icon"><i class="fa fa-users"></i></div>
        <div class="stat-content">
            <h3>Tổng Khách Hàng</h3>
            <div class="stat-number">${totalCustomers}</div>
        </div>
    </div>

    <div class="stat-box products">
        <div class="stat-icon"><i class="fa fa-box"></i></div>
        <div class="stat-content">
            <h3>Tổng Sản Phẩm</h3>
            <div class="stat-number">${totalProducts}</div>
            <span class="stat-info">
                <i class="fa fa-check-circle"></i> ${productsInStock} còn hàng
            </span>
        </div>
    </div>

</div>

<%-- Bottom Section --%>
<div class="dashboard-bottom">

    <%-- Đơn hàng gần đây --%>
    <div class="box">
        <div class="box-header">
            <h3><i class="fa fa-clock"></i> Đơn Hàng Gần Đây</h3>
            <a href="${pageContext.request.contextPath}/admin/orders" class="box-link">
                Xem tất cả <i class="fa fa-arrow-right"></i>
            </a>
        </div>
        <c:choose>
            <c:when test="${empty recentOrders}">
                <div class="empty-box">
                    <i class="fa fa-inbox"></i>
                    <p>Chưa có đơn hàng nào</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="box-content">
                    <c:forEach items="${recentOrders}" var="order">
                        <div class="order-row">
                            <div class="order-info">
                                <strong class="order-id">#${order.orderId}</strong>
                                <span class="order-customer">${order.userId.fullName}</span>
                                <span class="order-date">
                                    <fmt:formatDate value="${order.orderDate}" pattern="dd/MM HH:mm"/>
                                </span>
                            </div>
                            <div class="order-right">
                                <span class="order-price">
                                    <fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/>đ
                                </span>
                                <span class="badge ${order.status}">
                                    <c:choose>
                                        <c:when test="${order.status == 'Pending'}">Chờ xử lý</c:when>
                                        <c:when test="${order.status == 'Processing'}">Đang xử lý</c:when>
                                        <c:when test="${order.status == 'Delivered'}">Đang giao</c:when>
                                        <c:when test="${order.status == 'Completed'}">Hoàn thành</c:when>
                                        <c:when test="${order.status == 'Cancelled'}">Đã hủy</c:when>
                                    </c:choose>
                                </span>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%-- Sản phẩm bán chạy --%>
    <div class="box">
        <div class="box-header">
            <h3><i class="fa fa-fire"></i> Sản Phẩm Bán Chạy</h3>
            <a href="${pageContext.request.contextPath}/admin/productAd" class="box-link">
                Xem tất cả <i class="fa fa-arrow-right"></i>
            </a>
        </div>
        <c:choose>
            <c:when test="${empty topProducts}">
                <div class="empty-box">
                    <i class="fa fa-box-open"></i>
                    <p>Chưa có dữ liệu bán hàng</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="box-content">
                    <c:forEach items="${topProducts}" var="product" varStatus="status">
                        <div class="product-row">
                            <div class="product-rank">#${status.index + 1}</div>
                            <div class="product-info">
                                <strong>${product.productName}</strong>
                                <span class="product-sold">${product.soldCount} đã bán</span>
                            </div>
                            <strong class="product-revenue">
                                <fmt:formatNumber value="${product.revenue}" pattern="#,###"/>đ
                            </strong>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

</div>

</div><%-- end dashboard-bg --%>
