<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Company</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">

<style>

/* CENTER PAGE */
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

/* FORM */
.form-box {
    display: flex;
    flex-direction: column;
}

/* INPUTS */
.form-box input {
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

    <h2>Add Company</h2>

    <form action="<%=request.getContextPath()%>/addCompany" method="post" class="form-box">

        <input type="text" name="company_name" placeholder="Company Name" required>

        <input type="text" name="location" placeholder="Location" required>

        <button type="submit">Add Company</button>

    </form>

    <a href="admin_dashboard.jsp" class="back-btn">Back</a>

</div>

</body>
</html>