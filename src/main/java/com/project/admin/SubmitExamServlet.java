
package com.project.admin;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.project.util.DBConnection;
import com.project.model.User;

@WebServlet("/submitExam")
public class SubmitExamServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            User user = (User) req.getSession().getAttribute("user");

            int userId = user.getUserId();
            int internshipId = Integer.parseInt(req.getParameter("internship_id"));
            int paperNo = Integer.parseInt(req.getParameter("paper_no"));

            Connection conn = DBConnection.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                "SELECT * FROM questions WHERE internship_id=? AND paper_no=?"
            );

            ps.setInt(1, internshipId);
            ps.setInt(2, paperNo);

            ResultSet rs = ps.executeQuery();

            int score = 0;
            int total = 0;

            while(rs.next()){
                total++;

                int qId = rs.getInt("id");
                String correct = rs.getString("correct_answer");

                String userAnswer = req.getParameter("q" + qId);

                if(userAnswer != null && userAnswer.equalsIgnoreCase(correct)){
                    score++;
                }
            }

            String status = (score >= total / 2) ? "PASS" : "FAIL";

            PreparedStatement insert = conn.prepareStatement(
                "INSERT INTO results(user_id, internship_id, paper_no, score, total, result_status) VALUES(?,?,?,?,?,?)"
            );

            insert.setInt(1, userId);
            insert.setInt(2, internshipId);
            insert.setInt(3, paperNo);
            insert.setInt(4, score);
            insert.setInt(5, total);
            insert.setString(6, status);

            insert.executeUpdate();

            resp.sendRedirect(req.getContextPath() + "/jsp/result.jsp?internship_id=" + internshipId + "&paper_no=" + paperNo);

        } catch(Exception e){
            e.printStackTrace();
            resp.getWriter().println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
    }
}