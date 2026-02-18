package com.exam.controller;

import com.exam.utils.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.Random;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ManageSystemServlet")
public class ManageSystemServlet extends HttpServlet {
    
    
    private String generateCode() {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
        StringBuilder sb = new StringBuilder();
        Random rnd = new Random();
        for(int i = 0; i < 6; i++) {
            sb.append(chars.charAt(rnd.nextInt(chars.length())));
        }
        return sb.toString();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        try {
            Connection con = DBConnection.getConnection();
            
            if ("addSubject".equals(action)) {
                String name = request.getParameter("subjectName");
                String code = generateCode();
                
                PreparedStatement ps = con.prepareStatement("INSERT INTO subjects (name, code) VALUES (?, ?)");
                ps.setString(1, name);
                ps.setString(2, code);
                ps.executeUpdate();
                response.sendRedirect("AdminServlet?msg=Sector Initialized. Code: " + code);
                
            } else if ("addQuestion".equals(action)) {
                
                PreparedStatement ps = con.prepareStatement("INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, subject_id) VALUES (?,?,?,?,?,?,?)");
                ps.setString(1, request.getParameter("question_text"));
                ps.setString(2, request.getParameter("option_a"));
                ps.setString(3, request.getParameter("option_b"));
                ps.setString(4, request.getParameter("option_c"));
                ps.setString(5, request.getParameter("option_d"));
                ps.setString(6, request.getParameter("correct_answer"));
                ps.setInt(7, Integer.parseInt(request.getParameter("subject_id")));
                ps.executeUpdate();
                response.sendRedirect("AdminServlet?msg=Challenge Deployed");
                
            } else if ("updateQuestion".equals(action)) {
                
                PreparedStatement ps = con.prepareStatement("UPDATE questions SET question_text=?, option_a=?, option_b=?, option_c=?, option_d=?, correct_answer=?, subject_id=? WHERE id=?");
                ps.setString(1, request.getParameter("question_text"));
                ps.setString(2, request.getParameter("option_a"));
                ps.setString(3, request.getParameter("option_b"));
                ps.setString(4, request.getParameter("option_c"));
                ps.setString(5, request.getParameter("option_d"));
                ps.setString(6, request.getParameter("correct_answer"));
                ps.setInt(7, Integer.parseInt(request.getParameter("subject_id")));
                ps.setString(8, request.getParameter("question_id"));
                ps.executeUpdate();
                response.sendRedirect("AdminServlet?msg=Data Updated");
            }
        } catch (Exception e) { e.printStackTrace(); response.sendRedirect("AdminServlet?error=System Failure"); }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String id = request.getParameter("id");
        if ("deleteQuestion".equals(action) && id != null) {
            try {
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement("DELETE FROM questions WHERE id = ?");
                ps.setString(1, id);
                ps.executeUpdate();
                response.sendRedirect("AdminServlet?msg=Record Purged");
            } catch (Exception e) { e.printStackTrace(); }
        }
    }
}