<%-- 
    Document   : header
    Created on : Feb 1, 2026, 1:55:18 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<div class="admin-header">

    <div class="header-left">
        <h2>${pageTitle}</h2>
        <p>Chào mừng trở lại, ${sessionScope.admin.fullName}</p>
    </div>

    <div class="header-right">
        <div>
            Admin<br>
            ${sessionScope.admin.email}
        </div>
    </div>

</div>
