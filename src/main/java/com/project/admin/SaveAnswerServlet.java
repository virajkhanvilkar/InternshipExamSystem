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

@WebServlet("/saveAnswer")
public class SaveAnswerServlet extends HttpServlet {

protected void doPost(HttpServletRequest req, HttpServletResponse resp) {

    try {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        int userId = user.getUserId();
        int questionId = Integer.parseInt(req.getParameter("question_id"));
        String answer = req.getParameter("answer");

        Connection conn = DBConnection.getConnection();

        String sql = "INSERT INTO student_answers(user_id, question_id, answer) VALUES(?,?,?) " +
                     "ON DUPLICATE KEY UPDATE answer=?";

        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setInt(1, userId);
        ps.setInt(2, questionId);
        ps.setString(3, answer);
        ps.setString(4, answer);

        ps.executeUpdate();

    } catch (Exception e) {
        e.printStackTrace();
    }
}
}