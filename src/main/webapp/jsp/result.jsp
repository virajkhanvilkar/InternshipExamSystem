<%@ page import="java.sql.*, com.project.util.DBConnection, com.project.model.User" %>

<%
User user = (User) session.getAttribute("user");

Connection conn = DBConnection.getConnection();

PreparedStatement ps = conn.prepareStatement(
    "SELECT * FROM results WHERE user_id=? ORDER BY id DESC LIMIT 1"
);
ps.setInt(1, user.getUserId());

ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>Result</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
</head>

<body>

<div class="center-box">

<h2> Exam Result</h2>

<%
if(rs.next()) {
    String status = rs.getString("result_status");
%>

<p><b>Score:</b> <%= rs.getInt("score") %> / <%= rs.getInt("total") %></p>

<p>
    <b>Status:</b> 
    <span class="<%= "PASS".equalsIgnoreCase(status) ? "selected" : "rejected" %>">
        <%= status %>
    </span>
</p>

<%
}
%>

<br>

<a href="<%=request.getContextPath()%>/jsp/dashboard.jsp" class="btn">
    Back to Dashboard
</a>

</div>

</body>
</html>