package com.project.filter;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.project.model.User;
import com.project.util.DBConnection;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;

@WebFilter("/*")
public class SessionValidationFilter implements Filter {

    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        String path = request.getRequestURI();
        String context = request.getContextPath();

        // ✅ Allow login + static resources
        if (path.equals(context + "/jsp/login.jsp") ||
            path.equals(context + "/login") ||
            path.equals(context + "/logout") ||
            path.contains("/css/") ||
            path.contains("/js/") ||
            path.contains("/images/")) {

            chain.doFilter(req, res);
            return;
        }

        HttpSession session = request.getSession(false);

        // 🔐 Session check
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(context + "/jsp/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        Connection conn = null;

        try {
            conn = DBConnection.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                "SELECT active_session_id, login_ip FROM users WHERE user_id=?"
            );
            ps.setInt(1, user.getUserId());

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String dbSession = rs.getString("active_session_id");
                String dbIp = rs.getString("login_ip");

                String currentSession = session.getId();
                String currentIp = request.getRemoteAddr();

                // 🚫 Security check
                if (!currentSession.equals(dbSession) || !currentIp.equals(dbIp)) {
                    session.invalidate();
                    response.sendRedirect(context + "/jsp/login.jsp?error=security");
                    return;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }

        chain.doFilter(req, res);
    }
}