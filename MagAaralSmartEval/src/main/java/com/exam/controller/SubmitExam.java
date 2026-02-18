package com.exam.controller;

import com.exam.utils.DBConnection;
import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/SubmitExam")
public class SubmitExam extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        if(session.getAttribute("user_id") == null) {
             response.sendRedirect("login.jsp");
             return;
        }
        
        int userId = (int) session.getAttribute("user_id");
        
        // --- NEW: Capture the Subject ID ---
        String sIdParam = request.getParameter("subject_id");
        int subjectId = (sIdParam != null) ? Integer.parseInt(sIdParam) : 0; 
        
        int score = 0;
        int total = 0;

        // Loop through parameters to find answers
        java.util.Enumeration<String> params = request.getParameterNames();
        while(params.hasMoreElements()){
            String paramName = params.nextElement();
            if(paramName.startsWith("q_")){
                String questionId = paramName.substring(2); // Remove "q_" to get ID
                String userAnswer = request.getParameter(paramName);
                String correctAnswer = request.getParameter("correct_" + questionId);
                
                total++;
                if(userAnswer != null && userAnswer.equals(correctAnswer)){
                    score++;
                }
            }
        }

        // Save to DB
        try {
            Connection con = DBConnection.getConnection();
            // --- UPDATED QUERY: Include subject_id ---
            PreparedStatement ps = con.prepareStatement("INSERT INTO results (user_id, score, total_questions, subject_id) VALUES (?, ?, ?, ?)");
            ps.setInt(1, userId);
            ps.setInt(2, score);
            ps.setInt(3, total);
            
            if(subjectId > 0) {
                ps.setInt(4, subjectId);
            } else {
                ps.setNull(4, java.sql.Types.INTEGER);
            }
            
            ps.executeUpdate();
        } catch(Exception e) { e.printStackTrace(); }

        // Show Result
        request.setAttribute("score", score);
        request.setAttribute("total", total);
        request.getRequestDispatcher("result.jsp").forward(request, response);
    }
}