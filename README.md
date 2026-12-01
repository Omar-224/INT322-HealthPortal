# Student Health & Medical Services Portal (INT322 – Group Assignment 2)

Java web application (Servlets + JSP/JSTL + JDBC + MySQL) using the MVC and DAO patterns,
with authentication / role-authorization filters, CSRF tokens, XSS escaping and salted SHA-256 password hashing.

## Requirements
- JDK 17 or later, Apache Tomcat 10.1 or 11 (jakarta.servlet), MySQL 8
- Libraries in `WEB-INF/lib` (Maven adds them automatically): `mysql-connector-j`, `jstl-1.2.jar`

## Run
1. In MySQL run `sql/schema.sql` and then `sql/data.sql`.
2. Set the database login (defaults: the health_app account created by schema.sql):
   `HEALTH_DB_USER`, `HEALTH_DB_PASS` (and optionally `HEALTH_DB_URL`) as environment variables,
   or edit `DBConnection.java`.
3. Build `mvn package` and copy `target/HealthPortal.war` to Tomcat's `webapps/`,
   or import the folder into Eclipse / IntelliJ as a Maven project and run it on Tomcat 10/11.
4. Open `http://localhost:8080/HealthPortal/`

## Test accounts
| Username | Password | Role |
|---|---|---|
| raheem, rahman, yaser, sara | Patient@123 | PATIENT |
| dr.fatima, nurse.omar | Staff@123 | STAFF |

To create a new hash: `java com.ajman.health.util.PasswordUtil MyNewPassword`

## Structure
```
src/main/java/com/ajman/health/
  model/       User, Appointment
  dao/         DBConnection, UserDAO, AppointmentDAO
  controller/  LoginServlet, LogoutServlet, AppointmentServlet
  filter/      SecurityFilter, RoleAuthorizationFilter
  util/        PasswordUtil, InputValidator, CsrfUtil
src/main/webapp/
  login.jsp, patient_dashboard.jsp, staff_portal.jsp, error403.jsp, error.jsp
  css/style.css, WEB-INF/web.xml
sql/schema.sql, sql/data.sql
```

