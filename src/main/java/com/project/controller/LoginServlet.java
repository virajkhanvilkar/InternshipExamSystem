package com.project.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.project.dao.UserDAO;
import com.project.model.User;
import com.project.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.login(email, password);

        if (user != null) {

            Connection conn = null;

            try {
                conn = DBConnection.getConnection();

                HttpSession session = req.getSession();
                String newSessionId = session.getId();
                String ip = req.getRemoteAddr();

                // ✅ FORCE LOGIN (overwrite old session)
                PreparedStatement update = conn.prepareStatement(
                    "UPDATE users SET active_session_id=?, login_ip=? WHERE user_id=?"
                );

                update.setString(1, newSessionId);
                update.setString(2, ip);
                update.setInt(3, user.getUserId());

                update.executeUpdate();

                // ✅ Session setup
                session.setAttribute("user", user);
                session.setMaxInactiveInterval(30 * 60);

                // ✅ Redirect
                if ("ADMIN".equals(user.getRole())) {
                    resp.sendRedirect("jsp/admin_dashboard.jsp");
                } else {
                    resp.sendRedirect("jsp/dashboard.jsp");
                }

            } catch (Exception e) {
                e.printStackTrace();
                resp.getWriter().println("<h3>Error: " + e.getMessage() + "</h3>");
            } finally {
                try { if (conn != null) conn.close(); } catch (Exception ignored) {}
            }

        } else {
            resp.getWriter().println("<h3 style='color:red;'>Invalid Email or Password</h3>");
        }
    }
}