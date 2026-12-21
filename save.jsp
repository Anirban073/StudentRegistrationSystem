<%@ page import="java.sql.*" %>
<%
request.setCharacterEncoding("UTF-8");

String roll = request.getParameter("roll_number");
String name = request.getParameter("name");
String dob = request.getParameter("dob");
String gender = request.getParameter("gender");
String email = request.getParameter("email");
String mobile = request.getParameter("mobile");
String department = request.getParameter("department");
String semester = request.getParameter("semester");
String address = request.getParameter("address");

if (roll == null || name == null || dob == null ||
gender == null || email == null || mobile == null ||
department == null || semester == null || address == null) {
    response.sendError(400, "All fields are required.");
    return;
}

String password = System.getenv("DB_PASSWORD");

if (password == null || password.isEmpty()) {
    throw new ServletException("DB_PASSWORD not configured.");
}

String sql = "INSERT INTO students VALUES (?,?,?,?,?,?,?,?,?)";

try {
    Class.forName("org.postgresql.Driver");

    try (Connection con = DriverManager.getConnection(
        "jdbc:postgresql://127.0.0.1:5432/student_db",
        "postgres", password
    );
    PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, roll.trim());
        ps.setString(2, name.trim());
        ps.setDate(3, java.sql.Date.valueOf(dob));
        ps.setString(4, gender);
        ps.setString(5, email.trim());
        ps.setString(6, mobile.trim());
        ps.setString(7, department);
        ps.setInt(8, Integer.parseInt(semester));
        ps.setString(9, address.trim());

        ps.executeUpdate();
    }

    response.sendRedirect("students.jsp?success=1");

} catch (Exception e) {
    application.log("Registration error", e);
    response.sendError(500, "Registration failed. Check Tomcat logs.");
}
%>
