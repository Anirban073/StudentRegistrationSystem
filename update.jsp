
<%@ page import="java.sql.*" %>
<%
request.setCharacterEncoding("UTF-8");

String password = System.getenv("DB_PASSWORD");

String roll = request.getParameter("roll_number");
String name = request.getParameter("name");
String dob = request.getParameter("dob");
String gender = request.getParameter("gender");
String email = request.getParameter("email");
String mobile = request.getParameter("mobile");
String department = request.getParameter("department");
String semester = request.getParameter("semester");
String address = request.getParameter("address");

if (password == null || roll == null || name == null ||
    dob == null || gender == null || email == null ||
    mobile == null || department == null ||
    semester == null || address == null) {
    response.sendError(400, "Invalid input");
    return;
}

String sql = "UPDATE students SET name=?, dob=?, gender=?, " +
             "email=?, mobile=?, department=?, semester=?, " +
             "address=? WHERE roll_number=?";

try {
    Class.forName("org.postgresql.Driver");

    try (Connection con = DriverManager.getConnection(
        "jdbc:postgresql://127.0.0.1:5432/student_db",
        "postgres", password
    );
    PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, name.trim());
        ps.setDate(2, java.sql.Date.valueOf(dob));
        ps.setString(3, gender);
        ps.setString(4, email.trim());
        ps.setString(5, mobile.trim());
        ps.setString(6, department.trim());
        ps.setInt(7, Integer.parseInt(semester));
        ps.setString(8, address.trim());
        ps.setString(9, roll);

        int result = ps.executeUpdate();

        if (result == 0) {
            response.sendError(404, "Student not found");
            return;
        }
    }

    response.sendRedirect("students.jsp?updated=1");

} catch (Exception e) {
    application.log("Update error", e);
    response.sendError(500, "Student update failed");
}
%>