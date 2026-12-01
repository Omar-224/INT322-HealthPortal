<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- Already logged in? go straight to the dashboard --%>
<c:if test="${not empty sessionScope.authenticatedUser}">
    <c:redirect url="/AppointmentServlet"/>
</c:if>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Campus Health Center</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="login-box">
    <h2>Campus Health Center</h2>
    <p class="hint">Ajman University - Student Health &amp; Medical Services Portal</p>

    <c:if test="${not empty error}">
        <div class="alert alert-error"><c:out value="${error}"/></div>
    </c:if>
    <c:if test="${param.logout == '1'}">
        <div class="alert alert-success">You have been logged out.</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/LoginServlet" method="POST" autocomplete="off">
        <label for="username">Username</label>
        <input type="text" id="username" name="username" maxlength="30" required
               pattern="[A-Za-z0-9._]{3,30}" value="<c:out value='${lastUsername}'/>">

        <label for="password">Password</label>
        <input type="password" id="password" name="password" maxlength="100" required>

        <button type="submit" class="btn">Log in</button>
    </form>
</div>
</body>
</html>
