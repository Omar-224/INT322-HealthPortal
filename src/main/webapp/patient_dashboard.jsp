<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
    VIEW: patient dashboard.
    The data is prepared by AppointmentServlet (controller). If this JSP is opened
    directly, it sends the browser to the controller first.
    Session state: ${sessionScope.authenticatedUser} = session.getAttribute("authenticatedUser").
--%>
<c:if test="${empty requestScope.loaded}">
    <c:redirect url="/AppointmentServlet"/>
</c:if>
<c:set var="user" value="${sessionScope.authenticatedUser}"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Health Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="topbar">
    <h1>Campus Health Center - Patient Dashboard</h1>
    <div class="who">
        Welcome, <b><c:out value="${user.fullName}"/></b>
        (<c:out value="${user.username}"/>)
        <form action="${pageContext.request.contextPath}/LogoutServlet" method="POST">
            <button type="submit">Log out</button>
        </form>
    </div>
</div>

<div class="container">

    <%-- one-time flash message from the controller --%>
    <c:if test="${not empty sessionScope.flashMessage}">
        <div class="alert alert-${sessionScope.flashType == 'success' ? 'success' : 'error'}">
            <c:out value="${sessionScope.flashMessage}"/>
        </div>
        <c:remove var="flashMessage" scope="session"/>
        <c:remove var="flashType" scope="session"/>
    </c:if>

    <!-- ===== Book a new appointment ===== -->
    <div class="card">
        <h2>Book a Medical Appointment</h2>
        <form action="${pageContext.request.contextPath}/AppointmentServlet" method="POST" id="bookForm">
            <input type="hidden" name="action" value="create">
            <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">

            <div class="grid-2">
                <div>
                    <label for="department">Department</label>
                    <select id="department" name="department" required>
                        <option value="">-- choose --</option>
                        <c:forEach var="d" items="${departments}">
                            <option value="<c:out value='${d}'/>"><c:out value="${d}"/></option>
                        </c:forEach>
                    </select>
                </div>
                <div>
                    <label for="appointmentDate">Date and time</label>
                    <input type="datetime-local" id="appointmentDate" name="appointmentDate" required>
                    <div class="hint">Within the next 90 days.</div>
                </div>
            </div>

            <label for="symptoms">Symptoms / reason for visit</label>
            <textarea id="symptoms" name="symptoms" maxlength="500" minlength="3" required></textarea>
            <div class="hint"><span id="charCount">0</span> / 500 characters</div>

            <button type="submit" class="btn">Book appointment</button>
        </form>
    </div>

    <!-- ===== Consultation history ===== -->
    <div class="card">
        <h2>My Consultation History</h2>
        <table>
            <thead>
            <tr>
                <th>#</th>
                <th>Department</th>
                <th>Date &amp; time</th>
                <th>Symptoms</th>
                <th>Status</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="app" items="${appointments}">
                <tr>
                    <td><c:out value="${app.appointmentId}"/></td>
                    <td><c:out value="${app.departmentLabel}"/></td>
                    <td><c:out value="${app.formattedDate}"/></td>
                    <td><c:out value="${app.symptoms}"/></td>
                    <td>
                        <c:choose>
                            <c:when test="${app.status == 'PENDING'}">
                                <span class="badge badge-pending">PENDING</span>
                            </c:when>
                            <c:when test="${app.status == 'CONFIRMED'}">
                                <span class="badge badge-confirmed">CONFIRMED</span>
                            </c:when>
                            <c:when test="${app.status == 'COMPLETED'}">
                                <span class="badge badge-completed">COMPLETED</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge"><c:out value="${app.status}"/></span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty appointments}">
                <tr><td colspan="5" class="empty">You have no appointments yet.</td></tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<script>
    // Interactive helpers (client side only - the server validates again)
    (function () {
        var dateInput = document.getElementById('appointmentDate');
        function pad(n) { return (n < 10 ? '0' : '') + n; }
        function toLocal(d) {
            return d.getFullYear() + '-' + pad(d.getMonth() + 1) + '-' + pad(d.getDate())
                 + 'T' + pad(d.getHours()) + ':' + pad(d.getMinutes());
        }
        var now = new Date();
        var max = new Date(now.getTime() + 90 * 24 * 60 * 60 * 1000);
        dateInput.min = toLocal(now);
        dateInput.max = toLocal(max);

        var symptoms = document.getElementById('symptoms');
        var counter = document.getElementById('charCount');
        symptoms.addEventListener('input', function () {
            counter.textContent = symptoms.value.length;
        });
    })();
</script>
</body>
</html>
