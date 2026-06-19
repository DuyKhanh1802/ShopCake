<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> 
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<section class="product-page">
    <div class="container">
        <h1 class="page-title">Tất Cả Sản Phẩm</h1>

        <%-- Search --%>
        <form action="${pageContext.request.contextPath}/page/product" method="get" class="search-wrapper">
            <input class="search-box" type="text" name="keyword"
                   placeholder="🔍  Tìm kiếm sản phẩm..."
                   value="${param.keyword}">
            <button class="search" type="submit">Tìm kiếm</button>
        </form>

        <%-- Mobile toggle --%>
        <button class="filter-toggle-btn" onclick="toggleFilter()">
            <i class="fa fa-sliders-h"></i> Bộ lọc
        </button>

        <div class="product-content">

            <%-- ===== SIDEBAR FILTER ===== --%>
            <aside class="filter-sidebar" id="filterSidebar">

                <div class="filter-sidebar-header">
                    <i class="fa fa-filter"></i>
                    <h3>Bộ Lọc</h3>
                </div>

                <form action="${pageContext.request.contextPath}/page/product" method="get">

                    <%-- Giữ keyword nếu có --%>
                    <c:if test="${not empty param.keyword}">
                        <input type="hidden" name="keyword" value="${param.keyword}">
                    </c:if>

                    <%-- DANH MỤC --%>
                    <div class="filter-section">
                        <h4>Danh Mục</h4>
                        <div class="category">
                            <button type="submit" name="categories" value=""
                                    class="${empty param.categories ? 'active' : ''}">
                                Tất cả
                            </button>
                            <button type="submit" name="categories" value="Bánh Kem"
                                    class="${param.categories == 'Bánh Kem' ? 'active' : ''}">
                                Bánh Kem
                            </button>
                            <button type="submit" name="categories" value="Bánh Mì Ngọt"
                                    class="${param.categories == 'Bánh Mì Ngọt' ? 'active' : ''}">
                                Bánh Mì Ngọt
                            </button>
                            <button type="submit" name="categories" value="Bánh Âu"
                                    class="${param.categories == 'Bánh Âu' ? 'active' : ''}">
                                Bánh Âu
                            </button>
                            <button type="submit" name="categories" value="Bánh Tráng Miệng"
                                    class="${param.categories == 'Bánh Tráng Miệng' ? 'active' : ''}">
                                Bánh Tráng Miệng
                            </button>
                            <button type="submit" name="categories" value="Bánh Truyền Thống"
                                    class="${param.categories == 'Bánh Truyền Thống' ? 'active' : ''}">
                                Bánh Truyền Thống
                            </button>
                            <button type="submit" name="categories" value="Bánh Khô – Ăn Vặt"
                                    class="${param.categories == 'Bánh Khô – Ăn Vặt' ? 'active' : ''}">
                                Bánh Khô – Ăn Vặt
                            </button>
                            <button type="submit" name="categories" value="Bánh Lạnh"
                                    class="${param.categories == 'Bánh Lạnh' ? 'active' : ''}">
                                Bánh Lạnh
                            </button>
                        </div>
                    </div>

                    <%-- KHOẢNG GIÁ --%>
                    <div class="filter-section">
                        <h4>Khoảng Giá</h4>
                        <div class="price-filter">
                            <button type="submit" name="priceRange" value=""
                                    class="${empty param.priceRange ? 'active' : ''}">
                                Tất cả
                            </button>
                            <button type="submit" name="priceRange" value="0-100000"
                                    class="${param.priceRange == '0-100000' ? 'active' : ''}">
                                Dưới 100.000đ
                            </button>
                            <button type="submit" name="priceRange" value="100000-200000"
                                    class="${param.priceRange == '100000-200000' ? 'active' : ''}">
                                100k – 200k
                            </button>
                            <button type="submit" name="priceRange" value="200000-500000"
                                    class="${param.priceRange == '200000-500000' ? 'active' : ''}">
                                200k – 500k
                            </button>
                            <button type="submit" name="priceRange" value="500000-999999999"
                                    class="${param.priceRange == '500000-999999999' ? 'active' : ''}">
                                Trên 500.000đ
                            </button>
                        </div>
                    </div>

                    <%-- SẮP XẾP --%>
                    <div class="filter-section">
                        <h4>Sắp Xếp</h4>
                        <div class="sort-filter">
                            <button type="submit" name="sort" value=""
                                    class="${empty param.sort ? 'active' : ''}">
                                Mặc định
                            </button>
                            <button type="submit" name="sort" value="price-asc"
                                    class="${param.sort == 'price-asc' ? 'active' : ''}">
                                Giá: Thấp → Cao
                            </button>
                            <button type="submit" name="sort" value="price-desc"
                                    class="${param.sort == 'price-desc' ? 'active' : ''}">
                                Giá: Cao → Thấp
                            </button>
                            <button type="submit" name="sort" value="name"
                                    class="${param.sort == 'name' ? 'active' : ''}">
                                Tên: A → Z
                            </button>
                        </div>
                    </div>

                 

                </form>

                <%-- Reset --%>
                <div class="filter-reset">
                    <a href="${pageContext.request.contextPath}/page/product">
                        <button class="btn-reset-filter" type="button">
                            <i class="fa fa-redo-alt"></i> Xóa bộ lọc
                        </button>
                    </a>
                </div>

            </aside>

            <%-- ===== MAIN CONTENT ===== --%>
            <div class="product-main">

                <%-- Result info --%>
                <div class="result-info">
                    <p>
                        Tìm thấy <strong>${products.size()}</strong> sản phẩm
                    </p>
                    <div class="result-tags">
                        <c:if test="${not empty param.categories}">
                            <span class="result-tag">
                                <i class="fa fa-tag"></i> ${param.categories}
                            </span>
                        </c:if>
                        <c:if test="${not empty param.priceRange}">
                            <span class="result-tag">
                                <i class="fa fa-dollar-sign"></i> Giá đã lọc
                            </span>
                        </c:if>
                        <c:if test="${not empty param.keyword}">
                            <span class="result-tag">
                                <i class="fa fa-search"></i> "${param.keyword}"
                            </span>
                        </c:if>
                    </div>
                </div>

                <%-- Product Grid --%>
                <div class="product-grid">
                    <c:choose>
                        <c:when test="${empty products}">
                            <div class="empty-result">
                                <i class="fa fa-search"></i>
                                <p>Không tìm thấy sản phẩm nào!</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${products}" var="p">
                                <div class="product-card"
                                     data-name="${p.productName}"
                                     data-category="${p.categoryId.categoryName}">
                                    <img src="${p.image}" alt="${p.productName}">
                                    <div class="info">
                                        <span class="tag">${p.categoryId.categoryName}</span>
                                        <h3>${p.productName}</h3>
                                        <p>${p.categoryId.description}</p>
                                        <div class="price-row">
                                            <span class="price">
                                                <fmt:formatNumber value="${p.price}" pattern="#,###"/> đ
                                            </span>
                                            <form action="${pageContext.request.contextPath}/cart/add"
                                                  method="post" style="display:inline;">
                                                <input type="hidden" name="productId" value="${p.productId}">
                                                <input type="hidden" name="quantity" value="1">
                                                <input type="hidden" name="redirect" value="product">
                                                <button type="submit" class="btn-add-cart">
                                                    🛒 Thêm
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>

            </div><%-- end product-main --%>
        </div><%-- end product-content --%>
    </div>
</section>

<%-- Toast --%>
<c:if test="${not empty message}">
    <div class="toast-notification ${messageType}">
        <i class="fa ${messageType == 'success' ? 'fa-check-circle' : 'fa-exclamation-circle'}"></i>
        <span>${message}</span>
    </div>
    <script>
        setTimeout(function() {
            const toast = document.querySelector('.toast-notification');
            if (toast) {
                toast.style.animation = 'slideOut 0.3s ease-out';
                setTimeout(() => toast.remove(), 300);
            }
        }, 3000);
    </script>
</c:if>

<script>
    function toggleFilter() {
        const sidebar = document.getElementById('filterSidebar');
        sidebar.classList.toggle('open');
    }
</script>
