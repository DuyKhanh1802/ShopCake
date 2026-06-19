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
            <span>Hành Trình</span>
        </div>

        <%-- Main Content --%>
        <div class="detail-wrapper">

            <%-- Left: Article --%>
            <article class="main-article">

                <%-- Hero Section --%>
                <div class="article-hero">
                    <span class="hero-tag">Câu Chuyện</span>
                    <h1 class="article-title">Hành Trình Từ Sở Thích Đến Nghề Làm Bánh Chuyên Nghiệp</h1>

                    <div class="article-meta">
                        <div class="author-box">
                            <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771167749/iqlpvnrhyoxzqrxxxi3x.jpg" alt="Chef Linh">
                            <div>
                                <span class="author-name">Chef Linh</span>
                                <span class="author-role">Nghệ Nhân Trang Trí</span>
                            </div>
                        </div>
                        <div class="meta-info">
                            <span><i class="fa fa-calendar"></i> 29/01/2026</span>
                            <span><i class="fa fa-clock"></i> 7 phút đọc</span>
                            <span><i class="fa fa-eye"></i> 720 lượt xem</span>
                        </div>
                    </div>
                </div>

                <%-- Featured Image --%>
                <div class="featured-image">
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771165429/r3ynno0goigdky31j3xx.png" alt="Hành trình">
                </div>

                <%-- Content --%>
                <div class="article-content">

                    <p class="lead">
                        Đây là câu chuyện về hành trình 5 năm của tôi, từ một người yêu thích làm bánh 
                        nghiệp dư đến việc mở tiệm bánh riêng. Hy vọng câu chuyện này sẽ truyền cảm hứng 
                        cho bạn theo đuổi đam mê của mình!
                    </p>

                    <h2><i class="fa fa-seedling"></i> Khởi Đầu (2019)</h2>

                    <p>
                        Năm 2019, tôi chỉ là một nhân viên văn phòng làm việc 9-5 ở một công ty IT. 
                        Cuối tuần, tôi thường làm bánh để giảm stress. Lúc đầu chỉ là bánh quy đơn giản, 
                        rồi tôi dần dần thử các công thức phức tạp hơn.
                    </p>

                    <div class="quote-card">
                        <i class="fa fa-quote-left"></i>
                        <p>
                            "Lần đầu tiên làm thành công bánh bông lan, tôi đã khóc. Không phải vì khó, 
                            mà vì cảm giác hạnh phúc khi tạo ra được thứ gì đó bằng chính đôi tay mình."
                        </p>
                        <div class="quote-author">
                            <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771167749/iqlpvnrhyoxzqrxxxi3x.jpg" alt="Chef Linh">
                            <span>Chef Linh, 2019</span>
                        </div>
                    </div>

                    <h2><i class="fa fa-chart-line"></i> Giai Đoạn Phát Triển (2020-2021)</h2>

                    <div class="steps-timeline">
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">1</span>
                            </div>
                            <div class="step-content">
                                <h3>Học Hỏi Không Ngừng</h3>
                                <p>
                                    Tôi bắt đầu tham gia các khóa học online, xem YouTube, đọc sách về làm bánh. 
                                    Mỗi tối sau giờ làm, tôi dành 2-3 tiếng để nghiên cứu kỹ thuật mới.
                                </p>
                            </div>
                        </div>

                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">2</span>
                            </div>
                            <div class="step-content">
                                <h3>Chia Sẻ Với Mọi Người</h3>
                                <p>
                                    Tôi bắt đầu mang bánh đến công ty chia sẻ. Phản hồi tích cực từ đồng nghiệp 
                                    là động lực lớn. Họ thậm chí đặt bánh sinh nhật, bánh cưới từ tôi!
                                </p>
                            </div>
                        </div>

                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">3</span>
                            </div>
                            <div class="step-content">
                                <h3>Tạo Trang Facebook</h3>
                                <p>
                                    Cuối 2020, tôi lập trang "Bánh Của Linh" trên Facebook. Bắt đầu nhận order nhỏ, 
                                    làm vào cuối tuần. Tháng đầu chỉ có 3 đơn, nhưng tôi rất hạnh phúc!
                                </p>
                            </div>
                        </div>
                    </div>

                    <div class="tip-card">
                        <div class="tip-icon">
                            <i class="fa fa-exclamation-circle"></i>
                        </div>
                        <div class="tip-text">
                            <h4>⚠️ Thời Kỳ Khó Khăn</h4>
                            <p>
                                Năm 2021 là năm tôi thất bại nhiều nhất. Bánh bị lỗi, khách than phiền, 
                                tôi mất tiền và tự tin. Nhưng mỗi lần thất bại là một bài học quý giá. 
                                Tôi học được cách quản lý thời gian, chọn nguyên liệu, và giao tiếp với khách.
                            </p>
                        </div>
                    </div>

                    <h2><i class="fa fa-rocket"></i> Quyết Định Lớn (2022)</h2>

                    <p>
                        Tháng 3/2022, tôi nhận được đơn hàng lớn nhất: 100 chiếc cupcake cho sự kiện công ty. 
                        Đây là lúc tôi nhận ra mình không thể làm part-time nữa. Tôi cần chọn: 
                        công việc văn phòng hay đam mê làm bánh?
                    </p>

                    <p>
                        Sau nhiều đêm trằn trọc, tôi quyết định nghỉ việc. Gia đình lo lắng, bạn bè nghi ngờ, 
                        nhưng tôi tin vào con đường của mình. Tháng 6/2022, tôi chính thức trở thành 
                        thợ làm bánh full-time.
                    </p>

                    <div class="image-gallery">
                        <img src="https://images.unsplash.com/photo-1464349095431-e9a21285b5f3?w=600" alt="Tiệm bánh">
                        <img src="https://images.unsplash.com/photo-1478144592103-25e218a04891?w=600" alt="Làm bánh">
                    </div>

                    <h2><i class="fa fa-store"></i> Mở Tiệm (2023)</h2>

                    <p>
                        Tháng 2/2023, sau 8 tháng làm việc tại nhà, tôi mở tiệm bánh nhỏ 30m² tại quận Cầu Giấy. 
                        Tên tiệm: "Sweet Bakery by Linh". Ngày khai trương, tôi đã khóc - lần này là nước mắt 
                        hạnh phúc và tự hào.
                    </p>

                    <div class="ingredients-grid">
                        <div class="ingredient-section">
                            <h3>Con Số Hiện Tại</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✓</span>
                                    <span>50-70 đơn/tuần</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>3 nhân viên</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>2000+ khách hàng thân thiết</span>
                                </li>
                            </ul>
                        </div>

                        <div class="ingredient-section">
                            <h3>Thành Tựu</h3>
                            <ul class="ingredient-list">
                                <li>
                                    <span class="check">✓</span>
                                    <span>Top 10 tiệm bánh Hà Nội (Foody)</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>15k followers Facebook</span>
                                </li>
                                <li>
                                    <span class="check">✓</span>
                                    <span>Mở thêm chi nhánh 2 (2024)</span>
                                </li>
                            </ul>
                        </div>
                    </div>

                    <h2><i class="fa fa-heart"></i> Lời Khuyên Cho Bạn</h2>

                    <div class="steps-timeline">
                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">1</span>
                            </div>
                            <div class="step-content">
                                <h3>Bắt Đầu Từ Nhỏ</h3>
                                <p>
                                    Đừng vội mở tiệm ngay. Hãy làm tại nhà, bán cho bạn bè, tạo fanpage. 
                                    Test thị trường và học hỏi trước.
                                </p>
                            </div>
                        </div>

                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">2</span>
                            </div>
                            <div class="step-content">
                                <h3>Chất Lượng Là Trên Hết</h3>
                                <p>
                                    Đừng bao giờ hạ thấp chất lượng để tăng lợi nhuận. Khách hàng hài lòng 
                                    sẽ quay lại và giới thiệu cho người khác.
                                </p>
                            </div>
                        </div>

                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">3</span>
                            </div>
                            <div class="step-content">
                                <h3>Học Hỏi Không Ngừng</h3>
                                <p>
                                    Đến bây giờ tôi vẫn đi học thêm kỹ thuật mới. Ngành làm bánh luôn 
                                    thay đổi, bạn phải cập nhật xu hướng.
                                </p>
                            </div>
                        </div>

                        <div class="step-item">
                            <div class="step-marker">
                                <span class="step-number">4</span>
                            </div>
                            <div class="step-content">
                                <h3>Kiên Nhẫn Và Tin Tưởng</h3>
                                <p>
                                    Thành công không đến sau 1 đêm. Tôi mất 5 năm để đến được ngày hôm nay. 
                                    Hãy tin vào bản thân và kiên trì!
                                </p>
                            </div>
                        </div>
                    </div>

                    <div class="success-message">
                        <i class="fa fa-check-circle"></i>
                        <div>
                            <strong>Tin Vào Đam Mê!</strong>
                            <p>
                                Nếu bạn yêu làm bánh, hãy theo đuổi nó. Đừng để ai làm bạn nghi ngờ ước mơ của mình. 
                                Bạn có thể làm được! 💪❤️
                            </p>
                        </div>
                    </div>

                </div>

                <%-- Tags & Share --%>
                <div class="article-footer">
                    <div class="tags-section">
                        <i class="fa fa-tags"></i>
                        <span class="tag">Câu Chuyện</span>
                        <span class="tag">Truyền Cảm Hứng</span>
                        <span class="tag">Khởi Nghiệp</span>
                        <span class="tag">Đam Mê</span>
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
                    <img src="https://res.cloudinary.com/dhwtycrov/image/upload/v1771167749/iqlpvnrhyoxzqrxxxi3x.jpg" alt="Chef Linh" class="author-avatar">
                    <h3>Chef Linh</h3>
                    <p class="author-title">Nghệ Nhân Trang Trí</p>
                    <p class="author-bio">
                        Chủ tiệm Sweet Bakery. 
                        5 năm kinh nghiệm từ làm bánh tại nhà đến mở 2 chi nhánh.
                    </p>
                    <div class="author-stats">
                        <div class="stat">
                            <strong>65+</strong>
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

                <%-- (Các card khác) --%>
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