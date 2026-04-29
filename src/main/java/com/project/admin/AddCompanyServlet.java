package com.project.admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.project.util.DBConnection;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/addCompany")
public class AddCompanyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("company_name");
        String location = req.getParameter("location");

        try {
            Connection conn = DBConnection.getConnection();

            String sql = "INSERT INTO companies(name, location) VALUES(?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, location);

            ps.executeUpdate();

            resp.sendRedirect("jsp/admin_dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}