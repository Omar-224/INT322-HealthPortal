<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>403 - Access Denied</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="login-box">
    <h2>403 - Access Denied</h2>
    <p>You do not have permission to open this page. The staff portal is only available to
       medical staff accounts.</p>
    <p><a href="${pageContext.request.contextPath}/AppointmentServlet">Back to my dashboard</a></p>
</div>
</body>
</html>
