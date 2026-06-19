<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<section class="blog-page">
    <div class="container">
        
        <%-- Header --%>
        <div class="page-header">
            <h1>🍰 Blog Làm Bánh</h1>
            <p>Khám phá công thức và bí quyết làm bánh ngon</p>
        </div>
        
        <%-- Categories --%>
        <div class="categories">
            <button class="category-btn active" onclick="filterCategory('all')">
                <i class="fa fa-th"></i>
                Tất Cả
            </button>
            <button class="category-btn" onclick="filterCategory('recipe')">
                <i class="fa fa-utensils"></i>
                Công Thức
            </button>
            <button class="category-btn" onclick="filterCategory('tips')">
                <i class="fa fa-lightbulb"></i>
                Mẹo Vặt
            </button>
            <button class="category-btn" onclick="filterCategory('technique')">
                <i class="fa fa-tools"></i>
                Kỹ Thuật
            </button>
            <button class="category-btn" onclick="filterCategory('story')">
                <i class="fa fa-heart"></i>
                Câu Chuyện
            </button>
        </div>
        
        <%-- Blog Grid --%>
        <div class="blog-grid">
            
            <%-- Post 1 --%>
            <article class="blog-card" data-category="recipe">
                <div class="card-image">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771168116/v2sheflh37itucranawb.webp" alt="Bánh Chocolate">
                    <span class="category-tag recipe">Công Thức</span>
                </div>
                <div class="card-body">
                    <h3>
                        <a href="${pageContext.request.contextPath}/page/blog/banh-chocolate">
                            Cách Làm Bánh Chocolate Tan Chảy
                        </a>
                    </h3>
                    <p>
                        Hướng dẫn chi tiết cách làm bánh chocolate với lớp kem tan chảy thơm ngon. 
                        Công thức đơn giản cho người mới.
                    </p>
                    <div class="card-footer">
                        <span class="date">
                            <i class="fa fa-calendar"></i> 10/02/2026
                        </span>
                        <span class="read-time">
                            <i class="fa fa-clock"></i> 5 phút
                        </span>
                    </div>
                 
                </div>
            </article>
            
            
            
            <%-- Post 3 --%>
            <article class="blog-card" data-category="technique">
                <div class="card-image">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771164982/zw6fudnvlk2ibsli6ujo.jpg" alt="Cupcake">
                    <span class="category-tag technique">Kỹ Thuật</span>
                </div>
                <div class="card-body">
                    <h3>
                        <a href="${pageContext.request.contextPath}/page/blog/trang-tri-banh">
                            Trang Trí Bánh Như Thợ Chuyên Nghiệp
                        </a>
                    </h3>
                    <p>
                        Học cách trang trí bánh đẹp mắt với kem bơ và các họa tiết đơn giản. 
                        Biến bánh thường thành tác phẩm nghệ thuật.
                    </p>
                    <div class="card-footer">
                        <span class="date">
                            <i class="fa fa-calendar"></i> 05/02/2026
                        </span>
                        <span class="read-time">
                            <i class="fa fa-clock"></i> 6 phút
                        </span>
                    </div>
                </div>
            </article>
            
            <%-- Post 4 --%>
            <article class="blog-card" data-category="recipe">
                <div class="card-image">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771165136/jjw623wizkwoz5vfzegb.webp" alt="Macarons">
                    <span class="category-tag recipe">Công Thức</span>
                </div>
                <div class="card-body">
                    <h3>
                        <a href="${pageContext.request.contextPath}/page/blog/macarons">
                            Bí Quyết Làm Macarons Thành Công
                        </a>
                    </h3>
                    <p>
                        Macarons - món bánh Pháp khó tính nhất. Hướng dẫn từng bước 
                        để thành công ngay lần đầu tiên.
                    </p>
                    <div class="card-footer">
                        <span class="date">
                            <i class="fa fa-calendar"></i> 03/02/2026
                        </span>
                        <span class="read-time">
                            <i class="fa fa-clock"></i> 8 phút
                        </span>
                    </div>
                </div>
            </article>
            
            <%-- Post 5 --%>
            <article class="blog-card" data-category="tips">
                <div class="card-image">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771165325/ryoulzzn5mixnmfhucfm.jpg" alt="Baking Tools">
                    <span class="category-tag tips">Mẹo Vặt</span>
                </div>
                <div class="card-body">
                    <h3>
                        <a href="${pageContext.request.contextPath}/page/blog/dung-cu">
                            10 Dụng Cụ Không Thể Thiếu
                        </a>
                    </h3>
                    <p>
                        Danh sách các dụng cụ cơ bản mà người yêu thích làm bánh nên có. 
                        Đầu tư đúng nơi để làm bánh hiệu quả hơn.
                    </p>
                    <div class="card-footer">
                        <span class="date">
                            <i class="fa fa-calendar"></i> 01/02/2026
                        </span>
                        <span class="read-time">
                            <i class="fa fa-clock"></i> 5 phút
                        </span>
                    </div>
                </div>
            </article>
            
            <%-- Post 6 --%>
            <article class="blog-card" data-category="story">
                <div class="card-image">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771165429/r3ynno0goigdky31j3xx.png" alt="Baking">
                    <span class="category-tag story">Câu Chuyện</span>
                </div>
                <div class="card-body">
                    <h3>
                        <a href="${pageContext.request.contextPath}/page/blog/hanh-trinh">
                            Hành Trình Từ Sở Thích Đến Nghề
                        </a>
                    </h3>
                    <p>
                        Câu chuyện truyền cảm hứng về con đường trở thành thợ làm bánh chuyên nghiệp. 
                        Từ thất bại đến thành công.
                    </p>
                    <div class="card-footer">
                        <span class="date">
                            <i class="fa fa-calendar"></i> 29/01/2026
                        </span>
                        <span class="read-time">
                            <i class="fa fa-clock"></i> 7 phút
                        </span>
                    </div>
                </div>
            </article>
            
           
            
           
            
            <%-- Post 9 --%>
            <article class="blog-card" data-category="tips">
                <div class="card-image">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771165643/drfqkiryxdv5x9adgb4u.png" alt="Bột">
                    <span class="category-tag tips">Mẹo Vặt</span>
                </div>
                <div class="card-body">
                    <h3>
                        <a href="${pageContext.request.contextPath}/page/blog/chon-bot">
                            Cách Chọn Bột Mì Phù Hợp
                        </a>
                    </h3>
                    <p>
                        Hướng dẫn phân biệt các loại bột mì và cách chọn bột phù hợp 
                        cho từng loại bánh. Bí quyết bánh ngon từ nguyên liệu.
                    </p>
                    <div class="card-footer">
                        <span class="date">
                            <i class="fa fa-calendar"></i> 23/01/2026
                        </span>
                        <span class="read-time">
                            <i class="fa fa-clock"></i> 4 phút
                        </span>
                    </div>
                </div>
            </article>
            
        </div>
        
    </div>
</section>

<%-- JavaScript Filter --%>
<script>
function filterCategory(category) {
    // Update active button
    const buttons = document.querySelectorAll('.category-btn');
    buttons.forEach(btn => btn.classList.remove('active'));
    event.target.closest('.category-btn').classList.add('active');
    
    // Filter cards
    const cards = document.querySelectorAll('.blog-card');
    cards.forEach(card => {
        if (category === 'all' || card.dataset.category === category) {
            card.style.display = 'flex';
            card.style.animation = 'fadeIn 0.5s ease-out';
        } else {
            card.style.display = 'none';
        }
    });
}
</script>