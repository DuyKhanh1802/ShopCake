<%-- 
    Document   : upload
    Created on : Jan 29, 2026, 11:16:30 PM
    Author     : admin
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Upload Ảnh</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                max-width: 800px;
                margin: 50px auto;
                padding: 20px;
            }
            h1 {
                color: #333;
                border-bottom: 3px solid #4CAF50;
                padding-bottom: 10px;
            }
            .upload-form {
                background: #f9f9f9;
                padding: 30px;
                border-radius: 8px;
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            }
            .message {
                padding: 15px;
                margin-bottom: 20px;
                border-radius: 5px;
                font-weight: bold;
            }
            .success {
                background-color: #d4edda;
                color: #155724;
                border: 1px solid #c3e6cb;
            }
            .error {
                background-color: #f8d7da;
                color: #721c24;
                border: 1px solid #f5c6cb;
            }
            input[type="file"] {
                margin: 15px 0;
                padding: 10px;
                border: 2px dashed #ccc;
                border-radius: 5px;
                width: 100%;
                cursor: pointer;
            }
            button {
                background-color: #4CAF50;
                color: white;
                padding: 12px 30px;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                font-size: 16px;
                margin-right: 10px;
            }
            button:hover {
                background-color: #45a049;
            }
            .delete-btn {
                background-color: #f44336;
            }
            .delete-btn:hover {
                background-color: #da190b;
            }
            .image-preview {
                margin-top: 20px;
                padding: 20px;
                background: white;
                border-radius: 8px;
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            }
            .image-preview img {
                max-width: 100%;
                height: auto;
                border-radius: 5px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.2);
            }
            .image-url {
                background: #e8f5e9;
                padding: 10px;
                margin: 10px 0;
                border-radius: 5px;
                word-break: break-all;
            }
            .image-url a {
                color: #2196F3;
                text-decoration: none;
            }
            .image-url a:hover {
                text-decoration: underline;
            }
            .info {
                color: #666;
                font-size: 14px;
                margin-top: 10px;
            }
        </style>
    </head>
    <body>
        <h1>📤 Upload Ảnh lên Cloudinary</h1>
        
        <!-- Hiển thị thông báo lỗi/thành công -->
        <c:if test="${not empty error}">
            <div class="message error">
                ❌ ${error}
            </div>
        </c:if>
        
        <c:if test="${not empty success}">
            <div class="message success">
                ✅ ${success}
            </div>
        </c:if>
        
        <div class="upload-form">
            <form action="${pageContext.request.contextPath}/upload"
                  method="post"
                  enctype="multipart/form-data">
                
                <label for="file"><strong>Chọn ảnh để upload:</strong></label>
                <input type="file" 
                       name="file" 
                       id="file"
                       accept="image/*"
                       required/>
                
                <div class="info">
                    📋 Chấp nhận: JPG, PNG, GIF, WEBP | Tối đa: 5MB
                </div>
                
                <button type="submit">🚀 Upload Ảnh</button>
            </form>
        </div>
        
        <!-- Hiển thị ảnh đã upload -->
        <c:if test="${not empty sessionScope.imageUrl}">
            <div class="image-preview">
                <h3>🖼️ Ảnh đã upload:</h3>
                
                <div class="image-url">
                    <strong>URL:</strong> 
                    <a href="${sessionScope.imageUrl}" target="_blank">
                        ${sessionScope.imageUrl}
                    </a>
                </div>
                
                <img src="${sessionScope.imageUrl}" alt="Uploaded Image"/>
                
                <!-- Nút xóa ảnh (tùy chọn) -->
                <form action="${pageContext.request.contextPath}/delete" 
                      method="post" 
                      style="margin-top: 15px;"
                      onsubmit="return confirm('Bạn có chắc muốn xóa ảnh này?');">
                    <button type="submit" class="delete-btn">🗑️ Xóa Ảnh</button>
                </form>
            </div>
        </c:if>
        
    </body>
</html>