<%@ page import="java.sql.*" %>
<%@ page import="com.project.util.DBConnection" %>
<%@ page import="com.project.model.User" %>

<%
User user = (User) session.getAttribute("user");

// 🔐 Only ADMIN
if (user == null || !"ADMIN".equals(user.getRole())) {
    response.sendRedirect("login.jsp");
    return;
}

Connection conn = DBConnection.getConnection();
PreparedStatement ps = conn.prepareStatement(
    "SELECT user_id, name, email, cgpa FROM users WHERE role='STUDENT'"
);
ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>Update CGPA</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
<style>
body { font-family: Arial; background:#f4f4f4; }

.container {
    width:80%;
    margin:30px auto;
    background:white;
    padding:20px;
    border-radius:10px;
}

table { width:100%; border-collapse: collapse; }

th, td {
    padding:10px;
    border:1px solid #ddd;
    text-align:center;
}

th { background:#333; color:white; }

input { width:80px; padding:5px; }

button {
    padding:5px 10px;
    background:blue;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
}

.success { color:green; font-weight:bold; }
.error { color:red; font-weight:bold; }
</style>

</head>
<body>

<div class="container">

<h2>Update Student CGPA</h2>

<!-- ✅ SUCCESS / ERROR MESSAGE -->
<%
String success = request.getParameter("success");
String error = request.getParameter("error");
%>

<% if(success != null){ %>
    <p class="success"> CGPA Updated Successfully!</p>
<% } %>

<% if(error != null){ %>
    <p class="error"> Failed to update CGPA!</p>
<% } %>

<table>
<tr>
    <th>Name</th>
    <th>Email</th>
    <th>CGPA</th>
    <th>Update</th>
</tr>

<%
while(rs.next()){
%>
<tr>
    <td><%=rs.getString("name")%></td>
    <td><%=rs.getString("email")%></td>

    <!-- ✅ FORM PER ROW -->
    <td>
        <form action="<%=request.getContextPath()%>/updateCgpa" method="post" style="display:flex; gap:5px; justify-content:center;">

            <input type="hidden" name="user_id" value="<%=rs.getInt("user_id")%>">

            <input type="number" step="0.01" name="cgpa"
                   value="<%= rs.getObject("cgpa") == null ? "" : rs.getObject("cgpa") %>"
                   required>

            <button type="submit">Update</button>

        </form>
    </td>

    <td>Done</td>
</tr>
<%
}
rs.close();
ps.close();
conn.close();
%>

</table>

<br>
<a href="admin_dashboard.jsp"> Back</a>

</div>

</body>
</html>