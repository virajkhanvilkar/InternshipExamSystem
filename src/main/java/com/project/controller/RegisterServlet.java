package com.project.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.project.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
	        throws ServletException, IOException {

	    String name = req.getParameter("name");
	    String email = req.getParameter("email");
	    String password = req.getParameter("password");
	    String cgpaStr = req.getParameter("cgpa");

	    double cgpa = Double.parseDouble(cgpaStr);

	    try {
	        Connection conn = DBConnection.getConnection();

	        String sql = "INSERT INTO users(name,email,password,role,cgpa) VALUES(?,?,?,?,?)";
	        PreparedStatement ps = conn.prepareStatement(sql);

	        ps.setString(1, name);
	        ps.setString(2, email);
	        ps.setString(3, password);
	        ps.setString(4, "STUDENT");
	        ps.setDouble(5, cgpa);

	        int rows = ps.executeUpdate();

	        if (rows > 0) {
	            resp.sendRedirect("jsp/login.jsp");
	        } else {
	            resp.getWriter().println("Registration Failed");
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	        resp.getWriter().println("Error: " + e.getMessage());
	    }
	}
}