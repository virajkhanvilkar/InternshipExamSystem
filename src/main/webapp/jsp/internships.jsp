<%@ page import="java.sql.*" %>
<%@ page import="com.project.util.DBConnection" %>
<%@ page import="com.project.model.User" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Internships</title>

    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">

    <style>
    .top-bar {
        margin-bottom: 20px;
    }

    .top-bar a {
        background: #2c3e50;
        color: white;
        padding: 10px 15px;
        border-radius: 6px;
        text-decoration: none;
    }

    .top-bar a:hover {
        background: #1a252f;
    }

    h2 {
        margin-bottom: 20px;
    }

    .apply-btn {
        padding: 6px 12px;
        border-radius: 6px;
        border: none;
        background: #3498db;
        color: white;
        cursor: pointer;
    }

    .apply-btn:hover {
        background: #2980b9;
    }

    .applied-btn {
        padding: 6px 12px;
        border-radius: 6px;
        border: none;
        background: green;
        color: white;
    }
    </style>
</head>

<body>

<div class="container">

    <!-- 🔙 Back Button -->
    <div class="top-bar">
        <a href="<%=request.getContextPath()%>/jsp/dashboard.jsp">
            Back to Dashboard
        </a>
    </div>

    <h2>Available Internships</h2>

    <table>
        <tr>
            <th>Title</th>
            <th>Company</th>
            <th>Min CGPA</th>
            <th>Deadline</th>
            <th>Apply</th>
        </tr>

<%
    try {
        Connection conn = DBConnection.getConnection();

        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = user.getUserId();

        PreparedStatement ps = conn.prepareStatement("SELECT * FROM internships");
        ResultSet rs = ps.executeQuery();

        while(rs.next()) {
%>

        <tr>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("company") %></td>
            <td><%= rs.getDouble("min_cgpa") %></td>
            <td><%= rs.getDate("deadline") %></td>

            <td>
<%
    String checkSql = "SELECT * FROM applications WHERE user_id=? AND internship_id=?";
    PreparedStatement checkPs = conn.prepareStatement(checkSql);

    checkPs.setInt(1, userId);
    checkPs.setInt(2, rs.getInt("id"));

    ResultSet checkRs = checkPs.executeQuery();

    if (checkRs.next()) {
%>
        <!-- Already Applied -->
        <button class="applied-btn" disabled>Applied</button>

<%
    } else {
%>
        <!-- Apply -->
        <form action="<%=request.getContextPath()%>/apply" method="post">
            <input type="hidden" name="internship_id" value="<%= rs.getInt("id") %>">
            <button type="submit" class="apply-btn">Apply</button>
        </form>

<%
    }
%>
            </td>
        </tr>

<%
        }
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

    </table>

</div>

</body>
</html>