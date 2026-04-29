package com.project.admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.project.util.DBConnection;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/updateCgpa")
public class UpdateCgpaServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            int userId = Integer.parseInt(req.getParameter("user_id"));
            double cgpa = Double.parseDouble(req.getParameter("cgpa"));

            Connection conn = DBConnection.getConnection();

            String sql = "UPDATE users SET cgpa=? WHERE user_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setDouble(1, cgpa);
            ps.setInt(2, userId);

            int rows = ps.executeUpdate();

            ps.close();
            conn.close();

            // ✅ Redirect with message
            if(rows > 0){
                resp.sendRedirect("jsp/update_cgpa.jsp?success=1");
            } else {
                resp.sendRedirect("jsp/update_cgpa.jsp?error=1");
            }

        } catch(Exception e){
            e.printStackTrace();
            resp.sendRedirect("jsp/update_cgpa.jsp?error=1");
        }
    }
}