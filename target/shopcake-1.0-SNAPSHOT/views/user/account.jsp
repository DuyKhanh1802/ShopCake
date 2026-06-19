<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<div class="container account-page">
    <h2 class="mb-4">Tài Khoản Của Tôi</h2>
    <div class="account-wrapper">
        <!-- LEFT -->
        <div class="account-menu">
            <div class="avatar">👤</div>
            <h5>${user.fullName}</h5>
            <p class="text-muted">${user.email}</p>
            <ul>
                <li class="active">Thông Tin Cá Nhân</li>
                <li><a href="${pageContext.request.contextPath}/order/history">Đơn Hàng Của Tôi</a></li>
                <li><a class="logout" href="${pageContext.request.contextPath}/auth/logout">Đăng Xuất</a></li>
            </ul>
        </div>
        
        <!-- RIGHT -->
        <div class="account-content">
            <form action="${pageContext.request.contextPath}/auth/account/update" method="post" id="accountForm">
                <div class="content-header">
                    <h4>Thông Tin Cá Nhân</h4>
                    <button type="button" class="edit-btn" id="editBtn" onclick="enableEdit()">
                        <i class="fa fa-edit"></i> Chỉnh sửa
                    </button>
                </div>
                
                <div class="form-group">
                    <label>Họ và tên</label>
                    <input type="text" name="fullName" id="fullName" value="${user.fullName}" disabled required>
                </div>
                
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" id="email" value="${user.email}" disabled required>
                </div>
                
                <div class="form-group">
                    <label>Số điện thoại</label>
                    <input type="text" name="phone" id="phone" value="${user.phone}" disabled placeholder="0123456789">
                </div>
                
                <div class="action-btns" style="display:none;">
                    <button type="button" class="cancel-btn" onclick="cancelEdit()">
                        <i class="fa fa-times"></i> Hủy
                    </button>
                    <button type="submit" class="save-btn">
                        <i class="fa fa-save"></i> Lưu thay đổi
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
// Lưu giá trị ban đầu
let originalValues = {
    fullName: "${user.fullName}",
    email: "${user.email}",
    phone: "${user.phone}"
};

function enableEdit() {
    // Enable inputs
    document.querySelectorAll("input[name]").forEach(input => {
        input.disabled = false;
        input.classList.add('editing');
    });
    
    // Show action buttons
    document.querySelector(".action-btns").style.display = "flex";
    
    // Hide edit button
    document.getElementById("editBtn").style.display = "none";
    
    // Focus vào field đầu tiên
    document.getElementById("fullName").focus();
}

function cancelEdit() {
    // Restore original values
    document.getElementById("fullName").value = originalValues.fullName;
    document.getElementById("email").value = originalValues.email;
    document.getElementById("phone").value = originalValues.phone;
    
    // Disable inputs
    document.querySelectorAll("input[name]").forEach(input => {
        input.disabled = true;
        input.classList.remove('editing');
    });
    
    // Hide action buttons
    document.querySelector(".action-btns").style.display = "none";
    
    // Show edit button
    document.getElementById("editBtn").style.display = "block";
}

// Validate form trước khi submit
document.getElementById("accountForm").addEventListener("submit", function(e) {
    const fullName = document.getElementById("fullName").value.trim();
    const email = document.getElementById("email").value.trim();
    const phone = document.getElementById("phone").value.trim();
    
    // Validate họ tên
    if (fullName.length < 3) {
        e.preventDefault();
        alert("Họ tên phải có ít nhất 3 ký tự!");
        return false;
    }
    
    // Validate email
    const emailRegex = /^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/;
    if (!emailRegex.test(email)) {
        e.preventDefault();
        alert("Email không hợp lệ!");
        return false;
    }
    
    // Validate phone (nếu có nhập)
    if (phone && !/^0\d{9}$/.test(phone)) {
        e.preventDefault();
        alert("Số điện thoại phải có 10 số và bắt đầu bằng 0!");
        return false;
    }
    
    return true;
});

</script>

<c:if test="${not empty message}">
    <div class="toast-message ${messageType}">
        <i class="fa ${messageType == 'success' ? 'fa-check-circle' : 'fa-exclamation-circle'}"></i>
        ${message}
    </div>
    
    <style>
        .toast-message {
            position: fixed !important;
            top: 20px !important;
            right: 20px !important;
            background: white !important;
            padding: 20px 30px !important;
            border-radius: 12px !important;
            box-shadow: 0 8px 24px rgba(0,0,0,0.2) !important;
            z-index: 999999 !important;
            display: flex !important;
            align-items: center !important;
            gap: 12px !important;
        }
        .toast-message.success {
            border-left: 6px solid #2E7D5A !important;
            color: #2E7D5A !important;
        }
        .toast-message.error {
            border-left: 6px solid #B83232 !important;
            color: #B83232 !important;
        }
    </style>
        
    <script>
        setTimeout(function () {
            const toast = document.querySelector('.toast-message');
            if (toast) {
                toast.style.animation = 'slideOut 0.3s ease-out';
                setTimeout(() => toast.remove(), 300);
            }
        }, 3000);
    </script>   
</c:if>