
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>



<header class="header">
    <div class="container header-flex">
        <%-- Logo --%>
        <div class="logo">
            🍰 <span>Sweet Bakery</span>
        </div>
        
        <%-- Navigation --%>
        <nav>
            <a href="${pageContext.request.contextPath}/page/home">Trang Chủ</a>
            <a href="${pageContext.request.contextPath}/page/product">Sản Phẩm</a>
            <a href="${pageContext.request.contextPath}/page/about">Về Chúng Tôi</a>
            <a href="${pageContext.request.contextPath}/page/blog">Blog</a>
            <a href="${pageContext.request.contextPath}/page/contact">Liên hệ</a>

        </nav>
        
        <%-- Icons --%>
        <div class="icons">
            <%-- GIỎ HÀNG - Click vào đây để vào cart --%>
            <a href="${pageContext.request.contextPath}/cart" class="cart-link" title="Giỏ hàng">
                <i class="fa-solid fa-cart-shopping"></i>
                <%-- Hiển thị số lượng nếu user đã login và có sản phẩm --%>
                <c:if test="${not empty sessionScope.user and cartCount > 0}">
                    <span class="cart-count">${cartCount}</span>
                </c:if>
            </a>
            
            <%-- Icon User --%>
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <a href="${pageContext.request.contextPath}/auth/account" title="Tài khoản">
                        <i class="fa-solid fa-user"></i>
                    </a>
                </c:when>
                <c:otherwise>
                    <i class="fa-solid fa-user"></i>
                </c:otherwise>
            </c:choose>
            
            <%-- Link Đăng nhập / Tên user --%>
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <a href="${pageContext.request.contextPath}/auth/account" class="user-name">
                        ${sessionScope.user.fullName}
                    </a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/auth/login" class="btn-login">
                        Đăng nhập
                    </a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</header>