<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>

<html>
    <head>
        <title>Sweet Bakery</title>

        <!-- CSS CHUNG (header, footer, reset...) -->
        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/assets/user/css/style.css">       
        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/assets/user/css/header.css">
        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/assets/user/css/footer.css">

        <!-- CSS RIÊNG TỪNG TRANG -->
        <c:if test="${not empty pageCss}">
            <link rel="stylesheet"
                  href="${pageContext.request.contextPath}/assets/user/css/${pageCss}">
        </c:if>

        <!-- Font Awesome -->
        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    </head>
    <body>
        <jsp:include page="/views/user/chatbot.jsp"/>
       <jsp:include page="/views/user/header.jsp"/>
        <main class="mid">
            
            <jsp:include page="/views/user/${body}"/>
        </main>

        <jsp:include page="/views/user/footer.jsp"/>

        <!-- JS -->
        <script src="${pageContext.request.contextPath}/assets/js/filter.js"></script>
    </body>
</html>
