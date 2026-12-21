
<%@ page import="java.sql.*" %>
<%
String password = System.getenv("DB_PASSWORD");
String roll = request.getParameter("roll_number");

if (password == null || roll == null) {
    response.sendError(400, "Invalid request");
    return;
}

try {
    Class.forName("org.postgresql.Driver");

    try (Connection con = DriverManager.getConnection(
        "jdbc:postgresql://127.0.0.1:5432/student_db",
        "postgres", password
    );
    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM students WHERE roll_number = ?"
    )) {
        ps.setString(1, roll);

        try (ResultSet rs = ps.executeQuery()) {
            if (!rs.next()) {
                response.sendError(404, "Student not found");
                return;
            }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Student</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <header>
        <h1>Edit Student Details</h1>
    </header>

    <div class="form-card">
        <form action="update.jsp" method="post">
            <input type="hidden" name="roll_number"
                   value="<%= rs.getString("roll_number") %>">

            <p>Full Name</p>
            <input name="name" required
                   value="<%= rs.getString("name") %>">

            <p>Date of Birth</p>
            <input type="date" name="dob" required
                   value="<%= rs.getDate("dob") %>">

            <p>Gender</p>
            <select name="gender" required>
                <option value="Male" <%= "Male".equals(rs.getString("gender")) ? "selected" : "" %>>Male</option>
                <option value="Female" <%= "Female".equals(rs.getString("gender")) ? "selected" : "" %>>Female</option>
                <option value="Other" <%= "Other".equals(rs.getString("gender")) ? "selected" : "" %>>Other</option>
            </select>

            <p>Email</p>
            <input type="email" name="email" required
                   value="<%= rs.getString("email") %>">

            <p>Mobile</p>
            <input name="mobile" required
                   value="<%= rs.getString("mobile") %>">

            <p>Department</p>
            <input name="department" required
                   value="<%= rs.getString("department") %>">

            <p>Semester</p>
            <input type="number" name="semester"
                   min="1" max="8" required
                   value="<%= rs.getInt("semester") %>">

            <p>Address</p>
            <textarea name="address" required><%= rs.getString("address") %></textarea>

            <button class="submit-btn" type="submit">
                Update Student
            </button>
        </form>
    </div>
</div>
</body>
</html>
<%
        }
    }
} catch (Exception e) {
    application.log("Edit error", e);
    response.sendError(500, "Could not load student");
}
%>
