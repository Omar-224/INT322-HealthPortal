<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%-- Generic error page: no stack trace or SQL details are shown to the user --%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Something went wrong</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="login-box">
    <h2>Something went wrong</h2>
    <p>The page could not be displayed. Please try again later.</p>
    <p><a href="${pageContext.request.contextPath}/login.jsp">Back to the start page</a></p>
</div>
</body>
</html>
