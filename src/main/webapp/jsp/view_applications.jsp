	<%@ page import="java.sql.*" %>
	<%@ page import="com.project.util.DBConnection" %>
	<%@ page import="com.project.model.User" %>
	
	<%
	    User user = (User) session.getAttribute("user");
	
	    if (user == null || !"ADMIN".equals(user.getRole())) {
	        response.sendRedirect("login.jsp");
	        return;
	    }
	%>
	
	<!DOCTYPE html>
	<html>
	<head>
	<meta charset="UTF-8">
	<title>View Applications</title>
	<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
	<style>
	    body { font-family: Arial; background-color: #f4f4f4; }
	
	    .container {
	        width: 90%;
	        margin: 30px auto;
	        background: white;
	        padding: 20px;
	        border-radius: 10px;
	        box-shadow: 0px 0px 10px gray;
	    }
	
	    table { width: 100%; border-collapse: collapse; }
	
	    th, td {
	        padding: 10px;
	        border: 1px solid #ddd;
	        text-align: center;
	    }
	
	    th { background-color: #333; color: white; }
	
	    button {
	        padding: 5px 10px;
	        margin: 2px;
	        border: none;
	        cursor: pointer;
	        border-radius: 5px;
	    }
	
	    .reject { background: red; color: white; }
	    .select { background: blue; color: white; }
	
	    .pending { color: orange; font-weight: bold; }
	    .rejected { color: red; font-weight: bold; }
	    .selected { color: blue; font-weight: bold; }
	
	    a {
	        display: inline-block;
	        margin-top: 20px;
	        padding: 8px 15px;
	        background: black;
	        color: white;
	        text-decoration: none;
	        border-radius: 5px;
	    }
	</style>
	
	<script>
	function disableDropdown(btn){
	    if(btn.value === "REJECTED"){
	        btn.form.allowed_papers.disabled = true;
	    }
	}
	</script>
	
	</head>
	<body>
	
	<div class="container">
	<br>
	<a href="admin_dashboard.jsp">Back</a>
	
	<h2>All Applications</h2>
	
	<table>
	<tr>
	    <th>Name</th>
	    <th>Email</th>
	    <th>Internship</th>
	    <th>Company</th>
	    <th>Date</th>
	    <th>Status</th>
	    <th>Action</th>
	</tr>
	
	<%
	try {
	    Connection conn = DBConnection.getConnection();
	
	    String sql = "SELECT a.id, a.internship_id, u.name, u.email, i.title, i.company, a.applied_date, a.status " +
	             "FROM applications a " +
	             "JOIN users u ON a.user_id = u.user_id " +
	             "JOIN internships i ON a.internship_id = i.id " +
	             "ORDER BY a.applied_date DESC";
	
	    PreparedStatement ps = conn.prepareStatement(sql);
	    ResultSet rs = ps.executeQuery();
	
	    while(rs.next()) {
	        String status = rs.getString("status");
	        int internshipId = rs.getInt("internship_id");
	%>
	
	<tr>
	<td><%= rs.getString("name") %></td>
	<td><%= rs.getString("email") %></td>
	<td><%= rs.getString("title") %></td>
	<td><%= rs.getString("company") %></td>
	<td><%= rs.getTimestamp("applied_date") %></td>
	
	<td class="<%= status.toLowerCase() %>"><%= status %></td>
	
	<td>
	<form action="<%=request.getContextPath()%>/updateStatus" method="post">
	<input type="hidden" name="app_id" value="<%= rs.getInt("id") %>">
	
	<%
	PreparedStatement paperStmt = conn.prepareStatement(
	    "SELECT DISTINCT paper_no FROM questions WHERE internship_id=? ORDER BY paper_no"
	);
	paperStmt.setInt(1, internshipId);
	ResultSet paperList = paperStmt.executeQuery();
	%>
	
	<select name="allowed_papers" style="width:140px;">
	<option value="">Select Paper</option>
	
	<%
	while(paperList.next()){
	    int p = paperList.getInt("paper_no");
	%>
	<option value="<%=p%>">Paper <%=p%></option>
	<%
	}
	%>
	</select>
	
	<%
	paperList.close();
	paperStmt.close();
	%>
	
	<br><br>
	
	<button class="select" name="status" value="SELECTED">Select</button>
	<button class="reject" name="status" value="REJECTED" onclick="disableDropdown(this)">Reject</button>
	
	</form>
	</td>
	</tr>
	
	<%
	}
	rs.close();
	ps.close();
	conn.close();
	
	} catch(Exception e) {
	    out.println("Error: " + e.getMessage());
	}
	%>
	
	</table>
	
		
	</div>
	
	</body>
	</html>