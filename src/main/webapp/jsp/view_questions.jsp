<%@ page import="java.sql.*" %>
<%@ page import="com.project.util.DBConnection" %>

<%
Connection conn = DBConnection.getConnection();

// Get selected internship
String internshipId = request.getParameter("internship_id");

PreparedStatement ps;

// Query
if(internshipId != null && !internshipId.isEmpty()){
    ps = conn.prepareStatement(
        "SELECT q.*, i.title, i.company " +
        "FROM questions q " +
        "JOIN internships i ON q.internship_id = i.id " +
        "WHERE q.internship_id=?"
    );
    ps.setInt(1, Integer.parseInt(internshipId));
} else {
    ps = conn.prepareStatement(
        "SELECT q.*, i.title, i.company " +
        "FROM questions q " +
        "JOIN internships i ON q.internship_id = i.id"
    );
}

ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>Questions</title>

<style>
body {
    background: #eef2f7;
    font-family: Arial;
}

.container {
    width: 90%;
    margin: 30px auto;
    background: #fff;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

.dashboard-btn {
    display: inline-block;
    padding: 8px 14px;
    background: #2f3e4e;
    color: white;
    text-decoration: none;
    border-radius: 6px;
    margin-bottom: 15px;
}

h2 {
    margin-bottom: 20px;
}

.filter-box {
    margin-bottom: 20px;
}

select, button {
    padding: 8px;
    border-radius: 5px;
    border: 1px solid #ccc;
}

button {
    background: #3498db;
    color: white;
    border: none;
}

button:hover {
    background: #2980b9;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background: #2f3e4e;
    color: white;
    padding: 10px;
}

td {
    padding: 10px;
    border-bottom: 1px solid #ddd;
}

tr:hover {
    background: #f5f5f5;
}
</style>

</head>

<body>

<div class="container">

    <a href="<%=request.getContextPath()%>/jsp/admin_dashboard.jsp" class="dashboard-btn">
         Dashboard
    </a>

    <h2>Questions</h2>

    <!-- FILTER -->
    <form method="get" class="filter-box">
        <label>Select Internship:</label>

        <select name="internship_id">
            <option value="">-- All Internships --</option>

            <%
            PreparedStatement dropPs = conn.prepareStatement("SELECT id, title, company FROM internships");
            ResultSet dropRs = dropPs.executeQuery();

            while(dropRs.next()){
                int id = dropRs.getInt("id");
                String selected = (internshipId != null && internshipId.equals(String.valueOf(id))) ? "selected" : "";
            %>
                <option value="<%=id%>" <%=selected%>>
                    <%=dropRs.getString("title")%> - <%=dropRs.getString("company")%>
                </option>
            <%
            }
            dropRs.close();
            dropPs.close();
            %>
        </select>

        <button type="submit">Filter</button>
    </form>

    <!-- TABLE -->
    <table>
        <tr>
            <th>ID</th>
            <th>Question</th>
            <th>A</th>
            <th>B</th>
            <th>C</th>
            <th>D</th>
            <th>Answer</th>
            <th>Paper No</th>
            <th>Internship</th>
        </tr>

        <%
        while(rs.next()){
        %>
        <tr>
            <td><%=rs.getInt("id")%></td>
            <td><%=rs.getString("question")%></td>
            <td><%=rs.getString("option_a")%></td>
            <td><%=rs.getString("option_b")%></td>
            <td><%=rs.getString("option_c")%></td>
            <td><%=rs.getString("option_d")%></td>
            <td><%=rs.getString("correct_answer")%></td>
            <td><%=rs.getInt("paper_no")%></td>
            <td>
                <%=rs.getString("title")%> - <%=rs.getString("company")%>
            </td>
        </tr>
        <%
        }
        %>

    </table>

</div>

</body>
</html>