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

@WebServlet("/updateCompany")
public class UpdateCompanyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        String name = req.getParameter("company_name");
        String location = req.getParameter("location");

        try {
            Connection conn = DBConnection.getConnection();

            String sql = "UPDATE companies SET name=?, location=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, location);
            ps.setInt(3, id);

            ps.executeUpdate();

            resp.sendRedirect("jsp/admin_dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}