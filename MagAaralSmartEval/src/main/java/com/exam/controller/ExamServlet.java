package com.exam.controller;

import com.exam.utils.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/StartExam")
public class ExamServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        if(session.getAttribute("user_id") == null) { response.sendRedirect("login.jsp"); return; }
        
        // Input from the new "Enter Code" form
        String code = request.getParameter("mission_code"); 
        
        try {
            Connection con = DBConnection.getConnection();

            if (code == null) {
                // If no code, show the Code Entry Screen (select_subject.jsp)
                request.getRequestDispatcher("select_subject.jsp").forward(request, response);
            } else {
                // 1. Find Subject ID based on the Code
                PreparedStatement psFind = con.prepareStatement("SELECT id, name FROM subjects WHERE code = ?");
                psFind.setString(1, code.trim()); // Trim spaces
                ResultSet rsFind = psFind.executeQuery();
                
                if (rsFind.next()) {
                    // Code Found! Proceed to Exam
                    int subjectId = rsFind.getInt("id");
                    String subjectName = rsFind.getString("name");
                    
                    request.setAttribute("subjectName", subjectName);
                    request.setAttribute("subjectId", String.valueOf(subjectId));

                    // 2. Fetch Questions
                    List<String[]> questionsList = new ArrayList<>();
                    PreparedStatement psQ = con.prepareStatement("SELECT * FROM questions WHERE subject_id = ?");
                    psQ.setInt(1, subjectId);
                    ResultSet rsQ = psQ.executeQuery();
                    
                    while(rsQ.next()) {
                        questionsList.add(new String[]{ 
                            String.valueOf(rsQ.getInt("id")), rsQ.getString("question_text"),
                            rsQ.getString("option_a"), rsQ.getString("option_b"),
                            rsQ.getString("option_c"), rsQ.getString("option_d"),
                            rsQ.getString("correct_answer")
                        });
                    }
                    request.setAttribute("questions", questionsList);
                    request.getRequestDispatcher("exam.jsp").forward(request, response);
                    
                } else {
                    
                    response.sendRedirect("StartExam?error=Invalid Mission Code"); 
                    
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
    }
}