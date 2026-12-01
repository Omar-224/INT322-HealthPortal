<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
    VIEW: staff administrative portal (master patient queue).
    Protected by SecurityFilter (login) and RoleAuthorizationFilter (STAFF only).
--%>
<c:if test="${empty requestScope.loaded}">
    <c:redirect url="/AppointmentServlet"/>
</c:if>
<c:set var="user" value="${sessionScope.authenticatedUser}"/>

<%-- count the appointments per status for the summary boxes --%>
<c:set var="nPending" value="0"/>
<c:set var="nConfirmed" value="0"/>
<c:set var="nCompleted" value="0"/>
<c:forEach var="a" items="${appointments}">
    <c:choose>
        <c:when test="${a.status == 'PENDING'}"><c:set var="nPending" value="${nPending + 1}"/></c:when>
        <c:when test="${a.status == 'CONFIRMED'}"><c:set var="nConfirmed" value="${nConfirmed + 1}"/></c:when>
        <c:when test="${a.status == 'COMPLETED'}"><c:set var="nCompleted" value="${nCompleted + 1}"/></c:when>
    </c:choose>
</c:forEach>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Staff Portal - Patient Queue</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="topbar">
    <h1>Campus Health Center - Staff Portal</h1>
    <div class="who">
        <b><c:out value="${user.fullName}"/></b> (STAFF)
        <form action="${pageContext.request.contextPath}/LogoutServlet" method="POST">
            <button type="submit">Log out</button>
        </form>
    </div>
</div>

<div class="container">

    <c:if test="${not empty sessionScope.flashMessage}">
        <div class="alert alert-${sessionScope.flashType == 'success' ? 'success' : 'error'}">
            <c:out value="${sessionScope.flashMessage}"/>
        </div>
        <c:remove var="flashMessage" scope="session"/>
        <c:remove var="flashType" scope="session"/>
    </c:if>

    <div class="stats">
        <div class="stat badge-pending"><b><c:out value="${nPending}"/></b>Pending</div>
        <div class="stat badge-confirmed"><b><c:out value="${nConfirmed}"/></b>Confirmed</div>
        <div class="stat badge-completed"><b><c:out value="${nCompleted}"/></b>Completed</div>
    </div>

    <div class="card">
        <h2>Master Patient Queue</h2>

        <div class="toolbar">
            <input type="search" id="search" placeholder="Search patient, department or symptoms...">
            <button type="button" class="filter-btn active" data-status="ALL">All</button>
            <button type="button" class="filter-btn" data-status="PENDING">Pending</button>
            <button type="button" class="filter-btn" data-status="CONFIRMED">Confirmed</button>
            <button type="button" class="filter-btn" data-status="COMPLETED">Completed</button>
        </div>

        <table id="queue">
            <thead>
            <tr>
                <th>#</th>
                <th>Patient</th>
                <th>Department</th>
                <th>Date &amp; time</th>
                <th>Symptoms</th>
                <th>Status</th>
                <th>Update status</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="app" items="${appointments}">
                <tr data-status="<c:out value='${app.status}'/>">
                    <td><c:out value="${app.appointmentId}"/></td>
                    <td>
                        <c:out value="${app.patientFullName}"/><br>
                        <span class="hint"><c:out value="${app.patientUsername}"/></span>
                    </td>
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
                    <td>
                        <form class="inline-form" method="POST"
                              action="${pageContext.request.contextPath}/AppointmentServlet">
                            <input type="hidden" name="action" value="updateStatus">
                            <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
                            <input type="hidden" name="appointmentId" value="<c:out value='${app.appointmentId}'/>">
                            <select name="status">
                                <option value="PENDING"   ${app.status == 'PENDING'   ? 'selected' : ''}>PENDING</option>
                                <option value="CONFIRMED" ${app.status == 'CONFIRMED' ? 'selected' : ''}>CONFIRMED</option>
                                <option value="COMPLETED" ${app.status == 'COMPLETED' ? 'selected' : ''}>COMPLETED</option>
                            </select>
                            <button type="submit" class="btn btn-small">Save</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty appointments}">
                <tr><td colspan="7" class="empty">The queue is empty.</td></tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<script>
    // Client-side filtering of the queue (no page reload)
    (function () {
        var rows = document.querySelectorAll('#queue tbody tr[data-status]');
        var search = document.getElementById('search');
        var buttons = document.querySelectorAll('.filter-btn');
        var current = 'ALL';

        function apply() {
            var q = search.value.toLowerCase();
            rows.forEach(function (row) {
                var okStatus = current === 'ALL' || row.getAttribute('data-status') === current;
                var okText = row.textContent.toLowerCase().indexOf(q) !== -1;
                row.style.display = (okStatus && okText) ? '' : 'none';
            });
        }
        buttons.forEach(function (b) {
            b.addEventListener('click', function () {
                buttons.forEach(function (x) { x.classList.remove('active'); });
                b.classList.add('active');
                current = b.getAttribute('data-status');
                apply();
            });
        });
        search.addEventListener('input', apply);
    })();
</script>
</body>
</html>
