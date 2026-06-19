<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>

    <head>
        <meta charset="UTF-8">  <!-- ← THÊM DÒNG NÀY -->
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>${pageTitle}</title>





        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/assets/admin/css/common.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/assets/admin/css/sidebar.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/assets/admin/css/header.css">


        <c:if test="${not empty pageCss}">
            <link rel="stylesheet"
                  href="${pageContext.request.contextPath}/assets/admin/css/${pageCss}">
        </c:if>

        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    </head>

    <body>
        <div>
            <jsp:include page="/views/admin/sidebar.jsp"/>
            <div class="admin-main">


                <jsp:include page="/views/admin/header.jsp"/>

                <main class="admin-content" >
                    <jsp:include page="/views/admin/${body}"/>
                </main>

            </div> 

           
        </div>


    </body>
</html>
