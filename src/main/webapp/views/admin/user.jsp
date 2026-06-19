<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="page-bg">
    <section class="page-title">
        <div>
            <h1>Quản lý khách hàng</h1>
            <p>Quản lý thông tin người dùng và khách hàng</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/user/add" class="btn-add">
            <i class="fa fa-plus"></i> Thêm người dùng
        </a>
    </section>

    <div class="stat-grid">
        <div class="stat-card">
            <span>Tổng người dùng</span>
            <h2>${total}</h2>
        </div>
        <div class="stat-card">
            <span>Đang hoạt động</span>
            <h2 class="green">${active}</h2>
        </div>
        <div class="stat-card">
            <span>Khách hàng</span>
            <h2 class="blue">${customer}</h2>
        </div>
        <div class="stat-card">
            <span>Admin</span>
            <h2 class="red">${admin}</h2>
        </div>
    </div>

    <div class="product-card">
        <div class="product-top">
            <div>
                <strong>Danh sách người dùng</strong>
                <div class="total">Tổng cộng: ${total} người dùng</div>
            </div>
            <form method="get" action="${pageContext.request.contextPath}/admin/user" class="search-form">
                <div class="search-box">
                    <i class="fa fa-search"></i>
                    <input type="text" name="search" placeholder="Tìm kiếm người dùng...">
                    <button type="submit" class="btn-search">Tìm</button>
                </div>
            </form>
        </div>

        <table class="product-table">
            <thead>
                <tr>
                    <th>Họ và tên</th>
                    <th>Email</th>
                    <th>Điện thoại</th>
                    <th>Vai trò</th>
                    <th>Trạng thái</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${users}" var="u">
                    <tr>
                        <td><b>${u.fullName}</b></td>
                        <td>${u.email}</td>
                        <td>${u.phone}</td>
                        <td>
                            <span class="category">${u.roleId.roleName}</span>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${u.status}">
                                    <span class="status green">Hoạt động</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="status red">Khoá</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="actions">
                            <a href="${pageContext.request.contextPath}/admin/user/edit/${u.userId}">
                                <i class="fa fa-pen"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/user/delete/${u.userId}"
                               onclick="return confirm('Xóa người dùng này?')">
                                <i class="fa fa-trash"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>
<c:if test="${not empty message}">
    <div class="toast-message ${messageType}">
        <i class="fa ${messageType == 'success' ? 'fa-check-circle' : 'fa-exclamation-circle'}"></i>
        ${message}
    </div>

    <style>
        .toast-message {
            position: fixed;
            top: 100px;
            right: 20px !important;
            background: white;
            padding: 14px 22px;
            border-radius: 12px !important;
            box-shadow: 0 8px 24px rgba(13,31,60,0.12) !important;
            display: flex;
            align-items: center;
            gap: 12px !important;
            z-index: 9999;
            animation: slideInRight 0.4s ease-out !important;
        }

        .toast-message.success {
            border-left: 4px solid #2E7D5A;
        }
        .toast-message.success i {
            color: #2E7D5A;
            font-size: 19px;
        }
        .toast-message.error   {
            border-left: 4px solid #B83232;
        }
        .toast-message.error i {
            color: #B83232;
            font-size: 19px;
        }

        @keyframes slideInRight {
            from {
                transform: translateX(400px);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }

        @keyframes slideOut {
            to {
                opacity: 0;
                transform: translateX(400px);
            }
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