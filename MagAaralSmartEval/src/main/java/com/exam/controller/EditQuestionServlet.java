package com.exam.controller;

import com.exam.utils.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/EditQuestionServlet")
public class EditQuestionServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        
        try {
            Connection con = DBConnection.getConnection();
            
            // 1. Fetch Question Data
            PreparedStatement ps = con.prepareStatement("SELECT * FROM questions WHERE id = ?");
            ps.setString(1, id);
            ResultSet rs = ps.executeQuery();
            
            if(rs.next()) {
                String[] q = new String[8];
                q[0] = String.valueOf(rs.getInt("id"));
                q[1] = rs.getString("question_text");
                q[2] = rs.getString("option_a");
                q[3] = rs.getString("option_b");
                q[4] = rs.getString("option_c");
                q[5] = rs.getString("option_d");
                q[6] = rs.getString("correct_answer");
                q[7] = String.valueOf(rs.getInt("subject_id"));
                
                request.setAttribute("qData", q);
            }

            // 2. Fetch Subjects (So the dropdown works in the edit form)
            List<String[]> subjectList = new ArrayList<>();
            ResultSet rs2 = con.createStatement().executeQuery("SELECT * FROM subjects");
            while(rs2.next()) {
                subjectList.add(new String[]{ String.valueOf(rs2.getInt("id")), rs2.getString("name") });
            }
            request.setAttribute("subjects", subjectList);
            
            request.getRequestDispatcher("edit_question.jsp").forward(request, response);
            
        } catch (Exception e) { e.printStackTrace(); }
    }
}