<%@ page import="java.sql.*" %>
<%@ page import="com.project.util.DBConnection" %>

<%
Connection conn = DBConnection.getConnection();
PreparedStatement ps = conn.prepareStatement("SELECT * FROM internships");
ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>Add Question</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">

<style>

/* PAGE */
body {
    font-family: 'Segoe UI', sans-serif;
    background: #eef2f7;
    margin: 0;
    padding: 30px;
}

/* CONTAINER */
.container-box {
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}

/* HEADER */
.top-bar {
    margin-bottom: 20px;
}

.top-bar a {
    background: #3498db;
    color: white;
    padding: 8px 14px;
    border-radius: 6px;
    text-decoration: none;
}

/* TITLE */
h2 {
    margin-bottom: 20px;
}

/* GRID FORM */
.form-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 15px;
    align-items: center;
}

/* FULL WIDTH */
.full {
    grid-column: span 4;
}

/* INPUT FIX */
.form-grid input,
.form-grid select,
.form-grid textarea {
    width: 100% !important;
    padding: 10px;
    border-radius: 6px;
    border: 1px solid #ccc;
}

/* TEXTAREA */
textarea {
    height: 80px;
}

/* BUTTON */
.submit-btn {
    background: #2ecc71;
    color: white;
    border: none;
    padding: 10px;
    border-radius: 6px;
    cursor: pointer;
}

.submit-btn:hover {
    background: #27ae60;
}

/* SUCCESS */
.success {
    color: green;
    margin-bottom: 10px;
}

</style>

<script>
function toggleType(){
    let type = document.getElementById("type").value;

    if(type === "MCQ"){
        document.getElementById("mcq").style.display = "block";
        document.getElementById("desc").style.display = "none";
    } else {
        document.getElementById("mcq").style.display = "none";
        document.getElementById("desc").style.display = "block";
    }
}

window.onload = toggleType;

// auto hide message
setTimeout(() => {
    let msg = document.getElementById("successMsg");
    if(msg) msg.style.display = "none";
}, 3000);
</script>

</head>

<body>

<div class="top-bar">
    <a href="<%=request.getContextPath()%>/jsp/admin_dashboard.jsp">
        Back to Dashboard
    </a>
</div>

<h2>Add Question</h2>

<%
if(request.getParameter("success") != null){
%>
    <div id="successMsg" class="success">
        Question Added Successfully!
    </div>
<%
}
%>

<div class="container-box">

<form action="<%=request.getContextPath()%>/addQuestion" method="post" enctype="multipart/form-data">

<div class="form-grid">

<!-- Internship -->
<select name="internship_id" required>
    <option value="">Select Internship</option>
    <% while(rs.next()){ %>
        <option value="<%=rs.getInt("id")%>">
            <%=rs.getString("title")%> - <%=rs.getString("company")%>
        </option>
    <% } %>
</select>

<!-- Paper -->
<input type="number" name="paper_no" placeholder="Paper No" min="1" required>

<!-- Type -->
<select name="type" id="type" onchange="toggleType()" required>
    <option value="MCQ">MCQ</option>
    <option value="DESC">Descriptive</option>
</select>

<!-- File -->
<input type="file" name="image">

<!-- Question -->
<textarea name="question" placeholder="Enter Question" class="full" required></textarea>

<!-- MCQ -->
<div id="mcq" class="full">
    <input type="text" name="option_a" placeholder="Option A">
    <input type="text" name="option_b" placeholder="Option B">
    <input type="text" name="option_c" placeholder="Option C">
    <input type="text" name="option_d" placeholder="Option D">

    <select name="correct_answer">
        <option value="">Correct Answer</option>
        <option value="A">A</option>
        <option value="B">B</option>
        <option value="C">C</option>
        <option value="D">D</option>
    </select>
</div>

<!-- DESC -->
<div id="desc" class="full" style="display:none;">
    <textarea name="correct_answer_desc" placeholder="Answer"></textarea>
</div>

<!-- BUTTON -->
<button type="submit" class="submit-btn full">Add Question</button>

</div>

</form>

</div>

</body>
</html>