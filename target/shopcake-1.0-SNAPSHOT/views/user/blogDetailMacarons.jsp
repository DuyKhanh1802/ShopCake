<%-- 
    Document   : blogDetailMacarons
    Created on : Feb 15, 2026, 8:45:02 PM
    Author     : admin
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<section class="blog-detail-page">
    <div class="container">

        <%-- Breadcrumb --%>
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/home">
                <i class="fa fa-home"></i> Trang Chủ
            </a>
            <i class="fa fa-chevron-right"></i>
            <a href="${pageContext.request.contextPath}/blog">Blog</a>
            <i class="fa fa-chevron-right"></i>
            <span>Macarons</span>
        </div>

        <%-- Main Content --%>
        <div class="detail-wrapper">

            <%-- Left: Article --%>
            <article class="main-article">

                <%-- Hero Section --%>
                <div class="article-hero">
                    <span class="hero-tag">Công Thức</span>
                    <h1 class="article-title">Bí Quyết Làm Macarons Thành Công Ngay Lần Đầu</h1>

                    <div class="article-meta">
                        <div class="author-box">
                            <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771167520/sdba4f46u9cdcd8ld3k5.webp" alt="Chef Mai">
                            <div>
                                <span class="author-name">Chef Mai</span>
                                <span class="author-role">Đầu Bếp Bánh Ngọt</span>
                            </div>
                        </div>
                        <div class="meta-info">
                            <span><i class="fa fa-calendar"></i> 03/02/2026</span>
                            <span><i class="fa fa-clock"></i> 8 phút đọc</span>
                            <span><i class="fa fa-eye"></i> 756 lượt xem</span>
                        </div>
                    </div>
                </div>

                <%-- Featured Image --%>
                <div class="featured-image">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771165136/jjw623wizkwoz5vfzegb.webp" alt="Macarons">
                </div>

                <%-- Content --%>
                <div class="article-content">

                    <p class="lead">
                        Macarons - món bánh Pháp tinh tế với vỏ giòn, nhân mềm. Được mệnh danh là 
                        "món bánh khó làm nhất", nhưng với bí quyết đúng, bạn hoàn toàn có thể làm được!
                    </p>

                    <%-- Quick Info Box --%>
                    <div class="quick-info">
                        <div class="info-item">
                            <i class="fa fa-clock"></i>
                            <div>
                                <strong>Thời gian</strong>
                                <span>2 giờ</span>
                            </div>
                        </div>
                        <div class="info-item">
                            <i class="fa fa-chart-line"></i>
                            <div>
                                <strong>Độ khó</strong>
                                <span>Khó</span>
                            </div>
                        </div>
                        <div class="info-item">
                            <i class="fa fa-cookie"></i>
                            <div>
                                <strong>Số lượng</strong>
                                <span>30-40 chiếc</span>
                            </div>
                        </div>
                    </div>

                    <h2><i class="fa fa-list-ul"></i> Nguyên Liệu (Phương Pháp Ý)</h2>

                    <div class="ingredients-grid">
                        <div class="ingredient-section">
                            <h3>Vỏ Macaron</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✓</span>
                                    <span>125g bột hạnh nhân (almond flour)</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>125g đường bột (icing sugar)</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>100g lòng trắng trứng (3-4 quả)</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>100g đường trắng</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Màu thực phẩm (tùy chọn)</span>
                                </li>
                            </ul>
                        </div>

                        <div class="ingredient-section">
                            <h3>Nhân Ganache</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✓</span>
                                    <span>100g chocolate (trắng/đen/sữa)</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>50ml whipping cream</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>10g bơ lạt</span>
                                </li>
                            </ul>
                        </div>
                    </div>

                    <h2><i class="fa fa-tasks"></i> Các Bước Làm (Italian Meringue)</h2>

                    <div class="steps-timeline">
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">1</span>
                            </div>
                            <div class="step-content">
                                <h3>Chuẩn Bị Bột</h3>
                                <p>
                                    Rây bột hạnh nhân và đường bột 2 lần. Mix đều. Phần này gọi là "tant pour tant". 
                                    Bột phải mịn, không có cục. Cực kỳ quan trọng!
                                </p>
                            </div>
                        </div>

                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">2</span>
                            </div>
                            <div class="step-content">
                                <h3>Đun Đường (Italian Meringue)</h3>
                                <p>
                                    Đun 100g đường + 30ml nước đến 118°C (dùng nhiệt kế). Đây là bước khó nhất, 
                                    cần nhiệt kế chính xác. Đừng đun quá 120°C!
                                </p>
                            </div>
                        </div>

                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">3</span>
                            </div>
                            <div class="step-content">
                                <h3>Đánh Lòng Trắng Trứng</h3>
                                <p>
                                    Đánh trứng tốc độ trung bình cho bông. Khi đường đạt 118°C, từ từ rót vào 
                                    trứng đang đánh. Tiếp tục đánh tốc độ cao 5-7 phút cho meringue bóng mịn.
                                </p>
                            </div>
                        </div>

                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">4</span>
                            </div>
                            <div class="step-content">
                                <h3>Macaronage (Trộn Bột)</h3>
                                <p>
                                    Đổ meringue vào bột hạnh nhân. Trộn nhẹ nhàng theo hình số 8, khoảng 50-60 lượt. 
                                    Bột chảy chậm như "dải ruy băng" là đúng. Đây là bước quyết định thành bại!
                                </p>
                            </div>
                        </div>

                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">5</span>
                            </div>
                            <div class="step-content">
                                <h3>Bắt Bánh</h3>
                                <p>
                                    Cho bột vào túi bắt với đầu tròn 1cm. Bắt hình tròn 3-4cm trên giấy nến, 
                                    cách nhau 2cm. Vỗ khay 3-5 lần để bọt khí thoát ra.
                                </p>
                            </div>
                        </div>

                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">6</span>
                            </div>
                            <div class="step-content">
                                <h3>Để Khô Vỏ</h3>
                                <p>
                                    Để ở nhiệt độ phòng 30-60 phút cho bề mặt khô. Chạm vào không dính tay là được. 
                                    Bước này tạo "chân" (pied) đặc trưng của macaron.
                                </p>
                            </div>
                        </div>

                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">7</span>
                            </div>
                            <div class="step-content">
                                <h3>Nướng</h3>
                                <p>
                                    Nướng ở 150°C trong 12-15 phút. Không mở lò giữa chừng! Sau 5 phút, 
                                    "chân" sẽ xuất hiện. Để nguội hoàn toàn trước khi bóc ra.
                                </p>
                            </div>
                        </div>

                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">8</span>
                            </div>
                            <div class="step-content">
                                <h3>Làm Nhân & Ghép Bánh</h3>
                                <p>
                                    Đun sôi cream, đổ vào chocolate, khuấy tan. Thêm bơ. Để nguội đặc lại. 
                                    Bắt nhân vào giữa 2 vỏ. Để tủ lạnh 24h cho ngấm nhân trước khi ăn.
                                </p>
                            </div>
                        </div>
                    </div>

                    <div class="tip-card">
                        <div class="tip-icon">
                            <i class="fa fa-star"></i>
                        </div>
                        <div class="tip-text">
                            <h4>💡 5 Bí Quyết Vàng</h4>
                            <p>
                                <strong>1.</strong> Cân chính xác đến 1g<br>
                                <strong>2.</strong> Dùng nhiệt kế đường (bắt buộc)<br>
                                <strong>3.</strong> Không quá trộn (over-mix) hoặc thiếu trộn (under-mix)<br>
                                <strong>4.</strong> Phải để khô vỏ trước khi nướng<br>
                                <strong>5.</strong> Để 24h trước khi ăn cho ngon nhất
                            </p>
                        </div>
                    </div>

                    <h2><i class="fa fa-exclamation-triangle"></i> Troubleshooting</h2>

                    <div class="ingredients-grid">
                        <div class="ingredient-section">
                            <h3>Vấn Đề Thường Gặp</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✗</span>
                                    <span><strong>Nứt vỏ:</strong> Over-mix, không để khô</span>
                                </li>
                                <li>
                                    <span class="check">✗</span>
                                    <span><strong>Không có "chân":</strong> Under-mix, nhiệt độ thấp</span>
                                </li>
                                <li>
                                    <span class="check">✗</span>
                                    <span><strong>Rỗng bên trong:</strong> Over-mix, nướng quá nhanh</span>
                                </li>
                                <li>
                                    <span class="check">✗</span>
                                    <span><strong>Dính giấy:</strong> Chưa nguội hẳn</span>
                                </li>
                            </ul>
                        </div>

                        <div class="ingredient-section">
                            <h3>Tips Bảo Quản</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✓</span>
                                    <span>Để tủ lạnh: 5-7 ngày</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Đông lạnh: 1 tháng</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Ăn ở nhiệt độ phòng ngon nhất</span>
                                </li>
                            </ul>
                        </div>
                    </div>

                    <div class="success-message">
                        <i class="fa fa-check-circle"></i>
                        <div>
                            <strong>Chúc Mừng!</strong>
                            <p>
                                Nếu làm đúng các bước, bạn sẽ có macarons hoàn hảo! Đừng nản nếu lần đầu 
                                chưa được - tôi cũng thất bại 5 lần mới thành công! 🎉
                            </p>
                        </div>
                    </div>

                </div>

                <%-- Tags & Share --%>
                <div class="article-footer">
                    <div class="tags-section">
                        <i class="fa fa-tags"></i>
                        <span class="tag">Macarons</span>
                        <span class="tag">Công Thức</span>
                        <span class="tag">Pháp</span>
                        <span class="tag">Nâng Cao</span>
                    </div>

                    <div class="share-section">
                        <span>Chia sẻ:</span>
                        <button class="share-btn facebook">
                            <i class="fab fa-facebook-f"></i>
                        </button>
                        <button class="share-btn twitter">
                            <i class="fab fa-twitter"></i>
                        </button>
                        <button class="share-btn pinterest">
                            <i class="fab fa-pinterest-p"></i>
                        </button>
                        <button class="share-btn link">
                            <i class="fa fa-link"></i>
                        </button>
                    </div>
                </div>

            </article>

            <%-- Right: Sidebar (GIỐNG CHOCOLATE) --%>
            <aside class="sidebar">
                <%-- Author Card --%>
                <div class="sidebar-card author-card">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771167520/sdba4f46u9cdcd8ld3k5.webp" alt="Chef Mai" class="author-avatar">
                    <h3>Chef Duy</h3>
                    <p class="author-title">Đầu Bếp Bánh Ngọt</p>
                    <p class="author-bio">
                        15 năm kinh nghiệm làm bánh. 
                        Đam mê chia sẻ công thức và bí quyết với cộng đồng.
                    </p>
                    <div class="author-stats">
                        <div class="stat">
                            <strong>120+</strong>
                            <span>Bài viết</span>
                        </div>
                        <div class="stat">
                            <strong>15k</strong>
                            <span>Người theo dõi</span>
                        </div>
                    </div>
                    <button class="follow-btn">
                        <i class="fa fa-plus"></i>
                        Theo dõi
                    </button>
                </div>

                <%-- Table of Contents --%>
                <div class="sidebar-card toc-card">
                    <h3>
                        <i class="fa fa-list"></i>
                        Mục Lục
                    </h3>
                    <ul class="toc-list">
                        <li><a href="#nguyen-lieu">Nguyên liệu</a></li>
                        <li><a href="#cach-lam">Các bước thực hiện</a></li>
                        <li><a href="#kem-phu">Làm kem phủ</a></li>
                        <li><a href="#bao-quan">Bảo quản</a></li>
                    </ul>
                </div>

                <%-- Popular Posts --%>
                <div class="sidebar-card">
                    <h3>
                        <i class="fa fa-fire"></i>
                        Bài Viết Phổ Biến
                    </h3>

                    <div class="popular-posts">
                        <a href="${pageContext.request.contextPath}/blog/dung-cu" class="popular-item">
                            <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771165325/ryoulzzn5mixnmfhucfm.jpg" alt="Baking Tools">
                            <div>
                                <h4>10 Dụng Cụ Không Thể Thiếu</h4>
                                <span class="post-views">
                                    <i class="fa fa-eye"></i> 890 lượt xem
                                </span>
                            </div>
                        </a>

                        <a href="${pageContext.request.contextPath}/blog/banh-chocolate" class="popular-item">
                            <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771168116/v2sheflh37itucranawb.webp" alt="Chocolate">
                            <div>
                                <h4>Cách Làm Bánh Chocolate</h4>
                                <span class="post-views">
                                    <i class="fa fa-eye"></i> 1.2k lượt xem
                                </span>
                            </div>
                        </a>

                        <a href="${pageContext.request.contextPath}/blog/trang-tri-banh" class="popular-item">
                            <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771164982/zw6fudnvlk2ibsli6ujo.jpg" alt="Trang trí">
                            <div>
                                <h4>Trang Trí Bánh Đẹp Mắt</h4>
                                <span class="post-views">
                                    <i class="fa fa-eye"></i> 654 lượt xem
                                </span>
                            </div>
                        </a>
                    </div>
                </div>

                <%-- Newsletter --%>
                <div class="sidebar-card newsletter-card">
                    <i class="fa fa-envelope"></i>
                    <h3>Đăng Ký Nhận Tin</h3>
                    <p>Nhận công thức mới mỗi tuần</p>
                    <form class="newsletter-form">
                        <input type="email" placeholder="Email của bạn">
                        <button type="submit">
                            <i class="fa fa-paper-plane"></i>
                            Đăng ký
                        </button>
                    </form>
                </div>
            </aside>

        </div>


    </div>
</section>