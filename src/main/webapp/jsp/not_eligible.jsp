<!DOCTYPE html>
<html>
<head>
<title>Not Eligible</title>

<style>
body {
    font-family: Arial;
    text-align: center;
    background: #f4f4f4;
}
.box {
    margin: 100px auto;
    width: 400px;
    padding: 30px;
    background: white;
    border-radius: 10px;
    box-shadow: 0px 0px 10px gray;
}
</style>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
</head>
<body>

<div class="box">
    <h2 style="color:red;">❌ Not Eligible for Exam</h2>
    <p>You must be SELECTED by admin to take the exam.</p>

    <a href="dashboard.jsp">Go Back</a>
</div>

</body>
</html>