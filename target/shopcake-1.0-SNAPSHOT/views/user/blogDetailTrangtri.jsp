<%-- 
    Document   : blogDetailTrangtri
    Created on : Feb 15, 2026, 8:44:40 PM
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
            <span>Trang Trí Bánh</span>
        </div>
        
        <%-- Main Content --%>
        <div class="detail-wrapper">
            
            <%-- Left: Article --%>
            <article class="main-article">
                
                <%-- Hero Section --%>
                <div class="article-hero">
                    <span class="hero-tag">Kỹ Thuật</span>
                    <h1 class="article-title">Trang Trí Bánh Như Thợ Chuyên Nghiệp</h1>
                    
                    <div class="article-meta">
                        <div class="author-box">
                            <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771167436/ztzj26fsb1kfw6zr5mwh.jpg" alt="Chef Linh">
                            <div>
                                <span class="author-name">Chef Linh</span>
                                <span class="author-role">Nghệ Nhân Trang Trí</span>
                            </div>
                        </div>
                        <div class="meta-info">
                            <span><i class="fa fa-calendar"></i> 05/02/2026</span>
                            <span><i class="fa fa-clock"></i> 6 phút đọc</span>
                            <span><i class="fa fa-eye"></i> 654 lượt xem</span>
                        </div>
                    </div>
                </div>
                
                <%-- Featured Image --%>
                <div class="featured-image">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771164982/zw6fudnvlk2ibsli6ujo.jpg" alt="Trang trí bánh">
                </div>
                
                <%-- Content --%>
                <div class="article-content">
                    
                    <p class="lead">
                        Trang trí bánh là nghệ thuật biến một chiếc bánh thường thành 
                        tác phẩm nghệ thuật. Cùng học các kỹ thuật cơ bản!
                    </p>
                    
                    <h2><i class="fa fa-tools"></i> Dụng Cụ Cần Thiết</h2>
                    
                    <div class="ingredients-grid">
                        <div class="ingredient-section">
                            <h3>Dụng Cụ Cơ Bản</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✓</span>
                                    <span>Túi bắt kem</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Đầu bắt kem (số 1M, 2D, 104)</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Dao phết kem (offset spatula)</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Đĩa xoay (turntable)</span>
                                </li>
                            </ul>
                        </div>
                        
                        <div class="ingredient-section">
                            <h3>Nguyên Liệu</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✓</span>
                                    <span>Kem bơ/whipping cream</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Màu thực phẩm</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Fondant (tùy chọn)</span>
                                </li>
                            </ul>
                        </div>
                    </div>
                    
                    <h2><i class="fa fa-palette"></i> 5 Kỹ Thuật Cơ Bản</h2>
                    
                    <div class="steps-timeline">
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">1</span>
                            </div>
                            <div class="step-content">
                                <h3>Smooth Coating (Phủ Phẳng)</h3>
                                <p>
                                    Dùng dao phết kem trên đĩa xoay, giữ dao cố định và xoay đĩa. 
                                    Lớp kem mỏng đầu tiên gọi là "crumb coat".
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">2</span>
                            </div>
                            <div class="step-content">
                                <h3>Rosette (Hoa Hồng Xoáy)</h3>
                                <p>
                                    Dùng đầu 1M, bắt kem xoáy tròn từ giữa ra ngoài. 
                                    Kỹ thuật đơn giản nhất cho người mới.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">3</span>
                            </div>
                            <div class="step-content">
                                <h3>Shell Border (Viền Vỏ Sò)</h3>
                                <p>
                                    Dùng đầu 21, bắt kem theo hình chữ C liên tiếp tạo 
                                    viền trang trí đẹp mắt xung quanh bánh.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">4</span>
                            </div>
                            <div class="step-content">
                                <h3>Ruffles (Hoa Cánh)</h3>
                                <p>
                                    Dùng đầu 104, giữ đầu rộng sát bánh, đầu hẹp hướng ra ngoài. 
                                    Xoay tay nhẹ nhàng tạo cánh hoa.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">5</span>
                            </div>
                            <div class="step-content">
                                <h3>Writing (Viết Chữ)</h3>
                                <p>
                                    Dùng đầu 3 hoặc 4, luyện tập viết trên giấy nến trước. 
                                    Tay phải nhẹ nhàng và ổn định.
                                </p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="tip-card">
                        <div class="tip-icon">
                            <i class="fa fa-magic"></i>
                        </div>
                        <div class="tip-text">
                            <h4>💡 Bí Quyết Từ Chef Linh</h4>
                            <p>
                                Luyện tập trên giấy nến hoặc bàn trước khi trang trí lên bánh thật. 
                                Kem phải có độ đặc vừa phải - không quá mềm, không quá cứng!
                            </p>
                        </div>
                    </div>
                    
                    <div class="success-message">
                        <i class="fa fa-check-circle"></i>
                        <div>
                            <strong>Thành Công!</strong>
                            <p>Giờ bạn có thể trang trí bánh đẹp như thợ rồi! 🎨</p>
                        </div>
                    </div>
                    
                </div>
                
                <%-- Tags & Share --%>
                <div class="article-footer">
                    <div class="tags-section">
                        <i class="fa fa-tags"></i>
                        <span class="tag">Trang Trí</span>
                        <span class="tag">Kỹ Thuật</span>
                        <span class="tag">Kem Bơ</span>
                        <span class="tag">Nghệ Thuật</span>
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
            
            <%-- Right: Sidebar --%>
            <aside class="sidebar">
                 <%-- Author Card --%>
                <div class="sidebar-card author-card">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771167436/ztzj26fsb1kfw6zr5mwh.jpg" alt="Chef Mai" class="author-avatar">
                    <h3>Chef Giang</h3>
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

                       <a href="${pageContext.request.contextPath}/blog/macarons" class="popular-item">
                            <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771165136/jjw623wizkwoz5vfzegb.webp" alt="Macarons">
                            <div>
                                <h4>Bí Quyết Làm Macarons</h4>
                                <span class="post-views">
                                    <i class="fa fa-eye"></i> 756 lượt xem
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