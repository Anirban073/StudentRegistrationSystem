
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%!
String esc(String s) {
    if(s==null) return "";
    return s.replace("&","&amp;").replace("<","&lt;")
    .replace(">","&gt;").replace("\"","&quot;")
    .replace("'","&#39;");
}
%>
<%
String password=System.getenv("DB_PASSWORD");
String search=request.getParameter("search");
if(search==null) search="";
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Records</title>
<link rel="stylesheet" href="css/style.css">

<style>
.table-wrap{
    overflow-x:auto;
    background:white;
    padding:20px;
    border-radius:10px;
}

table{
    border-collapse:collapse;
    width:100%;
    min-width:1000px;
}

th,td{
    padding:12px;
    border:1px solid #ddd;
    text-align:left;
}

th{
    background:#2563eb;
    color:white;
}

tr:nth-child(even){
    background:#f1f5f9;
}

.search{
    display:flex;
    gap:10px;
    margin:20px 0;
}

.search input{
    flex:1;
}

.search button{
    background:#2563eb;
    color:white;
    border:0;
    padding:12px;
    cursor:pointer;
    border-radius:5px;
}

.success{
    background:#dcfce7;
    color:#166534;
    padding:15px;
    margin-bottom:15px;
    border-radius:6px;
}

.edit-btn{
    background:#2563eb;
    color:white;
    padding:7px 12px;
    text-decoration:none;
    border-radius:5px;
}

.delete-btn{
    background:#dc2626;
    color:white;
    padding:7px 12px;
    border-radius:5px;
    border:0;
    cursor:pointer;
}

.action-buttons{
    display:flex;
    gap:8px;
    align-items:center;
}
</style>
</head>

<body>

<div class="container">

<header>
<h1>Student Records</h1>
<p>Student Management System</p>
</header>

<div class="nav">
<a href="index.jsp">Registration</a>
<a href="students.jsp" class="active">View Students</a>
</div>

<% if ("1".equals(request.getParameter("updated"))) { %>
<div class="success">
Student updated successfully!
</div>
<% } %>

<% if ("1".equals(request.getParameter("deleted"))) { %>
<div class="success">
Student deleted successfully!
</div>
<% } %>

<div class="form-card">
<h2>Search Student</h2>

<form class="search" method="get">

<input name="search"
placeholder="Search by roll or name"
value="<%=esc(search)%>">

<button type="submit">Search</button>

<a href="students.jsp">Show All</a>

</form>
</div>

<br>

<div class="table-wrap">

<h2>Registered Students</h2>

<br>

<table>

<tr>
<th>Roll</th>
<th>Name</th>
<th>DOB</th>
<th>Gender</th>
<th>Email</th>
<th>Mobile</th>
<th>Department</th>
<th>Semester</th>
<th>Address</th>
<th>Action</th>
</tr>

<%
try {

    if(password==null || password.isEmpty())
        throw new Exception("DB_PASSWORD not configured");

    Class.forName("org.postgresql.Driver");

    String sql="SELECT * FROM students";

    if(!search.trim().isEmpty())
        sql+=" WHERE roll_number ILIKE ? OR name ILIKE ?";

    sql+=" ORDER BY roll_number";

    try(Connection con=DriverManager.getConnection(
        "jdbc:postgresql://127.0.0.1:5432/student_db",
        "postgres",password
    );

    PreparedStatement ps=con.prepareStatement(sql)) {

        if(!search.trim().isEmpty()){
            ps.setString(1,"%"+search.trim()+"%");
            ps.setString(2,"%"+search.trim()+"%");
        }

        try(ResultSet rs=ps.executeQuery()){

            boolean found=false;

            while(rs.next()){

                found=true;

                String roll=rs.getString("roll_number");
%>

<tr>

<td><%=esc(roll)%></td>

<td><%=esc(rs.getString("name"))%></td>

<td><%=esc(rs.getString("dob"))%></td>

<td><%=esc(rs.getString("gender"))%></td>

<td><%=esc(rs.getString("email"))%></td>

<td><%=esc(rs.getString("mobile"))%></td>

<td><%=esc(rs.getString("department"))%></td>

<td><%=rs.getInt("semester")%></td>

<td><%=esc(rs.getString("address"))%></td>

<td>

<div class="action-buttons">

<a class="edit-btn"
href="edit.jsp?roll_number=<%=java.net.URLEncoder.encode(roll,"UTF-8")%>">
Edit
</a>

<form action="delete.jsp"
method="post"
onsubmit="return confirm('Are you sure you want to delete this student?');">

<input type="hidden"
name="roll_number"
value="<%=esc(roll)%>">

<button type="submit" class="delete-btn">
Delete
</button>

</form>

</div>

</td>

</tr>

<%
            }

            if(!found){
                out.println("<tr><td colspan='10'>No records found</td></tr>");
            }
        }
    }

}catch(Exception e){

    application.log("Database error",e);

    out.println("<tr><td colspan='10'>Database error. Check Tomcat logs.</td></tr>");

}
%>

</table>

</div>

</div>

</body>
</html>
