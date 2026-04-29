<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.project.util.DBConnection" %>

<!DOCTYPE html>

<html>
<head>
<title>Student Results</title>

<style>
/* ===== PAGE ===== */
body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #eef2f7;
    margin: 0;
    padding: 20px;
}

/* ===== CONTAINER ===== */
.container {
    max-width: 950px;
    margin: auto;
    background: #fff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}

/* ===== HEADER ===== */
h2 {
    margin-bottom: 20px;
    color: #333;
}

/* ===== DASHBOARD BUTTON ===== */
.top-bar {
    margin-bottom: 15px;
}

.top-bar a {
    background: #2c3e50;
    color: #fff;
    padding: 8px 14px;
    border-radius: 6px;
    text-decoration: none;
    font-size: 14px;
}

.top-bar a:hover {
    background: #1a252f;
}

/* ===== FILTER ===== */
form {
    display: flex;
    gap: 10px;
    align-items: center;
    margin-bottom: 20px;
}

select {
    padding: 8px;
    border-radius: 6px;
    border: 1px solid #ccc;
    width: 250px;
}

button {
    padding: 8px 14px;
    background: #3498db;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}

button:hover {
    background: #2980b9;
}

/* ===== TABLE ===== */
table {
    width: 100%;
    border-collapse: collapse;
    border-radius: 10px;
    overflow: hidden;
}

th {
    background: #2c3e50;
    color: white;
    padding: 12px;
    text-align: center;
}

td {
    padding: 10px;
    text-align: center;
    border-bottom: 1px solid #eee;
}

tr:hover {
    background: #f5f9ff;
}

/* ===== STATUS COLORS ===== */
.pass {
    color: #27ae60;
    font-weight: bold;
}

.fail {
    color: #e74c3c;
    font-weight: bold;
}
</style>

</head>

<body>

<div class="container">

<%
Connection conn = DBConnection.getConnection();
String internshipId = request.getParameter("internship_id");

// ===== RESULT QUERY =====
PreparedStatement ps;

if(internshipId != null && !internshipId.isEmpty()){
ps = conn.prepareStatement(
"SELECT r.*, u.name AS user_name, i.title AS internship_title " +
"FROM results r " +
"JOIN users u ON r.user_id = u.user_id " +
"JOIN internships i ON r.internship_id = i.id " +
"WHERE r.internship_id=?"
);
ps.setInt(1, Integer.parseInt(internshipId));
} else {
ps = conn.prepareStatement(
"SELECT r.*, u.name AS user_name, i.title AS internship_title " +
"FROM results r " +
"JOIN users u ON r.user_id = u.user_id " +
"JOIN internships i ON r.internship_id = i.id"
);
}

ResultSet rs = ps.executeQuery();
%>

<!-- 🔙 Dashboard -->

<div class="top-bar">
    <a href="<%=request.getContextPath()%>/jsp/admin_dashboard.jsp">
         Dashboard
    </a>
</div>

<h2> Student Results</h2>

<!-- 🔍 FILTER -->

<form method="get">

<select name="internship_id">
    <option value="">-- All Internships --</option>


<%
Connection conn2 = DBConnection.getConnection();
PreparedStatement ps2 = conn2.prepareStatement("SELECT id, title FROM internships");
ResultSet rs2 = ps2.executeQuery();

String selectedId = request.getParameter("internship_id");

while(rs2.next()){
    String id = String.valueOf(rs2.getInt("id"));
%>
    <option value="<%=id%>" <%= id.equals(selectedId) ? "selected" : "" %>>
        <%=rs2.getString("title")%>
    </option>
<%
}
%>

</select>

<button type="submit">Filter</button>

</form>

<!-- 📋 TABLE -->

<table>
<tr>
    <th>Student Name</th>
    <th>Internship</th>
    <th>Score</th>
    <th>Total</th>
    <th>Status</th>
</tr>

<%
while(rs.next()){
String status = rs.getString("result_status");
%>

<tr>
    <td><%=rs.getString("user_name")%></td>
    <td><%=rs.getString("internship_title")%></td>
    <td><%=rs.getInt("score")%></td>
    <td><%=rs.getInt("total")%></td>

```
<td class="<%= "PASS".equalsIgnoreCase(status) ? "pass" : "fail" %>">
    <%=status%>
</td>
```

</tr>

<%
}
%>

</table>

</div>

</body>
</html>
