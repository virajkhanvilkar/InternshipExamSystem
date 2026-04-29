package com.project.admin;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.project.util.DBConnection;

import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/addQuestion")
@MultipartConfig
public class AddQuestionServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            Connection conn = DBConnection.getConnection();

            String question = req.getParameter("question");
            String type = req.getParameter("type");

            if (type == null || type.isEmpty()) {
                type = "MCQ";
            }

            int internshipId = Integer.parseInt(req.getParameter("internship_id"));
            int paperNo = Integer.parseInt(req.getParameter("paper_no"));

            String optionA = req.getParameter("option_a");
            String optionB = req.getParameter("option_b");
            String optionC = req.getParameter("option_c");
            String optionD = req.getParameter("option_d");

            String correct = req.getParameter("correct_answer");
            String descAnswer = req.getParameter("correct_answer_desc");

            // ✅ Image Upload Fix
            Part filePart = req.getPart("image");
            String fileName = null;

            if (filePart != null) {
                fileName = filePart.getSubmittedFileName();

                if (fileName != null && !fileName.isEmpty()) {

                    String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";

                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) {
                        uploadDir.mkdir();
                    }

                    filePart.write(uploadPath + File.separator + fileName);
                } else {
                    fileName = null;
                }
            }

            // ✅ Descriptive handling
            if ("DESC".equalsIgnoreCase(type)) {
                correct = descAnswer;
                optionA = optionB = optionC = optionD = null;
            }

            String sql = "INSERT INTO questions(internship_id, paper_no, question, option_a, option_b, option_c, option_d, correct_answer, type, image) VALUES(?,?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setInt(1, internshipId);
            ps.setInt(2, paperNo);
            ps.setString(3, question);
            ps.setString(4, optionA);
            ps.setString(5, optionB);
            ps.setString(6, optionC);
            ps.setString(7, optionD);
            ps.setString(8, correct);
            ps.setString(9, type);
            ps.setString(10, fileName);

            ps.executeUpdate();

            ps.close();
            conn.close();

            // ✅ SUCCESS REDIRECT
            resp.sendRedirect(req.getContextPath() + "/jsp/add_question.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
    }
}