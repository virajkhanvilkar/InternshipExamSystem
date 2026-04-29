package com.project.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.project.util.DBConnection;

@WebServlet("/updateInternship")
public class UpdateInternshipServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        String title = req.getParameter("title");
        String company = req.getParameter("company");
        double minCgpa = Double.parseDouble(req.getParameter("min_cgpa"));
        String deadline = req.getParameter("deadline");

        try {
            Connection conn = DBConnection.getConnection();

            String sql = "UPDATE internships SET title=?, company=?, min_cgpa=?, deadline=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, title);
            ps.setString(2, company);
            ps.setDouble(3, minCgpa);
            ps.setString(4, deadline);
            ps.setInt(5, id);

            ps.executeUpdate();

            resp.sendRedirect("jsp/admin_dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}