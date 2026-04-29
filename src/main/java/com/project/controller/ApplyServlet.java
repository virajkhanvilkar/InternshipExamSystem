package com.project.controller;

import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;

import com.project.model.User;
import com.project.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

//@WebServlet("/apply")
//public class ApplyServlet extends HttpServlet {
//
//    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//
//        try {
//            HttpSession session = req.getSession();
//            User user = (User) session.getAttribute("user");
//
//            // 🔐 Check login
//            if (user == null) {
//                resp.sendRedirect("jsp/login.jsp");
//                return;
//            }
//
//            int userId = user.getUserId();
//            int internshipId = Integer.parseInt(req.getParameter("internship_id"));
//
//            Connection conn = DBConnection.getConnection();
//
//            // ❌ 1. Check duplicate
//            String checkSql = "SELECT * FROM applications WHERE user_id=? AND internship_id=?";
//            PreparedStatement checkPs = conn.prepareStatement(checkSql);
//            checkPs.setInt(1, userId);
//            checkPs.setInt(2, internshipId);
//
//            ResultSet rs = checkPs.executeQuery();
//
//            if (rs.next()) {
//                resp.getWriter().println("Already applied!");
//                return;
//            }
//
//            // ❌ 2. Check deadline
//            String deadlineSql = "SELECT deadline FROM internships WHERE id=?";
//            PreparedStatement dps = conn.prepareStatement(deadlineSql);
//            dps.setInt(1, internshipId);
//
//            ResultSet drs = dps.executeQuery();
//
//            if (drs.next()) {
//                Date deadline = drs.getDate("deadline");
//
//                if (deadline.toLocalDate().isBefore(LocalDate.now())) {
//                    resp.getWriter().println("Deadline passed!");
//                    return;
//                }
//            }
//
//            // ❌ 3. Check CGPA (NEW 🔥)
//            String cgpaSql = "SELECT u.cgpa, i.min_cgpa FROM users u, internships i WHERE u.user_id=? AND i.id=?";
//            PreparedStatement cps = conn.prepareStatement(cgpaSql);
//
//            cps.setInt(1, userId);
//            cps.setInt(2, internshipId);
//
//            ResultSet crs = cps.executeQuery();
//
//            if (crs.next()) {
//                double userCgpa = crs.getDouble("cgpa");
//                double minCgpa = crs.getDouble("min_cgpa");
//
//                if (userCgpa < minCgpa) {
//                    resp.getWriter().println("Not eligible (CGPA low)");
//                    return;
//                }
//            }
//
//            // ✅ 4. Apply
//            String insertSql = "INSERT INTO applications(user_id, internship_id) VALUES(?,?)";
//            PreparedStatement ps = conn.prepareStatement(insertSql);
//
//            ps.setInt(1, userId);
//            ps.setInt(2, internshipId);
//
//            ps.executeUpdate();
//
//            resp.sendRedirect("jsp/my_applications.jsp");
//
//        } catch (Exception e) {
//            e.printStackTrace();
//            resp.getWriter().println("Error: " + e.getMessage());
//        }
//    }
//}

@WebServlet("/apply")
public class ApplyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Connection conn = null;

        try {
            HttpSession session = req.getSession();
            User user = (User) session.getAttribute("user");

            int userId = user.getUserId();
            int internshipId = Integer.parseInt(req.getParameter("internship_id"));

            conn = DBConnection.getConnection();

            // 🔥 START TRANSACTION
            conn.setAutoCommit(false);

            // ❌ 1. Check duplicate
            String checkSql = "SELECT * FROM applications WHERE user_id=? AND internship_id=?";
            PreparedStatement checkPs = conn.prepareStatement(checkSql);
            checkPs.setInt(1, userId);
            checkPs.setInt(2, internshipId);

            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                resp.getWriter().println("Already applied!");
                return;
            }

            // ❌ 2. Check deadline
            String deadlineSql = "SELECT deadline FROM internships WHERE id=?";
            PreparedStatement dps = conn.prepareStatement(deadlineSql);
            dps.setInt(1, internshipId);

            ResultSet drs = dps.executeQuery();

            if (drs.next()) {
                Date deadline = drs.getDate("deadline");

                if (deadline.toLocalDate().isBefore(LocalDate.now())) {
                    resp.getWriter().println("Deadline passed!");
                    return;
                }
            }

            // ❌ 3. Check CGPA
            String cgpaSql = "SELECT u.cgpa, i.min_cgpa FROM users u, internships i WHERE u.user_id=? AND i.id=?";
            PreparedStatement cps = conn.prepareStatement(cgpaSql);

            cps.setInt(1, userId);
            cps.setInt(2, internshipId);

            ResultSet crs = cps.executeQuery();

            if (crs.next()) {
                double userCgpa = crs.getDouble("cgpa");
                double minCgpa = crs.getDouble("min_cgpa");

                if (userCgpa < minCgpa) {
                    resp.getWriter().println("Not eligible (CGPA low)");
                    return;
                }
            }

            // ✅ 4. INSERT INTO applications
            String insertSql = "INSERT INTO applications(user_id, internship_id) VALUES(?,?)";
            PreparedStatement ps = conn.prepareStatement(insertSql);

            ps.setInt(1, userId);
            ps.setInt(2, internshipId);
            ps.executeUpdate();

            // ✅ 5. INSERT INTO application_logs
            String logSql = "INSERT INTO application_logs(user_id, internship_id, action) VALUES(?,?,?)";
            PreparedStatement lps = conn.prepareStatement(logSql);

            lps.setInt(1, userId);
            lps.setInt(2, internshipId);
            lps.setString(3, "APPLIED");

            lps.executeUpdate();

            // ✅ COMMIT BOTH
            conn.commit();

            //resp.getWriter().println("Application Successful!");
            
            resp.sendRedirect("jsp/apply_success.jsp");
        } catch (Exception e) {
            try {
                if (conn != null) {
                    conn.rollback(); // ❌ undo everything
                }
            } catch (Exception ex) {
                ex.printStackTrace();
            }

            e.printStackTrace();
            resp.getWriter().println("Transaction Failed!");
        }
    }
}