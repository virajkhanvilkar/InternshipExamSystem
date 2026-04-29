<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="com.project.util.DBConnection" %>
<%@ page import="com.project.model.User" %>

<%
User user = (User) session.getAttribute("user");

if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}

int internshipId = Integer.parseInt(request.getParameter("internship_id"));
int paperNo = Integer.parseInt(request.getParameter("paper_no"));

Connection conn = DBConnection.getConnection();

// 🔥 Load Questions
PreparedStatement ps = conn.prepareStatement(
    "SELECT * FROM questions WHERE internship_id=? AND paper_no=?"
);
ps.setInt(1, internshipId);
ps.setInt(2, paperNo);
ResultSet rs = ps.executeQuery();

// 🔥 Load Saved Answers (RESUME FEATURE)
Map<Integer, String> savedAnswers = new HashMap<>();

PreparedStatement ps2 = conn.prepareStatement(
    "SELECT question_id, answer FROM student_answers WHERE user_id=?"
);
ps2.setInt(1, user.getUserId());
ResultSet rs2 = ps2.executeQuery();

while(rs2.next()){
    savedAnswers.put(rs2.getInt("question_id"), rs2.getString("answer"));
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Exam</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
<style>
body { font-family: Arial; background: #f4f4f4; }
.container { width: 70%; margin: auto; background: white; padding: 20px; }
.question-box { margin-bottom: 20px; padding: 15px; border: 1px solid #ddd; }
</style>

<!-- 🔥 TIMER + AUTO SAVE -->
<script>
let timeLeft = 60 * 1; // 30 minutes

setInterval(function () {
    let m = Math.floor(timeLeft / 60);
    let s = timeLeft % 60;

    document.getElementById("timer").innerHTML = m + ":" + (s<10?"0":"") + s;
    timeLeft--;

    if (timeLeft < 0) {
        alert("Time Up! Auto Submitting...");
        document.forms[0].submit();
    }
}, 1000);

// 🔥 AUTO SAVE
function saveAnswer(qId, value) {
    fetch('<%=request.getContextPath()%>/saveAnswer', {
        method: 'POST',
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: 'question_id=' + qId + '&answer=' + value
    });
}





</script>
<script>

//TAB SWITCH DETECTION
let tabSwitchCount = 0;

document.addEventListener("visibilitychange", function () {
    if (document.hidden) {
        tabSwitchCount++;

        // Send log to backend
        fetch('<%=request.getContextPath()%>/logActivity', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: 'event=TAB_SWITCH&count=' + tabSwitchCount
        });

        alert("Warning: Tab switch detected!");
    }
});
</script>
</head>

<body>
<div class="container">

<h2>Exam - Paper <%=paperNo%></h2>

<%
String resume = request.getParameter("resume");
if("true".equals(resume)){
%>
    <div style="padding:10px; background:#d4edda; color:#155724; border-radius:5px; margin-bottom:15px;">
        Resuming your exam...
    </div>
<%
}
%>

<h3>Time Left: <span id="timer"></span></h3>

<form action="<%=request.getContextPath()%>/submitExam" method="post">

<input type="hidden" name="internship_id" value="<%=internshipId%>">
<input type="hidden" name="paper_no" value="<%=paperNo%>">
<%
int qNo = 1;

while(rs.next()){
    int id = rs.getInt("id");
    String saved = savedAnswers.get(id);
%>

<div class="question-box">
    <p><b>Q<%=qNo%>:</b> <%=rs.getString("question")%></p>

<%
if("MCQ".equalsIgnoreCase(rs.getString("type"))){
%>

<input type="radio" name="q<%=id%>" value="A"
onclick="saveAnswer(<%=id%>, 'A')"
<%= "A".equals(saved) ? "checked" : "" %>> <%=rs.getString("option_a")%><br>

<input type="radio" name="q<%=id%>" value="B"
onclick="saveAnswer(<%=id%>, 'B')"
<%= "B".equals(saved) ? "checked" : "" %>> <%=rs.getString("option_b")%><br>

<input type="radio" name="q<%=id%>" value="C"
onclick="saveAnswer(<%=id%>, 'C')"
<%= "C".equals(saved) ? "checked" : "" %>> <%=rs.getString("option_c")%><br>

<input type="radio" name="q<%=id%>" value="D"
onclick="saveAnswer(<%=id%>, 'D')"
<%= "D".equals(saved) ? "checked" : "" %>> <%=rs.getString("option_d")%><br>

<%
} else {
%>

<textarea name="q<%=id%>" onblur="saveAnswer(<%=id%>, this.value)">
<%= saved != null ? saved : "" %>
</textarea>

<%
}
%>

</div>

<%
qNo++;
}
%>

<button type="submit">Submit Exam</button>

</form>
</div>
</body>
</html>

<%
conn.close();
%>