<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!-- SECTION GỢI Ý SẢN PHẨM -->
<section class="recommendations-section">
    <div class="container">
        <div class="section-header">
            <h2>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        🎯 Dành Riêng Cho Bạn
                    </c:when>
                    <c:otherwise>
                        🔥 Sản Phẩm Phổ Biến
                    </c:otherwise>
                </c:choose>
            </h2>
            <p class="subtitle">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        Gợi ý dựa trên sở thích của bạn
                    </c:when>
                    <c:otherwise>
                        Được nhiều khách hàng yêu thích
                    </c:otherwise>
                </c:choose>
            </p>
        </div>

        <div class="product-grid">
            <c:choose>
                <c:when test="${not empty recommendations}">
                    <c:forEach items="${recommendations}" var="p">
                        <div class="product-card recommendation-card">
                            <span class="recommend-badge">
                                <i class="fa fa-star"></i> Gợi ý
                            </span>
                            
                            <div class="product-image">
                                <img src="${p.image}" alt="${p.productName}">
                            </div>
                            
                            <div class="product-info">
                                <span class="category">${p.categoryId.categoryName}</span>
                                <h3 class="product-name">${p.productName}</h3>
                                
                                <div class="product-bottom">
                                    <span class="price">
                                        <fmt:formatNumber value="${p.price}" pattern="#,###"/>đ
                                    </span>
                                    
                                    <form action="${pageContext.request.contextPath}/cart/add" method="post">
                                        <input type="hidden" name="productId" value="${p.productId}">
                                        <input type="hidden" name="quantity" value="1">
                                        <button type="submit" class="btn-add">
                                            <i class="fa fa-shopping-cart"></i>
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <i class="fa fa-box-open"></i>
                        <p>Chưa có gợi ý phù hợp</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>

