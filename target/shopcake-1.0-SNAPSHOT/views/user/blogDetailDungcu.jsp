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
            <span>Dụng Cụ Làm Bánh</span>
        </div>
        
        <%-- Main Content --%>
        <div class="detail-wrapper">
            
            <%-- Left: Article --%>
            <article class="main-article">
                
                <%-- Hero Section --%>
                <div class="article-hero">
                    <span class="hero-tag">Mẹo Vặt</span>
                    <h1 class="article-title">10 Dụng Cụ Không Thể Thiếu Khi Làm Bánh</h1>
                    
                    <div class="article-meta">
                        <div class="author-box">
                            <img src=" https://res.cloudinary.com/dhwtycrov/image/upload/v1771167618/xngyintsokc0n6optjy0.webp" alt="Chef Anh">
                            <div>
                                <span class="author-name">Chef Anh</span>
                                <span class="author-role">Chuyên Gia Bánh Mì</span>
                            </div>
                        </div>
                        <div class="meta-info">
                            <span><i class="fa fa-calendar"></i> 01/02/2026</span>
                            <span><i class="fa fa-clock"></i> 5 phút đọc</span>
                            <span><i class="fa fa-eye"></i> 1.1k lượt xem</span>
                        </div>
                    </div>
                </div>
                
                <%-- Featured Image --%>
                <div class="featured-image">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771165325/ryoulzzn5mixnmfhucfm.jpg" alt="Dụng cụ làm bánh">
                </div>
                
                <%-- Content --%>
                <div class="article-content">
                    
                    <p class="lead">
                        Đầu tư vào dụng cụ làm bánh chất lượng sẽ giúp bạn tiết kiệm thời gian 
                        và làm bánh hiệu quả hơn rất nhiều. Dưới đây là 10 dụng cụ không thể thiếu!
                    </p>
                    
                    <%-- Quick Info Box --%>
                    <div class="quick-info">
                        <div class="info-item">
                            <i class="fa fa-dollar-sign"></i>
                            <div>
                                <strong>Ngân sách</strong>
                                <span>2-5 triệu VNĐ</span>
                            </div>
                        </div>
                        <div class="info-item">
                            <i class="fa fa-shopping-cart"></i>
                            <div>
                                <strong>Mức độ</strong>
                                <span>Cơ bản</span>
                            </div>
                        </div>
                        <div class="info-item">
                            <i class="fa fa-star"></i>
                            <div>
                                <strong>Ưu tiên</strong>
                                <span>Cao</span>
                            </div>
                        </div>
                    </div>
                    
                    <h2><i class="fa fa-list-ol"></i> Top 10 Dụng Cụ Thiết Yếu</h2>
                    
                    <div class="steps-timeline">
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">1</span>
                            </div>
                            <div class="step-content">
                                <h3>Máy Đánh Trứng / Máy Trộn Bột</h3>
                                <p>
                                    Đây là dụng cụ quan trọng nhất! Có thể chọn máy cầm tay (1-2 triệu) 
                                    hoặc máy để bàn (3-5 triệu). Máy để bàn KitchenAid là lựa chọn tốt nhất 
                                    cho người làm bánh thường xuyên.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">2</span>
                            </div>
                            <div class="step-content">
                                <h3>Cân Điện Tử (0.1g - 3kg)</h3>
                                <p>
                                    Làm bánh cần đo lường chính xác. Cân điện tử giúp bạn đo đúng từng gram 
                                    bột, đường, bơ. Giá khoảng 200-500k, nên chọn loại có độ chính xác 0.1g.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">3</span>
                            </div>
                            <div class="step-content">
                                <h3>Bộ Khuôn Nướng Đa Dạng</h3>
                                <p>
                                    Cần có: khuôn tròn 20-22cm, khuôn chữ nhật 20x30cm, khuôn cupcake 12 lỗ. 
                                    Nên chọn khuôn có lớp chống dính tốt hoặc khuôn silicone cao cấp.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">4</span>
                            </div>
                            <div class="step-content">
                                <h3>Bộ Rây Bột & Sàng</h3>
                                <p>
                                    Rây bột giúp loại bỏ cục và làm bột mịn hơn. Nên có 2 loại: rây lưới mịn 
                                    cho bột mì, và rây lưới to hơn cho rây hạt hạnh nhân, bột cacao.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">5</span>
                            </div>
                            <div class="step-content">
                                <h3>Spatula Silicon & Dao Phết</h3>
                                <p>
                                    Spatula silicon chịu nhiệt cao, dùng để trộn bột, gạt sạch hỗn hợp. 
                                    Dao phết (offset spatula) dùng để phết kem lên bánh. Cần có cả 2 loại!
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">6</span>
                            </div>
                            <div class="step-content">
                                <h3>Bộ Cốc & Thìa Đong</h3>
                                <p>
                                    Dù đã có cân, nhưng cốc đong vẫn cần cho chất lỏng (sữa, nước). 
                                    Bộ thìa đong (1 cup, 1/2 cup, 1/4 cup, tbsp, tsp) giúp đo nhanh.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">7</span>
                            </div>
                            <div class="step-content">
                                <h3>Nhiệt Kế Lò Nướng & Thực Phẩm</h3>
                                <p>
                                    Nhiệt kế lò kiểm tra nhiệt độ chính xác (nhiều lò không đúng nhiệt). 
                                    Nhiệt kế que dùng để đo nhiệt caramel, chocolate (khoảng 200-300k).
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">8</span>
                            </div>
                            <div class="step-content">
                                <h3>Giấy Nến & Lưới Tản Nhiệt</h3>
                                <p>
                                    Giấy nến (parchment paper) lót khuôn giúp bánh không dính. 
                                    Lưới tản nhiệt để bánh nguội đều và nhanh hơn. Thiết yếu cho mọi công thức!
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">9</span>
                            </div>
                            <div class="step-content">
                                <h3>Bộ Túi & Đầu Bắt Kem</h3>
                                <p>
                                    Túi bắt kem dùng một lần hoặc túi vải. Bộ đầu cơ bản: 1M (rosette), 
                                    2D (star), 104 (petal), số 3-4 (writing). Giá bộ khoảng 100-200k.
                                </p>
                            </div>
                        </div>
                        
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">10</span>
                            </div>
                            <div class="step-content">
                                <h3>Bộ Bát Trộn Inox</h3>
                                <p>
                                    Cần ít nhất 3 chiếc: nhỏ (1L), vừa (2-3L), lớn (5L). Inox bền, 
                                    dễ vệ sinh và có thể cách thủy. Tránh dùng nhựa vì dễ hút mùi.
                                </p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="tip-card">
                        <div class="tip-icon">
                            <i class="fa fa-money-bill-wave"></i>
                        </div>
                        <div class="tip-text">
                            <h4>💡 Mẹo Tiết Kiệm</h4>
                            <p>
                                Không cần mua tất cả cùng lúc! Ưu tiên: Cân → Máy đánh → Khuôn → Spatula. 
                                Mua dần theo nhu cầu. Tránh mua đồ quá rẻ vì dễ hỏng và kém chất lượng.
                            </p>
                        </div>
                    </div>
                    
                    <h2><i class="fa fa-shopping-bag"></i> Nơi Mua Uy Tín</h2>
                    
                    <div class="ingredients-grid">
                        <div class="ingredient-section">
                            <h3>Online</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✓</span>
                                    <span>Shopee/Lazada (nhiều lựa chọn)</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Bếp Xinh (chuyên dụng cụ)</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Bakery World VN</span>
                                </li>
                            </ul>
                        </div>
                        
                        <div class="ingredient-section">
                            <h3>Cửa Hàng Vật Lý</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✓</span>
                                    <span>Phố Hàng Bông, Hà Nội</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Chợ Tân Định, TP.HCM</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Metro, BigC (một số dụng cụ)</span>
                                </li>
                            </ul>
                        </div>
                    </div>
                    
                    <div class="success-message">
                        <i class="fa fa-check-circle"></i>
                        <div>
                            <strong>Sẵn Sàng!</strong>
                            <p>Với 10 dụng cụ này, bạn đã có đủ để làm hầu hết các loại bánh! 🎉</p>
                        </div>
                    </div>
                    
                </div>
                
                <%-- Tags & Share --%>
                <div class="article-footer">
                    <div class="tags-section">
                        <i class="fa fa-tags"></i>
                        <span class="tag">Dụng Cụ</span>
                        <span class="tag">Mẹo Vặt</span>
                        <span class="tag">Shopping</span>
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
            
            <%-- Right: Sidebar --%>
            <aside class="sidebar">
                
                <%-- Author Card --%>
                <div class="sidebar-card author-card">
                    <img src=" https://res.cloudinary.com/dhwtycrov/image/upload/v1771167618/xngyintsokc0n6optjy0.webp" alt="Chef Anh" class="author-avatar">
                    <h3>Chef Anh</h3>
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
                        
                        <a href="${pageContext.request.contextPath}/blog/chon-bot" class="popular-item">
                            <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771165643/drfqkiryxdv5x9adgb4u.png" alt="Bột">
                            <div>
                                <h4>Cách Chọn Bột Mì Phù Hợp</h4>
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
        
  
</section>