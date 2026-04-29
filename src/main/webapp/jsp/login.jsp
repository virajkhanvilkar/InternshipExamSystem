<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">

<style>
/* CENTER PAGE */
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #eef2f7;

    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

/* LOGIN BOX */
.center-box {
    width: 350px;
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

/* FORM FIX */
.form-box {
    display: flex;
    flex-direction: column;
}

/* INPUTS */
.form-box input,
.form-box select {
    width: 100%;
    padding: 10px;
    margin: 10px 0;
    border-radius: 6px;
    border: 1px solid #ccc;
}

/* BUTTON */
.form-box button {
    width: 100%;
    padding: 10px;
    background: #3498db;
    border: none;
    color: white;
    border-radius: 6px;
    cursor: pointer;
}

.form-box button:hover {
    background: #2980b9;
}

/* LINK */
.center-box a {
    display: inline-block;
    margin-top: 15px;
    color: #3498db;
    text-decoration: none;
}

.center-box a:hover {
    text-decoration: underline;
}
</style>

</head>

<body>

<div class="center-box">

    <h2>Login</h2>

    <form action="<%=request.getContextPath()%>/login" method="post" class="form-box">

        <input type="email" name="email" placeholder="Enter Email" required>

        <input type="password" name="password" placeholder="Enter Password" required>

        <select name="role" required>
            <option value="">Select Role</option>
            <option value="STUDENT">Student</option>
            <option value="ADMIN">Admin</option>
        </select>

        <button type="submit">Login</button>

    </form>

    <a href="<%=request.getContextPath()%>/jsp/register.jsp">
        Don't have an account? Register
    </a>

</div>

</body>
</html>