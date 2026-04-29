package com.project.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.project.model.User;
import com.project.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session != null) {
            User user = (User) session.getAttribute("user");

            if (user != null) {
                Connection conn = null;
                try {
                    conn = DBConnection.getConnection();

                    System.out.println("Logout user ID: " + user.getUserId());

                    // ✅ CLEAR SESSION + IP
                    PreparedStatement ps = conn.prepareStatement(
                        "UPDATE users SET active_session_id=NULL, login_ip=NULL WHERE user_id=?"
                    );
                    ps.setInt(1, user.getUserId());
                    ps.executeUpdate();

                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    try { if (conn != null) conn.close(); } catch (Exception ignored) {}
                }
            }

            session.invalidate(); // destroy session
        }

        resp.sendRedirect("jsp/login.jsp?logout=success");
    }
}