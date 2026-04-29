<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
<style>
    body {
        font-family: Arial;
        background-color: #f4f4f4;
        text-align: center;
    }
    .container {
        width: 350px;
        margin: 100px auto;
        padding: 20px;
        background: white;
        border-radius: 10px;
        box-shadow: 0px 0px 10px gray;
    }
    input {
        width: 90%;
        padding: 10px;
        margin: 10px 0;
    }
    button {
        padding: 10px 20px;
        background: blue;
        color: white;
        border: none;
        cursor: pointer;
    }
</style>

</head>
<body>

<div class="container">
    <h2>Register</h2>

   <form action="<%=request.getContextPath()%>/register" method="post">
    <input type="text" name="name" placeholder="Enter Name" required><br>
    <input type="email" name="email" placeholder="Enter Email" required><br>
    <input type="password" name="password" placeholder="Enter Password" required><br>

    <!-- NEW FIELD -->
    <input type="number" step="0.01" name="cgpa" placeholder="Enter CGPA" required><br>
    
    <button type="submit">Register</button>
</form>
    <br>
    <a href="login.jsp">Already have account? Login</a>
</div>

</body>
</html>