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

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Security Check
        String role = (String) request.getSession().getAttribute("role");
        if(role == null || !role.equals("admin")) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            Connection con = DBConnection.getConnection();
            
            // 1. ANALYTICS
            String sqlStats = "SELECT COUNT(DISTINCT user_id) as total_students, COUNT(*) as total_exams, AVG(score) as avg_score FROM results";
            ResultSet rsStats = con.createStatement().executeQuery(sqlStats);
            if(rsStats.next()) {
                request.setAttribute("totalStudents", rsStats.getInt("total_students"));
                request.setAttribute("totalExams", rsStats.getInt("total_exams"));
                double avg = rsStats.getDouble("avg_score");
                request.setAttribute("avgScore", "%.1f".formatted(avg));
            }

            // 2. LEADERBOARD
            List<String[]> leaderboard = new ArrayList<>();
            String sqlLeader = "SELECT u.username, MAX(r.score) as high_score FROM results r JOIN users u ON r.user_id = u.id GROUP BY u.username ORDER BY high_score DESC LIMIT 5";
            ResultSet rsLeader = con.createStatement().executeQuery(sqlLeader);
            while(rsLeader.next()) {
                leaderboard.add(new String[]{ rsLeader.getString("username"), String.valueOf(rsLeader.getInt("high_score")) });
            }
            request.setAttribute("leaderboard", leaderboard);

            // 3. STUDENT RESULTS
            String searchQuery = request.getParameter("search");
            String sqlResults;
            PreparedStatement psResults;
            
            if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                sqlResults = "SELECT u.username, r.score, r.total_questions, r.exam_date, s.name as sector " +
                             "FROM results r JOIN users u ON r.user_id = u.id LEFT JOIN subjects s ON r.subject_id = s.id " +
                             "WHERE u.username LIKE ? ORDER BY r.exam_date DESC";
                psResults = con.prepareStatement(sqlResults);
                psResults.setString(1, "%" + searchQuery + "%");
            } else {
                sqlResults = "SELECT u.username, r.score, r.total_questions, r.exam_date, s.name as sector " +
                             "FROM results r JOIN users u ON r.user_id = u.id LEFT JOIN subjects s ON r.subject_id = s.id " +
                             "ORDER BY r.exam_date DESC";
                psResults = con.prepareStatement(sqlResults);
            }
            
            ResultSet rs1 = psResults.executeQuery();
            List<String[]> resultsList = new ArrayList<>();
            while(rs1.next()) {
                String sectorName = rs1.getString("sector");
                if(sectorName == null) sectorName = "N/A";
                resultsList.add(new String[]{ rs1.getString("username"), String.valueOf(rs1.getInt("score")), String.valueOf(rs1.getInt("total_questions")), rs1.getString("exam_date"), sectorName });
            }
            request.setAttribute("results", resultsList);

            // 4. SUBJECT LIST
            List<String[]> subjectList = new ArrayList<>();
            ResultSet rs2 = con.createStatement().executeQuery("SELECT * FROM subjects");
            while(rs2.next()) {
                subjectList.add(new String[]{ String.valueOf(rs2.getInt("id")), rs2.getString("name") });
            }
            request.setAttribute("subjects", subjectList);

            // 5. QUESTION BANK (*** UPDATED WITH FILTER ***)
            String filterSubject = request.getParameter("filterSubject");
            String sqlQ;
            PreparedStatement psQ;

            if (filterSubject != null && !filterSubject.isEmpty()) {
                // Filter by selected subject
                sqlQ = "SELECT q.id, q.question_text, s.name FROM questions q JOIN subjects s ON q.subject_id = s.id WHERE s.id = ? ORDER BY q.id DESC";
                psQ = con.prepareStatement(sqlQ);
                psQ.setString(1, filterSubject);
                request.setAttribute("selectedFilter", filterSubject); // Send back to keep dropdown selected
            } else {
                // Show All
                sqlQ = "SELECT q.id, q.question_text, s.name FROM questions q JOIN subjects s ON q.subject_id = s.id ORDER BY q.id DESC";
                psQ = con.prepareStatement(sqlQ);
            }

            ResultSet rs3 = psQ.executeQuery();
            List<String[]> questionList = new ArrayList<>();
            while(rs3.next()) {
                questionList.add(new String[]{ String.valueOf(rs3.getInt("id")), rs3.getString("question_text"), rs3.getString("name") });
            }
            request.setAttribute("questions", questionList);

            request.getRequestDispatcher("admin_dashboard.jsp").forward(request, response);
            
        } catch (Exception e) { e.printStackTrace(); }
    }
}