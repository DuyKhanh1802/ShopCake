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
            <span>Chọn Bột Mì</span>
        </div>
        
        <%-- Main Content --%>
        <div class="detail-wrapper">
            
            <%-- Left: Article --%>
            <article class="main-article">
                
                <%-- Hero Section --%>
                <div class="article-hero">
                    <span class="hero-tag">Mẹo Vặt</span>
                    <h1 class="article-title">Cách Chọn Bột Mì Phù Hợp Cho Từng Loại Bánh</h1>
                    
                    <div class="article-meta">
                        <div class="author-box">
                            <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771167824/j9iv3imidwe3zgdr6oju.jpg" alt="Chef Anh">
                            <div>
                                <span class="author-name">Chef Khánh</span>
                                <span class="author-role">Chuyên Gia Bánh Mì</span>
                            </div>
                        </div>
                        <div class="meta-info">
                            <span><i class="fa fa-calendar"></i> 23/01/2026</span>
                            <span><i class="fa fa-clock"></i> 4 phút đọc</span>
                            <span><i class="fa fa-eye"></i> 980 lượt xem</span>
                        </div>
                    </div>
                </div>
                
                <%-- Featured Image --%>
                <div class="featured-image">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771165643/drfqkiryxdv5x9adgb4u.png" alt="Bột mì">
                </div>
                
                <%-- Content --%>
                <div class="article-content">
                    
                    <p class="lead">
                        Chọn đúng loại bột mì là bước đầu tiên để có món bánh hoàn hảo. 
                        Mỗi loại bột có hàm lượng protein khác nhau, phù hợp với từng công thức!
                    </p>
                    
                    <%-- Quick Info Box --%>
                    <div class="quick-info">
                        <div class="info-item">
                            <i class="fa fa-wheat"></i>
                            <div>
                                <strong>Loại bột</strong>
                                <span>4 loại chính</span>
                            </div>
                        </div>
                        <div class="info-item">
                            <i class="fa fa-chart-bar"></i>
                            <div>
                                <strong>Protein</strong>
                                <span>8% - 14%</span>
                            </div>
                        </div>
                        <div class="info-item">
                            <i class="fa fa-graduation-cap"></i>
                            <div>
                                <strong>Độ khó</strong>
                                <span>Dễ hiểu</span>
                            </div>
                        </div>
                    </div>
                    
                    <h2><i class="fa fa-layer-group"></i> 4 Loại Bột Mì Cơ Bản</h2>
                    
                    <div class="steps-timeline">
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">1</span>
                            </div>
                            <div class="step-content">
                                <h3>Bột Mì Ngọt (Cake Flour) - 8-9% Protein</h3>
                                <p>
                                    <strong>Đặc điểm:</strong> Mịn nhất, protein thấp, tạo độ xốp mềm.<br>
                                    <strong>Dùng cho:</strong> Bánh bông lan, cupcake, bánh gato mềm, 
                                    bánh quy mềm.<br>
                                    <strong>Thương hiệu:</strong> Meizan Cake Flour, Vioflo, Hoa Cúc.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">2</span>
                            </div>
                            <div class="step-content">
                                <h3>Bột Mì Đa Dụng (All-Purpose) - 10-12% Protein</h3>
                                <p>
                                    <strong>Đặc điểm:</strong> Đa năng nhất, cân bằng giữa xốp và dai.<br>
                                    <strong>Dùng cho:</strong> Bánh quy, muffin, pancake, bánh mì sandwich, 
                                    pizza mỏng.<br>
                                    <strong>Thương hiệu:</strong> Số 13, Bột Đa Dụng Meizan.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">3</span>
                            </div>
                            <div class="step-content">
                                <h3>Bột Mì Số 11 (Bread Flour) - 12-13% Protein</h3>
                                <p>
                                    <strong>Đặc điểm:</strong> Protein cao, tạo gluten mạnh, bánh dai.<br>
                                    <strong>Dùng cho:</strong> Bánh mì, bánh mì Việt Nam, bánh mì baguette, 
                                    pizza dày.<br>
                                    <strong>Thương hiệu:</strong> Bột Số 11 Việt Nam, Eagle, Meizan Strong.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">4</span>
                            </div>
                            <div class="step-content">
                                <h3>Bột Mì Số 8 (Pastry Flour) - 9-10% Protein</h3>
                                <p>
                                    <strong>Đặc điểm:</strong> Ở giữa cake flour và all-purpose.<br>
                                    <strong>Dùng cho:</strong> Bánh tart, bánh ngọt Pháp, croissant, 
                                    bánh quy giòn.<br>
                                    <strong>Thương hiệu:</strong> Bột Số 8 Việt Nam.
                                </p>
                            </div>
                        </div>
                    </div>
                    
                    <h2><i class="fa fa-table"></i> Bảng So Sánh Nhanh</h2>
                    
                    <div class="ingredients-grid">
                        <div class="ingredient-section">
                            <h3>Bánh Mềm Xốp</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✓</span>
                                    <span>Bông lan → Cake Flour</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Cupcake → Cake Flour</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Muffin → All-Purpose</span>
                                </li>
                            </ul>
                        </div>
                        
                        <div class="ingredient-section">
                            <h3>Bánh Giòn & Dai</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✓</span>
                                    <span>Bánh mì → Bread Flour</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Croissant → Pastry Flour</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Pizza → Bread Flour</span>
                                </li>
                            </ul>
                        </div>
                    </div>
                    
                    <div class="tip-card">
                        <div class="tip-icon">
                            <i class="fa fa-exchange-alt"></i>
                        </div>
                        <div class="tip-text">
                            <h4>💡 Mẹo Thay Thế</h4>
                            <p>
                                <strong>Không có Cake Flour?</strong> Mix 1 cup bột mì đa dụng + 2 tbsp bột bắp, 
                                rây 5 lần.<br>
                                <strong>Không có Bread Flour?</strong> Mix 1 cup bột mì đa dụng + 1 tsp gluten bột 
                                (nếu có).
                            </p>
                        </div>
                    </div>
                    
                    <h2><i class="fa fa-check-circle"></i> Cách Nhận Biết Bột Tốt</h2>
                    
                    <div class="steps-timeline">
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">1</span>
                            </div>
                            <div class="step-content">
                                <h3>Màu sắc</h3>
                                <p>
                                    Bột tốt có màu trắng ngà hoặc trắng ngọc trai, không quá trắng (tẩy trắng) 
                                    hay vàng sẫm (cũ).
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">2</span>
                            </div>
                            <div class="step-content">
                                <h3>Mùi</h3>
                                <p>
                                    Có mùi thơm nhẹ của lúa mì. Nếu có mùi chua, ẩm mốc → Bột hỏng.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">3</span>
                            </div>
                            <div class="step-content">
                                <h3>Độ mịn</h3>
                                <p>
                                    Bột mịn, mềm, không có cục. Cake flour mịn nhất, bread flour hơi thô hơn.
                                </p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="success-message">
                        <i class="fa fa-check-circle"></i>
                        <div>
                            <strong>Đã Hiểu!</strong>
                            <p>Giờ bạn biết cách chọn bột cho từng loại bánh rồi! 🌾</p>
                        </div>
                    </div>
                    
                </div>
                
                <%-- Tags & Share --%>
                <div class="article-footer">
                    <div class="tags-section">
                        <i class="fa fa-tags"></i>
                        <span class="tag">Bột Mì</span>
                        <span class="tag">Mẹo Vặt</span>
                        <span class="tag">Nguyên Liệu</span>
                        <span class="tag">Cơ Bản</span>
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
            
            <%-- Right: Sidebar (GIỐNG DỤNG CỤ) --%>
            <aside class="sidebar">
                 <%-- Author Card --%>
                <div class="sidebar-card author-card">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771167824/j9iv3imidwe3zgdr6oju.jpg" alt="Chef Anh" class="author-avatar">
                    <h3>Chef Khánh</h3>
                    <p class="author-title">Chuyên Gia Bánh Mì</p>
                    <p class="author-bio">
                        10 năm kinh nghiệm tại Paris. 
                        Đam mê chia sẻ kiến thức làm bánh.
                    </p>
                    <div class="author-stats">
                        <div class="stat">
                            <strong>85+</strong>
                            <span>Bài viết</span>
                        </div>
                        <div class="stat">
                            <strong>8.5k</strong>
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
                        <li><a href="#top10">Top 10 dụng cụ</a></li>
                        <li><a href="#shopping">Nơi mua uy tín</a></li>
                    </ul>
                </div>
                
                <%-- Popular Posts --%>
                <div class="sidebar-card">
                    <h3>
                        <i class="fa fa-fire"></i>
                        Bài Viết Phổ Biến
                    </h3>
                    
                    <div class="popular-posts">
                        <a href="${pageContext.request.contextPath}/blog/banh-chocolate" class="popular-item">
                            <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771168116/v2sheflh37itucranawb.webp" alt="Chocolate">
                            <div>
                                <h4>Cách Làm Bánh Chocolate</h4>
                                <span class="post-views">
                                    <i class="fa fa-eye"></i> 1.2k lượt xem
                                </span>
                            </div>
                        </a>
                        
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