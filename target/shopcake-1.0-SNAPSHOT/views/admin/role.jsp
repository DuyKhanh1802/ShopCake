<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="page-bg">
    <section class="page-title">
        <div>
            <h1>Quản lý vai trò</h1>
            <p>Quản lý các vai trò và quyền hạn trong hệ thống</p>
        </div>
        <a class="btn-add" href="${pageContext.request.contextPath}/admin/role/add">
            <i class="fa fa-plus"></i> Thêm vai trò
        </a>
    </section>

    <div class="role-grid">
        <c:forEach items="${roles}" var="r">
            <div class="role-card ${r.roleName}">
                <div class="role-head">
                    <span class="icon">
                        <c:choose>
                            <c:when test="${r.roleName=='Admin'}">🔐</c:when>
                            <c:when test="${r.roleName=='Customer'}">👤</c:when>
                            <c:otherwise>🧑‍💼</c:otherwise>
                        </c:choose>
                    </span>
                    <div>
                        <h3>${r.roleName}</h3>
                        <span class="rid">Role ID: ${r.roleId}</span>
                    </div>
                </div>
                <div class="role-action">
                    <a href="${pageContext.request.contextPath}/admin/role/edit/${r.roleId}">
                        <i class="fa fa-pen"></i>
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/role/delete/${r.roleId}"
                       onclick="return confirm('Xóa vai trò này?')">
                        <i class="fa fa-trash"></i>
                    </a>
                </div>
            </div>
        </c:forEach>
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