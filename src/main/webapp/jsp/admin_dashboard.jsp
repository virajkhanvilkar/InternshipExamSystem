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
<title>Admin Dashboard</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">

<style>

/* ===== BODY ===== */
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: #eef2f7;
}

/* ===== HEADER ===== */
.header {
    background: #2c3e50;
    color: white;
    text-align: center;
    padding: 20px;
}

/* ===== GRID CONTAINER ===== */
.dashboard-container {
    width: 90%;
    max-width: 1000px;
    margin: 40px auto;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 25px;
}

/* ===== CARD ===== */
.card {
    background: white;
    padding: 25px;
    border-radius: 12px;
    text-align: center;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    transition: 0.3s;
}

.card:hover {
    transform: translateY(-5px);
}

/* TITLE */
.card h3 {
    margin-bottom: 15px;
    color: #2c3e50;
}

/* BUTTON */
.btn {
    display: inline-block;
    padding: 10px 15px;
    color: white;
    text-decoration: none;
    border-radius: 6px;
    transition: 0.3s;
}

.btn:hover {
    opacity: 0.9;
}

/* COLORS */
.company { background:#3498db; }
.internship { background:#2ecc71; }
.application { background:#f39c12; }
.exam { background:#9b59b6; }
.result { background:#e67e22; }
.question { background:#1abc9c; }
.cgpa { background:#34495e; }
.logout { background:#e74c3c; }

</style>

</head>

<body>

<!-- HEADER -->
<div class="header">
    <h2>Admin Dashboard</h2>
    <p>Welcome, <%= user.getName() %></p>
</div>

<!-- DASHBOARD GRID -->
<div class="dashboard-container">

    <div class="card">
        <h3>Company Management</h3>
        <a class="btn company" href="add_company.jsp">Add Company</a>
    </div>

    <div class="card">
        <h3>Internship Management</h3>
        <a class="btn internship" href="add_internship.jsp">Add Internship</a>
    </div>

    <div class="card">
        <h3>Applications</h3>
        <a class="btn application" href="view_applications.jsp">View Applications</a>
    </div>

    <div class="card">
        <h3>Exam Management</h3>
        <a class="btn exam" href="add_question.jsp">Add Questions</a>
    </div>

    <div class="card">
        <h3>Student Results</h3>
        <a class="btn result" href="view_results.jsp">View Results</a>
    </div>

    <div class="card">
        <h3>View Questions</h3>
        <a class="btn question" href="view_questions.jsp">View Questions</a>
    </div>

    <div class="card">
        <h3>Student CGPA</h3>
        <a class="btn cgpa" href="update_cgpa.jsp">Update CGPA</a>
    </div>

    <div class="card">
        <h3>Session</h3>
        <a class="btn logout" href="<%=request.getContextPath()%>/logout">Logout</a>
    </div>

</div>

</body>
</html>