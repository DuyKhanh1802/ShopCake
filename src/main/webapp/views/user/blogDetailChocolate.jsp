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
            <span>Bánh Chocolate</span>
        </div>
        
        <%-- Main Content --%>
        <div class="detail-wrapper">
            
            <%-- Left: Article --%>
            <article class="main-article">
                
                <%-- Hero Section --%>
                <div class="article-hero">
                    <span class="hero-tag">Công Thức</span>
                    <h1 class="article-title">Cách Làm Bánh Chocolate Tan Chảy</h1>
                    
                    <div class="article-meta">
                        <div class="author-box">
                            <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771168506/f4rkdcqfge8ekyuljhbg.webp" alt="Chef Mai">
                            <div>
                                <span class="author-name">Chef Mai</span>
                                <span class="author-role">Đầu Bếp Bánh Ngọt</span>
                            </div>
                        </div>
                        <div class="meta-info">
                            <span><i class="fa fa-calendar"></i> 10/02/2026</span>
                            <span><i class="fa fa-clock"></i> 5 phút đọc</span>
                            <span><i class="fa fa-eye"></i> 1.2k lượt xem</span>
                        </div>
                    </div>
                </div>
                
                <%-- Featured Image --%>
                <div class="featured-image">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771168116/v2sheflh37itucranawb.webp" alt="Bánh Chocolate">
                </div>
                
                <%-- Content --%>
                <div class="article-content">
                    
                    <p class="lead">
                        Bánh chocolate tan chảy là món bánh được yêu thích nhất với lớp kem mềm mịn 
                        tan trong miệng. Hôm nay chúng ta sẽ cùng học cách làm món bánh tuyệt vời này!
                    </p>
                    
                    <%-- Quick Info Box --%>
                    <div class="quick-info">
                        <div class="info-item">
                            <i class="fa fa-clock"></i>
                            <div>
                                <strong>Thời gian</strong>
                                <span>45 phút</span>
                            </div>
                        </div>
                        <div class="info-item">
                            <i class="fa fa-chart-line"></i>
                            <div>
                                <strong>Độ khó</strong>
                                <span>Trung bình</span>
                            </div>
                        </div>
                        <div class="info-item">
                            <i class="fa fa-users"></i>
                            <div>
                                <strong>Khẩu phần</strong>
                                <span>6-8 người</span>
                            </div>
                        </div>
                    </div>
                    
                    <h2><i class="fa fa-list-ul"></i> Nguyên Liệu Cần Chuẩn Bị</h2>
                    
                    <div class="ingredients-grid">
                        <div class="ingredient-section">
                            <h3>Phần Bánh</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✓</span>
                                    <span>200g chocolate đen (70% cacao)</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>150g bơ lạt</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>4 quả trứng gà</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>100g đường trắng</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>80g bột mì đa dụng</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>30g bột cacao</span>
                                </li>
                            </ul>
                        </div>
                        
                        <div class="ingredient-section">
                            <h3>Phần Kem Phủ</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✓</span>
                                    <span>200ml whipping cream</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>100g chocolate đen</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>50g bơ lạt</span>
                                </li>
                            </ul>
                        </div>
                    </div>
                    
                    <h2><i class="fa fa-tasks"></i> Các Bước Thực Hiện</h2>
                    
                    <div class="steps-timeline">
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">1</span>
                            </div>
                            <div class="step-content">
                                <h3>Chuẩn bị nguyên liệu</h3>
                                <p>
                                    Rây bột mì và bột cacao qua rây mịn. Lót giấy nến vào khuôn 
                                    và phết bơ. Làm nóng lò 180°C trong 10 phút.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">2</span>
                            </div>
                            <div class="step-content">
                                <h3>Chế biến chocolate</h3>
                                <p>
                                    Cho chocolate và bơ vào bát, cách thủy đến khi tan chảy. 
                                    Khuấy đều và để nguội 5 phút.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">3</span>
                            </div>
                            <div class="step-content">
                                <h3>Đánh trứng và đường</h3>
                                <p>
                                    Đánh trứng và đường bông trong 5-7 phút cho đến khi 
                                    hỗn hợp màu vàng nhạt và xốp bông.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">4</span>
                            </div>
                            <div class="step-content">
                                <h3>Trộn chocolate với trứng</h3>
                                <p>
                                    Từ từ rót chocolate vào trứng, khuấy nhẹ theo hình số 8. 
                                    Sàng bột vào và trộn đều.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">5</span>
                            </div>
                            <div class="step-content">
                                <h3>Nướng bánh</h3>
                                <p>
                                    Đổ hỗn hợp vào khuôn, nướng 25-30 phút ở 180°C. 
                                    Kiểm tra bằng tăm, tăm ra dính một chút là được.
                                </p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="tip-card">
                        <div class="tip-icon">
                            <i class="fa fa-lightbulb"></i>
                        </div>
                        <div class="tip-text">
                            <h4>💡 Mẹo Từ Chef Mai</h4>
                            <p>
                                Để bánh có lớp kem tan chảy bên trong, nướng ít thời gian hơn. 
                                Khi tăm ra còn dính nhiều bánh là hoàn hảo!
                            </p>
                        </div>
                    </div>
                    
                    <h2><i class="fa fa-sparkles"></i> Làm Kem Phủ</h2>
                    
                    <p>
                        Đun sôi whipping cream, đổ vào chocolate đã bẻ nhỏ. Để yên 2 phút, 
                        sau đó khuấy đều. Thêm bơ và khuấy cho mịn bóng.
                    </p>
                    
                    <div class="image-gallery">
                        <img src="https://images.unsplash.com/photo-1606890737304-57a1ca8a5b62?w=600" alt="Kem chocolate">
                        <img src="https://images.unsplash.com/photo-1548365328-8c6db3220e4c?w=600" alt="Phủ kem">
                    </div>
                    
                    <div class="quote-card">
                        <i class="fa fa-quote-left"></i>
                        <p>
                            "Làm bánh không chỉ là nghệ thuật, mà còn là tình yêu và sự kiên nhẫn. 
                            Mỗi chiếc bánh là một câu chuyện đáng nhớ."
                        </p>
                        <div class="quote-author">
                            <img src="https://ui-avatars.com/api/?name=Chef+Mai&background=ff7a18&color=fff&size=40" alt="Chef Mai">
                            <span>Chef Mai</span>
                        </div>
                    </div>
                    
                    <h2><i class="fa fa-box"></i> Bảo Quản</h2>
                    
                    <p>
                        Bánh nên bảo quản trong hộp kín ở ngăn mát tủ lạnh, giữ được 3-4 ngày. 
                        Trước khi ăn, để bánh ở nhiệt độ phòng 15-20 phút.
                    </p>
                    
                    <div class="success-message">
                        <i class="fa fa-check-circle"></i>
                        <div>
                            <strong>Chúc mừng!</strong>
                            <p>Bạn đã hoàn thành công thức bánh chocolate tan chảy. Hãy thưởng thức thành quả nhé! 🎉</p>
                        </div>
                    </div>
                    
                </div>
                
                <%-- Tags & Share --%>
                <div class="article-footer">
                    <div class="tags-section">
                        <i class="fa fa-tags"></i>
                        <span class="tag">Chocolate</span>
                        <span class="tag">Công Thức</span>
                        <span class="tag">Bánh Ngọt</span>
                        <span class="tag">Dễ Làm</span>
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
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771168506/f4rkdcqfge8ekyuljhbg.webp" alt="Chef Mai" class="author-avatar">
                    <h3>Chef Mai</h3>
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