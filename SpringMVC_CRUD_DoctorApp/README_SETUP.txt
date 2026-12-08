SPRING MVC + MAVEN + MYSQL CRUD PROJECT
========================================

Project: SpringMVC_CRUD_DoctorApp
Application context path after deployment: /DoctorApp
Technology: Java 17, Spring MVC 6.2.8, Spring JDBC, JSP, JSTL, MySQL, Bootstrap 5
Server target: Apache Tomcat 10.1.x (Jakarta Servlet 6.0)

CRUD features
-------------
1. Create: Add a doctor.
2. Read: Display all doctors.
3. Update: Edit an existing doctor.
4. Delete: Delete a doctor after confirmation.

A. DATABASE SETUP
-----------------
1. Open MySQL Workbench or MySQL command line.
2. Open and execute: database/doctor_db.sql
3. This creates database doctor_db and table doctors.

B. SET YOUR MYSQL PASSWORD
--------------------------
Open:
src/main/webapp/WEB-INF/doc-servlet.xml

Find:
<property name="password" value="YOUR_MYSQL_PASSWORD"/>

Replace YOUR_MYSQL_PASSWORD with your actual MySQL root password.
If your MySQL root account has no password, use value="".

C. IMPORT INTO ECLIPSE
----------------------
1. Extract this ZIP file.
2. Open Eclipse.
3. Select File -> Import -> Maven -> Existing Maven Projects.
4. Browse to the extracted SpringMVC_CRUD_DoctorApp folder.
5. Select the project and click Finish.
6. Right-click project -> Maven -> Update Project -> check Force Update -> OK.
7. Wait for Maven dependencies to download.
8. Confirm Java compiler is set to 17:
   Project -> Properties -> Java Compiler -> 17.
9. Confirm Project Facets: Dynamic Web Module 6.0 and Java 17 if Eclipse shows facets.
   If facets are unavailable, install/use Eclipse Enterprise Java and Web Developer tools.

D. CONFIGURE TOMCAT
-------------------
1. Use Apache Tomcat 10.1.x. Do not use Tomcat 9 for this Jakarta-based project.
2. In Eclipse Servers view, add your Tomcat 10.1 server.
3. Add SpringMVC_CRUD_DoctorApp to the server.
4. Start the server.

E. OPEN THE APPLICATION
-----------------------
http://localhost:8080/DoctorApp/doctors

F. TEST CRUD
------------
1. Click Add Doctor and save a new record.
2. Confirm it appears in the doctors table.
3. Click Edit, change a field, and save.
4. Click Delete to remove a record.

G. COMMON ERRORS
----------------
1. ClassNotFoundException: com.mysql.cj.jdbc.Driver
   - Confirm mysql-connector-j dependency is present in pom.xml.
   - Right-click project -> Maven -> Update Project.
   - Check Maven Dependencies appears under the project.
   - Clean and republish the application.

2. Access denied for user 'root'
   - Recheck username/password in doc-servlet.xml.
   - Test the same credentials in MySQL Workbench.

3. Unknown database 'doctor_db'
   - Execute database/doctor_db.sql.

4. HTTP 404
   - Confirm Tomcat is started and context path is /DoctorApp.
   - Open /DoctorApp/doctors, not only /.

5. HTTP 500 during servlet startup
   - Check Eclipse Console for the first Caused by line.
   - Verify Maven dependencies downloaded and the MySQL settings are correct.

IMPORTANT
---------
This is a traditional Spring MVC XML configuration project (not Spring Boot).
It uses Spring JDBC JdbcTemplate and plain JSP views.
The database password is intentionally a placeholder and must be configured locally.
