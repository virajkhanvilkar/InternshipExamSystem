<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Application Success</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
<style>
    body {
        font-family: Arial;
        background-color: #f4f4f4;
        text-align: center;
    }
    .box {
        width: 400px;
        margin: 120px auto;
        padding: 30px;
        background: white;
        border-radius: 10px;
        box-shadow: 0px 0px 10px gray;
    }
    .success {
        color: green;
        font-size: 22px;
        font-weight: bold;
    }
    .btn {
        margin-top: 20px;
        padding: 10px 20px;
        background: blue;
        color: white;
        text-decoration: none;
        border-radius: 5px;
    }
</style>

<!-- ⏱ Auto Redirect after 3 sec -->
<meta http-equiv="refresh" content="3;URL=my_applications.jsp">

</head>
<body>

<div class="box">
    <p class="success">✅ Application Submitted Successfully!</p>
    <p>You will be redirected to My Applications...</p>

    <a href="my_applications.jsp" class="btn">Go Now</a>
</div>

</body>
</html>