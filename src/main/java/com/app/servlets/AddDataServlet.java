package com.app.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddDataServlet")
public class AddDataServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
       
        String url = "jdbc:mysql://localhost:3306/student_management";
        String user = "root";
        String password = "";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, password);

            if ("addStudent".equals(action)) {
                
                String studentId = request.getParameter("studentId");
                String name = request.getParameter("studentName");
                String pass = request.getParameter("password");

                String query = "INSERT INTO students (student_id, name, password) VALUES (?, ?, ?)";
                PreparedStatement pst = con.prepareStatement(query);
                pst.setString(1, studentId);
                pst.setString(2, name);
                pst.setString(3, pass);
                
                int rowCount = pst.executeUpdate();
                if (rowCount > 0) {
                    request.setAttribute("message", "Student Registered Successfully!");
                }
            } 
            else if ("addMarks".equals(action)) {
                
                String studentId = request.getParameter("studentId");
                int subjectId = Integer.parseInt(request.getParameter("subjectId"));
                double marks = Double.parseDouble(request.getParameter("marks"));

                String query = "INSERT INTO results (student_id, subject_id, marks) VALUES (?, ?, ?)";
                PreparedStatement pst = con.prepareStatement(query);
                pst.setString(1, studentId);
                pst.setInt(2, subjectId);
                pst.setDouble(3, marks);
                
                int rowCount = pst.executeUpdate();
                if (rowCount > 0) {
                    request.setAttribute("message", "Marks Assigned Successfully!");
                }
            }

            con.close();
           
            request.getRequestDispatcher("admin_dashboard.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}