
<%@ page import="java.sql.*" %>
<%
request.setCharacterEncoding("UTF-8");

String password = System.getenv("DB_PASSWORD");
String roll = request.getParameter("roll_number");

if (password == null || roll == null || roll.trim().isEmpty()) {
    response.sendError(400, "Invalid request");
    return;
}

try {
    Class.forName("org.postgresql.Driver");

    String sql = "DELETE FROM students WHERE roll_number = ?";

    try (Connection con = DriverManager.getConnection(
        "jdbc:postgresql://127.0.0.1:5432/student_db",
        "postgres", password
    );
    PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, roll.trim());

        int result = ps.executeUpdate();

        if (result == 0) {
            response.sendError(404, "Student not found");
            return;
        }
    }

    response.sendRedirect("students.jsp?deleted=1");

} catch (Exception e) {
    application.log("Delete error", e);
    response.sendError(500, "Student deletion failed");
}
%>
