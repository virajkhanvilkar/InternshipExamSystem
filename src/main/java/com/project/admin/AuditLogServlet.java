package com.project.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.project.model.User;
import com.project.util.DBConnection;

@WebServlet("/logActivity")
public class AuditLogServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) {

        try {
            HttpSession session = req.getSession(false);
            User user = (User) session.getAttribute("user");

            if (user == null) return;

            String event = req.getParameter("event");
            String count = req.getParameter("count");

            String ip = req.getRemoteAddr();

            Connection conn = DBConnection.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO audit_logs(user_id, event_type, event_count, ip_address) VALUES(?,?,?,?)"
            );

            ps.setInt(1, user.getUserId());
            ps.setString(2, event);
            ps.setInt(3, Integer.parseInt(count));
            ps.setString(4, ip);

            ps.executeUpdate();

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}