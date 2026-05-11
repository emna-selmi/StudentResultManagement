package com.app.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AuthServlet")
public class AuthServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String role = request.getParameter("role");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        HttpSession session = request.getSession();

        // Connexion de ladmin 
        if ("admin".equals(role)) {
            if ("admin".equals(username) && "admin123".equals(password)) {
                session.setAttribute("user", "Administrator");
                session.setAttribute("role", "admin");
                response.sendRedirect("admin_dashboard.jsp");
            } else {
                request.setAttribute("errorMessage", "Invalid Admin Credentials");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        } 
        
        // Connexion de ltudiant 
        else if ("student".equals(role)) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_management", "root", "");
                
                
                String query = "SELECT * FROM students WHERE (student_id = ? OR name = ?) AND password = ?";
                PreparedStatement pst = con.prepareStatement(query);
                
                pst.setString(1, username); 
                pst.setString(2, username); 
                pst.setString(3, password); 
                
                ResultSet rs = pst.executeQuery();
                
                if (rs.next()) {
                    session.setAttribute("user", rs.getString("student_id"));
                    session.setAttribute("userName", rs.getString("name"));
                    session.setAttribute("role", "student");
                    response.sendRedirect("view_results.jsp");
                } else {
                    request.setAttribute("errorMessage", "Identifiant/Nom ou Mot de passe incorrect");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                }
                con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        } 
    } 

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        session.invalidate(); 
        response.sendRedirect("login.jsp");
    }
} 