package com.project.admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.project.util.DBConnection;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/updateStatus")
public class UpdateApplicationStatusServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int appId = Integer.parseInt(req.getParameter("app_id"));
        String status = req.getParameter("status");

        Integer allowedPapers = null;

        // ✅ Only required for SELECT
        if ("SELECTED".equals(status)) {
            String paperParam = req.getParameter("allowed_papers");

            if (paperParam == null || paperParam.isEmpty()) {
                resp.getWriter().println("❌ Please select a paper before selecting student.");
                return;
            }

            allowedPapers = Integer.parseInt(paperParam);
        }

        try {
            Connection conn = DBConnection.getConnection();

            String sql = "UPDATE applications SET status=?, allowed_papers=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, status);

            if (allowedPapers != null) {
                ps.setInt(2, allowedPapers);
            } else {
                ps.setNull(2, java.sql.Types.INTEGER);
            }

            ps.setInt(3, appId);

            ps.executeUpdate();

            resp.sendRedirect("jsp/view_applications.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}