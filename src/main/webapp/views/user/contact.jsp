<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- Contact Page - Info Only -->
<div class="contact-page">
    
    <!-- Hero Section -->
    <div class="contact-hero">
        <div class="hero-content">
            <div class="hero-badge">📞 Liên Hệ</div>
            <h1>Chúng Tôi Luôn Sẵn Sàng Phục Vụ</h1>
            <p>Hãy liên hệ với chúng tôi qua các kênh bên dưới</p>
        </div>
    </div>

    <!-- Contact Info Section -->
    <div class="contact-info-section">
        <div class="container">
            
            <!-- Main Contact Cards -->
            <div class="contact-cards">
                
                <!-- Card 1: Address -->
                <div class="contact-card">
                    <div class="card-icon address">
                        <i class="fa fa-map-marker"></i>
                    </div>
                    <h3>Địa Chỉ Cửa Hàng</h3>
                    <p class="card-value">123 Phạm Đình Phùng, Ba Đình<br>Hà Nội, Việt Nam</p>
                    <a href="https://maps.google.com/?q=123+Phạm+Đình+Phùng+Ba+Đình+Hà+Nội" target="_blank" class="card-action">
                        <i class="fa fa-external-link"></i> Xem bản đồ
                    </a>
                </div>

                <!-- Card 2: Phone -->
                <div class="contact-card">
                    <div class="card-icon phone">
                        <i class="fa fa-phone"></i>
                    </div>
                    <h3>Điện Thoại</h3>
                    <p class="card-value">
                        <a href="tel:1900xxxx">Hotline: 1900-xxxx</a><br>
                        <a href="tel:0901234567">Mobile: 090-123-4567</a>
                    </p>
                    <p class="card-note">⏰ Hỗ trợ 24/7</p>
                </div>

                <!-- Card 3: Email -->
                <div class="contact-card">
                    <div class="card-icon email">
                        <i class="fa fa-envelope"></i>
                    </div>
                    <h3>Email</h3>
                    <p class="card-value">
                        <a href="mailto:info@sweetbakery.vn">info@sweetbakery.vn</a><br>
                        <a href="mailto:support@sweetbakery.vn">support@sweetbakery.vn</a>
                    </p>
                    <p class="card-note">📧 Phản hồi trong 24h</p>
                </div>

                <!-- Card 4: Working Hours -->
                <div class="contact-card">
                    <div class="card-icon hours">
                        <i class="fa fa-clock-o"></i>
                    </div>
                    <h3>Giờ Mở Cửa</h3>
                    <p class="card-value">
                        Thứ 2 - Chủ nhật: 8:00 - 22:00<br>
                        Các ngày lễ: 9:00 - 20:00
                    </p>
                    <p class="card-note">🎂 Mở cửa cả tuần</p>
                </div>

            </div>

            <!-- Social Media Section -->
            <div class="social-section">
                <h2>Kết Nối Với Chúng Tôi</h2>
                <p class="social-desc">Theo dõi để cập nhật thông tin mới nhất</p>
                <div class="social-links">
                    <a href="#" class="social-link facebook">
                        <i class="fa fa-facebook"></i>
                        <span>Facebook</span>
                    </a>
                    <a href="#" class="social-link instagram">
                        <i class="fa fa-instagram"></i>
                        <span>Instagram</span>
                    </a>
                    <a href="#" class="social-link youtube">
                        <i class="fa fa-youtube"></i>
                        <span>YouTube</span>
                    </a>
                    <a href="#" class="social-link tiktok">
                        <i class="fa fa-music"></i>
                        <span>TikTok</span>
                    </a>
                    <a href="#" class="social-link zalo">
                        <i class="fa fa-comment"></i>
                        <span>Zalo</span>
                    </a>
                </div>
            </div>

        </div>
    </div>

    <!-- Map Section -->
    <div class="map-section">
        <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3723.9074405406543!2d105.83117431533398!3d21.035154593626896!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3135ab0d8e92e9d7%3A0x8c4c3e10d7b1e3c0!2zUGjhuqFtIMSQw6xuaCBQaMO5bmcsIEJhIMSQw6xuaCwgSMOgIE7hu5lp!5e0!3m2!1svi!2s!4v1234567890123!5m2!1svi!2s" 
                width="100%" 
                height="500" 
                style="border:0;" 
                allowfullscreen="" 
                loading="lazy">
        </iframe>
    </div>

    <!-- Features Section -->
    <div class="features-section">
        <div class="container">
            <h2 class="features-title">Tại Sao Chọn Sweet Bakery?</h2>
            <div class="features-grid">
                
                <div class="feature-box">
                    <div class="feature-icon">🚚</div>
                    <h4>Giao Hàng Nhanh</h4>
                    <p>Miễn phí ship đơn từ 200k<br>Giao hàng trong 2 giờ</p>
                </div>

                <div class="feature-box">
                    <div class="feature-icon">🎂</div>
                    <h4>Sản Phẩm Tươi Ngon</h4>
                    <p>Làm mới mỗi ngày<br>Nguyên liệu cao cấp</p>
                </div>

                <div class="feature-box">
                    <div class="feature-icon">💳</div>
                    <h4>Thanh Toán Đa Dạng</h4>
                    <p>COD, VNPay, Banking<br>An toàn - Bảo mật</p>
                </div>

                <div class="feature-box">
                    <div class="feature-icon">🎁</div>
                    <h4>Tùy Chỉnh Theo Yêu Cầu</h4>
                    <p>Thiết kế riêng cho bạn<br>Tư vấn miễn phí</p>
                </div>

            </div>
        </div>
    </div>

</div>


