<%@ page import="com.project.model.User" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.project.util.DBConnection" %>

<%
User user = (User) session.getAttribute("user");

if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}


Connection conn = DBConnection.getConnection();

// ✅ Get selected internships with title
PreparedStatement ps = conn.prepareStatement(
    "SELECT i.id, i.title FROM applications a " +
    "JOIN internships i ON a.internship_id = i.id " +
    "WHERE a.user_id=? AND a.status='SELECTED'"
);
ps.setInt(1, user.getUserId());

ResultSet rs = ps.executeQuery();

boolean found = false;
%>

<!DOCTYPE html>
<html>
<head>
<title>Dashboard</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
<style>
body {
    font-family: Arial;
    background: linear-gradient(to right, #667eea, #764ba2);
}

.container {
    width: 70%;
    margin: 50px auto;
    background: white;
    padding: 30px;
    border-radius: 10px;
    text-align: center;
}

.exam-card {
    background: #f9f9f9;
    padding: 20px;
    margin: 20px 0;
    border-radius: 10px;
    box-shadow: 0px 2px 8px rgba(0,0,0,0.1);
}

.paper-block {
    margin-top: 15px;
}

.btn {
    display: inline-block;
    padding: 10px 15px;
    margin: 8px 5px;
    color: white;
    border-radius: 5px;
    text-decoration: none;
    transition: 0.2s;
}

.btn:hover {
    opacity: 0.9;
    transform: scale(1.05);
}

.green { background: #28a745; }
.purple { background: #6f42c1; }
.orange { background: #fd7e14; }

.pass { color: green; font-weight: bold; }
.fail { color: red; font-weight: bold; }

hr {
    margin: 15px 0;
}
</style>

</head>
<body>

<div class="container">

<h2>Welcome, <%= user.getName() %></h2>
<h3>Your Available Exams</h3>
<div class="nav-bar">
    <a href="<%=request.getContextPath()%>/jsp/internships.jsp" class="nav-btn">View Internships</a>
    <a href="<%=request.getContextPath()%>/jsp/my_applications.jsp" class="nav-btn">My Applications</a>
    <a href="<%=request.getContextPath()%>/logout" class="nav-btn logout">Logout</a>
</div>
<%
while (rs.next()) {
    found = true;

    int internshipId = rs.getInt("id");
    String internshipTitle = rs.getString("title");

    // ✅ FIXED QUERY (IMPORTANT)
   PreparedStatement paperPs = conn.prepareStatement(
    "SELECT DISTINCT q.paper_no " +
    "FROM questions q " +
    "JOIN applications a ON q.internship_id = a.internship_id " +
    "WHERE a.user_id=? " +
    "AND a.status='SELECTED' " +
    "AND q.internship_id=? " +
    "AND q.paper_no = a.allowed_papers"
);

paperPs.setInt(1, user.getUserId());
paperPs.setInt(2, internshipId);

ResultSet paperRs = paperPs.executeQuery();%>

<div class="exam-card">

<p><b>Internship:</b> <%= internshipTitle %></p>

<%
boolean hasPaper = false;

while(paperRs.next()){
    hasPaper = true;

    int paperNo = paperRs.getInt("paper_no");

    // ✅ Check attempt + score
    PreparedStatement checkPs = conn.prepareStatement(
        "SELECT score, total, result_status FROM results " +
        "WHERE user_id=? AND internship_id=? AND paper_no=?"
    );
    checkPs.setInt(1, user.getUserId());
    checkPs.setInt(2, internshipId);
    checkPs.setInt(3, paperNo);

    ResultSet checkRs = checkPs.executeQuery();

    boolean attempted = false;
    String status = "";
    int score = 0;
    int total = 0;

    if(checkRs.next()){
        attempted = true;
        status = checkRs.getString("result_status");
        score = checkRs.getInt("score");
        total = checkRs.getInt("total");
    }
%>

<div class="paper-block">

<b>Paper <%=paperNo%></b><br>

<%
if(attempted){
%>

<a class="btn purple"
href="<%=request.getContextPath()%>/jsp/result.jsp?internship_id=<%=internshipId%>&paper_no=<%=paperNo%>">
    View Result
</a>

<span class="<%= status.equals("PASS") ? "pass" : "fail" %>">
    <%=status%>
</span>

<p>Score: <%=score%> / <%=total%></p>

<%
}else{
%>

<a class="btn green"
href="<%=request.getContextPath()%>/startExam?internship_id=<%=internshipId%>&paper_no=<%=paperNo%>">
    Start Paper <%=paperNo%>
</a>

<%
}
%>

</div>
<hr>

<%
checkRs.close();
checkPs.close();
}

if(!hasPaper){
%>

<button class="btn orange" disabled>No Papers Available</button>

<%
}

paperRs.close();
paperPs.close();
%>

</div>

<%
}

if(!found){
%>

<div class="exam-card">
    <p>No Exams Available</p>
</div>

<%
}

rs.close();
ps.close();
conn.close();
%>

</div>

</body>
</html>