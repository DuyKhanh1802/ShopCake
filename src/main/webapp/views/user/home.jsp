<!-- HERO -->
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<section class="hero">
    <h1>Chào Mừng Đến Sweet Bakery</h1>
    <p>Khám phá bộ sưu tập bánh ngọt thơm ngon được làm thủ công mỗi ngày</p>

    <a href="${pageContext.request.contextPath}/product" class="btn-view">
        Xem Sản Phẩm →</a>
</section>

<section class="home-product" style="background: linear-gradient(135deg, #fff9f0 0%, #ffffff 100%);">
    <div class="container">
        <h2 class="section-title">
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    🎯 Dành Riêng Cho Bạn
                </c:when>
                <c:otherwise>
                    🔥 Sản Phẩm Phổ Biến
                </c:otherwise>
            </c:choose>
        </h2>

        <p class="section-subtitle" style="text-align: center; color: #666; margin-bottom: 40px;">
        <c:choose>
            <c:when test="${not empty sessionScope.user}">
                Gợi ý dựa trên sở thích của bạn
            </c:when>
            <c:otherwise>
                Được nhiều khách hàng yêu thích
            </c:otherwise>
        </c:choose>
        </p>

        <div class="product-grid">
            <c:choose>
                <c:when test="${not empty recommendations}">
                    <c:forEach items="${recommendations}" var="p">
                        <div class="product-card">
                            <!-- Badge Gợi ý -->
                           

                            <img src="${p.image}" alt="${p.productName}">

                            <div class="info">
                                <span class="tag">${p.categoryId.categoryName}</span>
                                <h3>${p.productName}</h3>

                                <div class="price-row">
                                    <span class="price">
                                        <fmt:formatNumber value="${p.price}" pattern="#,###"/>đ
                                    </span>

                                    <form action="${pageContext.request.contextPath}/cart/add" method="post" style="display: inline;">
                                        <input type="hidden" name="productId" value="${p.productId}">
                                        <input type="hidden" name="quantity" value="1">
                                        <button type="submit">🛒 Thêm</button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div style="grid-column: 1/-1; text-align: center; padding: 40px; color: #999;">
                        <i class="fa fa-box-open" style="font-size: 60px; opacity: 0.5; margin-bottom: 20px;"></i>
                        <p>Chưa có gợi ý phù hợp</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>

<!-- ===== SECTION 3: TẠI SAO CHỌN CHÚNG TÔI ===== -->
<section class="why-choose-us">
    <div class="container">
        <h2 class="section-title">Tại Sao Chọn Chúng Tôi</h2>

        <div class="why-list">
            <div class="why-card">
                <i class="fas fa-award"></i>
                <h4>Chất Lượng Cao</h4>
                <p>Nguyên liệu cao cấp, công thức độc quyền</p>
            </div>

            <div class="why-card">
                <i class="fas fa-shipping-fast"></i>
                <h4>Giao Hàng Nhanh</h4>
                <p>Giao trong 2 giờ nội thành</p>
            </div>

            <div class="why-card">
                <i class="fas fa-gift"></i>
                <h4>Đóng Gói Đẹp</h4>
                <p>Phù hợp làm quà tặng cao cấp</p>
            </div>
        </div>
    </div>
</section>
<!-- ===== SECTION 4: KHÁCH HÀNG NÓI GÌ ===== -->
<section class="reviews">
    <div class="container">
        <h2 class="section-title">Khách Hàng Nói Gì</h2>

        <div class="review-list">
            <div class="review-card">
                <div class="review-header">
                    <span class="avatar">NM</span>
                    <div class="stars">★★★★★</div>
                </div>
                <p>
                    "Bánh rất ngon và đẹp. Tôi đặt sinh nhật nhiều lần rồi!"
                </p>
                <h5>Lê Tất Duy</h5>
            </div>

            <div class="review-card">
                <div class="review-header">
                    <span class="avatar">TN</span>
                    <div class="stars">★★★★★</div>
                </div>
                <p>
                    "Giao nhanh, bánh croissant cực kỳ ngon."
                </p>
                <h5>Đặng Lê Hiếu</h5>
            </div>

            <div class="review-card">
                <div class="review-header">
                    <span class="avatar">LH</span>
                    <div class="stars">★★★★★</div>
                </div>
                <p>
                    "Macaron đúng vị Pháp, sẽ quay lại ủng hộ!"
                </p>
                <h5>Đỗ Đình Sơn</h5>
            </div>
        </div>
    </div>
</section>

<!-- ĐĂNG KÝ -->
<section class="subscribe">
    <i class="fa-regular fa-envelope"></i>
    <h2>Đăng Ký Nhận Tin</h2>
    <p>Nhận thông tin về sản phẩm mới và khuyến mãi</p>

    <div class="subscribe-box">
        <input type="email" placeholder="Nhập email của bạn">
        <button>✈ Đăng Ký</button>
    </div>
</section>
