<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<div class="payment-wrapper">
    <!-- Header -->
    <div class="payment-header">
        <div class="container">
            <div class="header-content">
                <i class="fa fa-arrow-left back-btn" onclick="history.back()"></i>
                <h2>Thanh toán đơn hàng</h2>
                <div class="order-badge">
                    <i class="fa fa-receipt"></i>
                    Đơn hàng #${order.orderId}
                </div>
            </div>
        </div>
    </div>

    <div class="container">
        <div class="payment-container">
            <!-- Left Column: QR Code -->
            <div class="qr-section">
                <div class="qr-card">
                    <div class="qr-header">
                        <i class="fa fa-qrcode"></i>
                        <h3>Quét mã QR để thanh toán</h3>
                    </div>
                    
                    <div class="qr-image-wrapper">
                        <div class="qr-border">
                            <img src="${qrContent}" alt="QR Code thanh toán" class="qr-image">
                        </div>
                        <div class="scan-animation"></div>
                    </div>
                    
                    <div class="qr-instructions">
                        <div class="instruction-item">
                            <span class="step-number">1</span>
                            <p>Mở app ngân hàng hoặc ví điện tử</p>
                        </div>
                        <div class="instruction-item">
                            <span class="step-number">2</span>
                            <p>Quét mã QR hoặc nhập thông tin thủ công</p>
                        </div>
                        <div class="instruction-item">
                            <span class="step-number">3</span>
                            <p>Xác nhận thanh toán</p>
                        </div>
                    </div>
                    
                    <div class="bank-logos">
                        <img src="https://cdn.haitrieu.com/wp-content/uploads/2022/10/Logo-MoMo-Square.png" alt="MoMo">
                        <img src="https://cdn.haitrieu.com/wp-content/uploads/2022/10/Logo-ZaloPay-Square.png" alt="ZaloPay">
                        <img src="https://cdn.haitrieu.com/wp-content/uploads/2022/10/Logo-VietinBank.png" alt="VietinBank">
                        <img src="https://cdn.haitrieu.com/wp-content/uploads/2022/10/Logo-Vietcombank.png" alt="Vietcombank">
                    </div>
                </div>
            </div>

            <!-- Right Column: Payment Info -->
            <div class="info-section">
                <!-- Order Summary -->
                <div class="info-card order-summary">
                    <div class="card-header">
                        <i class="fa fa-shopping-bag"></i>
                        <h4>Thông tin đơn hàng</h4>
                    </div>
                    <div class="summary-item">
                        <span>Mã đơn hàng</span>
                        <strong>#${order.orderId}</strong>
                    </div>
                    <div class="summary-item total">
                        <span>Tổng thanh toán</span>
                        <strong class="amount">
                            <fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/>đ
                        </strong>
                    </div>
                </div>

                <!-- Bank Info -->
                <div class="info-card bank-info">
                    <div class="card-header">
                        <i class="fa fa-university"></i>
                        <h4>Thông tin chuyển khoản</h4>
                    </div>
                    
                    <div class="info-row">
                        <div class="info-label">
                            <i class="fa fa-building"></i>
                            Ngân hàng
                        </div>
                        <div class="info-value">
                            <strong>Vietcombank</strong>
                            <button class="copy-btn" onclick="copyText('Vietcombank')">
                                <i class="fa fa-copy"></i>
                            </button>
                        </div>
                    </div>

                    <div class="info-row">
                        <div class="info-label">
                            <i class="fa fa-credit-card"></i>
                            Số tài khoản
                        </div>
                        <div class="info-value">
                            <strong>0123456789</strong>
                            <button class="copy-btn" onclick="copyText('0123456789')">
                                <i class="fa fa-copy"></i>
                            </button>
                        </div>
                    </div>

                    <div class="info-row">
                        <div class="info-label">
                            <i class="fa fa-user"></i>
                            Chủ tài khoản
                        </div>
                        <div class="info-value">
                            <strong>PHAM DUY KHANH</strong>
                            <button class="copy-btn" onclick="copyText('PHAM DUY KHANH')">
                                <i class="fa fa-copy"></i>
                            </button>
                        </div>
                    </div>

                    <div class="info-row highlight">
                        <div class="info-label">
                            <i class="fa fa-money-bill-wave"></i>
                            Số tiền
                        </div>
                        <div class="info-value">
                            <strong class="amount-highlight">
                                <fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/>đ
                            </strong>
                            <button class="copy-btn" onclick="copyText('${order.totalPrice}')">
                                <i class="fa fa-copy"></i>
                            </button>
                        </div>
                    </div>

                    <div class="info-row highlight">
                        <div class="info-label">
                            <i class="fa fa-file-alt"></i>
                            Nội dung
                        </div>
                        <div class="info-value">
                            <strong class="content-highlight">DH${order.orderId}</strong>
                            <button class="copy-btn" onclick="copyText('DH${order.orderId}')">
                                <i class="fa fa-copy"></i>
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Warning -->
                <div class="warning-card">
                    <i class="fa fa-exclamation-circle"></i>
                    <div>
                        <strong>Lưu ý quan trọng:</strong>
                        <p>Vui lòng chuyển khoản <strong>đúng nội dung</strong> để đơn hàng được xử lý tự động</p>
                    </div>
                </div>

                <!-- Action Buttons -->
                <div class="action-buttons">
                    <form action="${pageContext.request.contextPath}/payment/confirm" method="post">
                        <input type="hidden" name="orderId" value="${order.orderId}">
                        <button type="submit" class="btn-confirm">
                            <i class="fa fa-check-circle"></i>
                            Tôi đã chuyển khoản
                        </button>
                    </form>
                    <a href="${pageContext.request.contextPath}/order/history" class="btn-secondary">
                        <i class="fa fa-clock"></i>
                        Xem đơn hàng
                    </a>
                </div>

                <!-- Timer -->
                <div class="timer-info">
                    <i class="fa fa-hourglass-half"></i>
                    Vui lòng thanh toán trong <span id="timer">15:00</span>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Toast for copy -->
<div id="copyToast" class="copy-toast">
    <i class="fa fa-check-circle"></i>
    Đã sao chép!
</div>

<script>
// Copy to clipboard
function copyText(text) {
    navigator.clipboard.writeText(text).then(() => {
        const toast = document.getElementById('copyToast');
        toast.classList.add('show');
        setTimeout(() => {
            toast.classList.remove('show');
        }, 2000);
    });
}

// Countdown timer
let timeLeft = 15 * 60; // 15 minutes
const timerElement = document.getElementById('timer');

const countdown = setInterval(() => {
    timeLeft--;
    const minutes = Math.floor(timeLeft / 60);
    const seconds = timeLeft % 60;
    timerElement.textContent = `${minutes}:${seconds.toString().padStart(2, '0')}`;
    
    if (timeLeft <= 0) {
        clearInterval(countdown);
        alert('Hết thời gian thanh toán!');
    }
}, 1000);
</script>

