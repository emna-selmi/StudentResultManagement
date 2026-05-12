package com.app.servlets;

import java.io.IOException;
import java.sql.*;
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
        String dbPassword = "";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, dbPassword);

            if ("addStudent".equals(action)) {
                String studentId = request.getParameter("studentId");
                String name = request.getParameter("studentName");
                String pass = request.getParameter("password");

                String query = "INSERT INTO students (student_id, name, password) VALUES (?, ?, ?)";
                PreparedStatement pst = con.prepareStatement(query);
                pst.setString(1, studentId);
                pst.setString(2, name);
                pst.setString(3, pass);
                
                pst.executeUpdate();
                con.close();
                response.sendRedirect("admin_dashboard.jsp?status=success");

            } else if ("addMarks".equals(action)) {
                String studentId = request.getParameter("studentId");
                int subjectId = Integer.parseInt(request.getParameter("subjectId"));
                double marks = Double.parseDouble(request.getParameter("marks"));

                String query = "INSERT INTO results (student_id, subject_id, marks) VALUES (?, ?, ?)";
                PreparedStatement pst = con.prepareStatement(query);
                pst.setString(1, studentId);
                pst.setInt(2, subjectId);
                pst.setDouble(3, marks);
                
                pst.executeUpdate();
                con.close();
                response.sendRedirect("admin_dashboard.jsp?status=success");
            }

        } catch (java.sql.SQLIntegrityConstraintViolationException e) {
            // for double mark insertion i added this to check 
            response.sendRedirect("admin_dashboard.jsp?status=duplicate");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp?status=error");
        }
    }
}