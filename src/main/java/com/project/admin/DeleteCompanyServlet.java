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

		@WebServlet("/deleteCompany")
		public class DeleteCompanyServlet extends HttpServlet {

		    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
		            throws ServletException, IOException {

		        int id = Integer.parseInt(req.getParameter("id"));

		        try {
		            Connection conn = DBConnection.getConnection();

		            String sql = "DELETE FROM companies WHERE id=?";
		            PreparedStatement ps = conn.prepareStatement(sql);

		            ps.setInt(1, id);
		            ps.executeUpdate();

		            resp.sendRedirect("jsp/admin_dashboard.jsp");

		        } catch (Exception e) {
		            e.printStackTrace();
		        }
		    }
		
	}


