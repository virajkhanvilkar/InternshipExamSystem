<%@ page import="java.sql.*" %>
<%@ page import="com.project.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Internship</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">

<style>

/* RESET PAGE CENTER */
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: #eef2f7;

    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

/* BOX */
.center-box {
    width: 400px;
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.15);
    text-align: center;
}

/* TITLE */
.center-box h2 {
    margin-bottom: 20px;
    color: #2c3e50;
}

/* FORM */
.form-box {
    display: flex;
    flex-direction: column;
}

/* 🔥 IMPORTANT FIX (override global CSS) */
.form-box input {
    width: 100% !important;
    display: block !important;
    padding: 12px;
    margin: 10px 0;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 14px;
}

/* BUTTON */
.form-box button {
    width: 100%;
    padding: 12px;
    background: #3498db;
    border: none;
    color: white;
    border-radius: 6px;
    cursor: pointer;
    font-size: 15px;
}

.form-box button:hover {
    background: #2980b9;
}

/* BACK BUTTON */
.back-btn {
    display: inline-block;
    margin-top: 15px;
    padding: 8px 12px;
    background: #34495e;
    color: white;
    border-radius: 6px;
    text-decoration: none;
}

.back-btn:hover {
    background: #2c3e50;
}

</style>

</head>

<body>

<div class="center-box">

    <h2>Add Internship</h2>

    <form action="<%=request.getContextPath()%>/addInternship" method="post" class="form-box">

        <input type="text" name="title" placeholder="Internship Title" required>

        <input type="text" name="company" placeholder="Company Name" required>

        <input type="number" step="0.1" name="min_cgpa" placeholder="Minimum CGPA" required>

        <input type="date" name="deadline" required>

        <button type="submit">Add Internship</button>

    </form>

    <a href="admin_dashboard.jsp" class="back-btn">Back</a>

</div>

</body>
</html>