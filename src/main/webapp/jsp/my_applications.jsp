<%@ page import="java.sql.*" %>
<%@ page import="com.project.util.DBConnection" %>
<%@ page import="com.project.model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = user.getUserId();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Applications</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
<style>
    body {
        font-family: Arial;
        background-color: #f4f4f4;
    }
    .container {
        width: 70%;
        margin: 50px auto;
        background: white;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0px 0px 10px gray;
    }
    table {
        width: 100%;
        border-collapse: collapse;
    }
    th, td {
        padding: 10px;
        border: 1px solid #ddd;
        text-align: center;
    }
    th {
        background-color: #333;
        color: white;
    }
    .pending {
        color: orange;
        font-weight: bold;
    }
    .approved {
        color: green;
        font-weight: bold;
    }
    .rejected {
        color: red;
        font-weight: bold;
    }
    a {
        text-decoration: none;
        padding: 8px 15px;
        background: blue;
        color: white;
        border-radius: 5px;
    }
</style>

</head>
<body>

<div class="container">

<h2>My Applications</h2>

<table>
<tr>
    <th>Internship</th>
    <th>Company</th>
    <th>Applied Date</th>
    <th>Status</th>
</tr>

<%
    try {
        Connection conn = DBConnection.getConnection();

        String sql = "SELECT i.title, i.company, a.applied_date, a.status " +
                     "FROM applications a " +
                     "JOIN internships i ON a.internship_id = i.id " +
                     "WHERE a.user_id = ?";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, userId);

        ResultSet rs = ps.executeQuery();

        while(rs.next()) {
            String status = rs.getString("status");
%>

<tr>
    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("company") %></td>
    <td><%= rs.getTimestamp("applied_date") %></td>

    <td class="<%= status.toLowerCase() %>">
        <%= status %>
    </td>
</tr>

<%
        }
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

</table>

<br><br>

<a href="dashboard.jsp">Back to Dashboard</a>

</div>

</body>
</html>