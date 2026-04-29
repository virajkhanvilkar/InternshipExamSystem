//package com.project.admin;
//
//import java.io.IOException;
//import java.sql.Connection;
//import java.sql.PreparedStatement;
//import java.sql.ResultSet;
//
//import com.project.model.User;
//import com.project.util.DBConnection;
//
//import jakarta.servlet.*;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.*;
//
//@WebServlet("/startExam")
//public class StartExamServlet extends HttpServlet {
//
//protected void doGet(HttpServletRequest req, HttpServletResponse resp)
//        throws ServletException, IOException {
//
//    try {
//        HttpSession session = req.getSession();
//        User user = (User) session.getAttribute("user");
//
//        if (user == null) {
//            resp.sendRedirect("jsp/login.jsp");
//            return;
//        }
//
//        int internshipId = Integer.parseInt(req.getParameter("internship_id"));
//        int paperNo = Integer.parseInt(req.getParameter("paper_no"));
//
//        Connection conn = DBConnection.getConnection();
//
//        // Eligibility check
//        PreparedStatement ps = conn.prepareStatement(
//            "SELECT * FROM applications WHERE user_id=? AND internship_id=? AND status='SELECTED'"
//        );
//
//        ps.setInt(1, user.getUserId());
//        ps.setInt(2, internshipId);
//
//        ResultSet rs = ps.executeQuery();
//
//        if (!rs.next()) {
//            resp.sendRedirect("jsp/not_eligible.jsp");
//            return;
//        }
//
//        // Store session
//        session.setAttribute("internship_id", internshipId);
//        session.setAttribute("paper_no", paperNo);
//
//        resp.sendRedirect("jsp/exam.jsp?internship_id=" + internshipId + "&paper_no=" + paperNo);
//
//    } catch(Exception e){
//        e.printStackTrace();
//    }
//}
//}

package com.project.admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.project.model.User;
import com.project.util.DBConnection;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/startExam")
public class StartExamServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Connection conn = null;

        try {
            HttpSession session = req.getSession();
            User user = (User) session.getAttribute("user");

            // 🔐 Login check
            if (user == null) {
                resp.sendRedirect("jsp/login.jsp");
                return;
            }

            int userId = user.getUserId();
            int internshipId = Integer.parseInt(req.getParameter("internship_id"));
            int paperNo = Integer.parseInt(req.getParameter("paper_no"));

            conn = DBConnection.getConnection();

            // ✅ 1. Eligibility Check
            PreparedStatement ps = conn.prepareStatement(
                "SELECT 1 FROM applications WHERE user_id=? AND internship_id=? AND status='SELECTED'"
            );
            ps.setInt(1, userId);
            ps.setInt(2, internshipId);

            ResultSet rs = ps.executeQuery();

            if (!rs.next()) {
                resp.sendRedirect("jsp/not_eligible.jsp");
                return;
            }

            // ✅ 2. Prevent Re-Attempt (IMPORTANT)
            PreparedStatement checkResult = conn.prepareStatement(
                "SELECT 1 FROM results WHERE user_id=? AND internship_id=? AND paper_no=?"
            );
            checkResult.setInt(1, userId);
            checkResult.setInt(2, internshipId);
            checkResult.setInt(3, paperNo);

            ResultSet rsResult = checkResult.executeQuery();

            if (rsResult.next()) {
                // Already attempted
                resp.sendRedirect("jsp/already_attempted.jsp");
                return;
            }

            // ✅ 3. Check Resume (Saved Answers Exist?)
            PreparedStatement checkResume = conn.prepareStatement(
                "SELECT COUNT(*) FROM student_answers sa " +
                "JOIN questions q ON sa.question_id = q.id " +
                "WHERE sa.user_id=? AND q.internship_id=? AND q.paper_no=?"
            );

            checkResume.setInt(1, userId);
            checkResume.setInt(2, internshipId);
            checkResume.setInt(3, paperNo);

            ResultSet rsResume = checkResume.executeQuery();

            boolean isResume = false;
            if (rsResume.next() && rsResume.getInt(1) > 0) {
                isResume = true;
            }

            // ✅ 4. Store Session
            session.setAttribute("internship_id", internshipId);
            session.setAttribute("paper_no", paperNo);

            // ✅ 5. Redirect with Resume Flag
            if (isResume) {
                resp.sendRedirect("jsp/exam.jsp?internship_id=" + internshipId +
                                  "&paper_no=" + paperNo + "&resume=true");
            } else {
                resp.sendRedirect("jsp/exam.jsp?internship_id=" + internshipId +
                                  "&paper_no=" + paperNo);
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        } finally {
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
}