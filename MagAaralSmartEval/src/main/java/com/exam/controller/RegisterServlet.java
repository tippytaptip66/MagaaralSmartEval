package com.exam.controller;

import com.exam.utils.DBConnection;
import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String u = request.getParameter("username");
        String p = request.getParameter("password");
        String secretCode = request.getParameter("admin_code");
        
        // --- LOGIC FIX: Determine Role based on Secret Code ---
        String role = "student"; // Default
        
        // If they typed the correct secret key, make them Admin
        if (secretCode != null && "TEACHER_KEY".equals(secretCode)) {
            role = "admin";
        }
        // -----------------------------------------------------

        try {
            Connection con = DBConnection.getConnection();
            
            // Check if user exists
            PreparedStatement check = con.prepareStatement("SELECT id FROM users WHERE username = ?");
            check.setString(1, u);
            ResultSet rs = check.executeQuery();
            
            if(rs.next()) {
                response.sendRedirect("register.jsp?error=Username already taken");
            } else {
                // Insert User with the calculated Role
                PreparedStatement ps = con.prepareStatement("INSERT INTO users (username, password, role) VALUES (?, ?, ?)");
                ps.setString(1, u);
                ps.setString(2, p);
                ps.setString(3, role);
                ps.executeUpdate();
                
                String msg = "Account Created as " + role.toUpperCase() + "! Please Login.";
                response.sendRedirect("login.jsp?success=" + msg);
            }
        } catch (Exception e) { e.printStackTrace(); }
    }
}