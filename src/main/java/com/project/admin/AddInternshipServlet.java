package com.project.admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.project.util.DBConnection;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/addInternship")
public class AddInternshipServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String title = req.getParameter("title");
        String company = req.getParameter("company");
        double minCgpa = Double.parseDouble(req.getParameter("min_cgpa"));
        String deadline = req.getParameter("deadline");

        try {
            Connection conn = DBConnection.getConnection();

            String sql = "INSERT INTO internships(title, company, min_cgpa, deadline) VALUES(?,?,?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, title);
            ps.setString(2, company);
            ps.setDouble(3, minCgpa);
            ps.setString(4, deadline);

            ps.executeUpdate();

            resp.sendRedirect("jsp/admin_dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}