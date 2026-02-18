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

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String u = request.getParameter("username");
        String p = request.getParameter("password");
        
        try {
            Connection con = DBConnection.getConnection();
            
            PreparedStatement ps = con.prepareStatement("SELECT id, username, role FROM users WHERE username=? AND password=?");
            ps.setString(1, u);
            ps.setString(2, p);
            ResultSet rs = ps.executeQuery();
            
            if(rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("user_id", rs.getInt("id"));
                session.setAttribute("username", rs.getString("username"));
                
                String dbRole = rs.getString("role");
                
                // username = admin forces to = admin
                if ("admin".equals(u) || "admin".equals(dbRole)) {
                    session.setAttribute("role", "admin"); // Force session role to admin
                    response.sendRedirect("AdminServlet"); // Go to Dashboard
                } else {
                    session.setAttribute("role", "student");
                    response.sendRedirect("StartExam"); // Go to Exam
                }
                // ---------------------------------------------------------
            } else {
                response.sendRedirect("login.jsp?error=Invalid Credentials");
            }
        } catch (Exception e) { e.printStackTrace(); }
    }
}