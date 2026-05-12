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

@WebServlet("/UpdateDeleteServlet")
public class UpdateDeleteServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String studentId = request.getParameter("id");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_management", "root", "");

            if ("delete".equals(action)) {
                
                PreparedStatement pst1 = con.prepareStatement("DELETE FROM results WHERE student_id = ?");
                pst1.setString(1, studentId);
                pst1.executeUpdate();

             
                PreparedStatement pst2 = con.prepareStatement("DELETE FROM students WHERE student_id = ?");
                pst2.setString(1, studentId);
                pst2.executeUpdate();
                
                response.sendRedirect("search_results.jsp?msg=deleted");
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("search_results.jsp?error=" + e.getMessage());
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String studentId = request.getParameter("studentId");
        String newName = request.getParameter("newName");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_management", "root", "");

          
            String updateNameSQL = "UPDATE students SET name = ? WHERE student_id = ?";
            PreparedStatement pstName = con.prepareStatement(updateNameSQL);
            pstName.setString(1, newName);
            pstName.setString(2, studentId);
            pstName.executeUpdate();

            
            java.util.Enumeration<String> parameterNames = request.getParameterNames();
            
            while (parameterNames.hasMoreElements()) {
                String paramName = parameterNames.nextElement();
                
                
                if (paramName.startsWith("marks_")) {
              
                    String subjectIdStr = paramName.substring(6); 
                    int subjectId = Integer.parseInt(subjectIdStr);
                    double markValue = Double.parseDouble(request.getParameter(paramName));

                   
                  
                    String updateMarkSQL = "UPDATE results SET marks = ? WHERE student_id = ? AND subject_id = ?";
                    PreparedStatement pstMark = con.prepareStatement(updateMarkSQL);
                    pstMark.setDouble(1, markValue);
                    pstMark.setString(2, studentId);
                    pstMark.setInt(3, subjectId);
                    pstMark.executeUpdate();
                }
            }

            con.close();
            
            response.sendRedirect("search_results.jsp?msg=updated");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("search_results.jsp?error=" + e.getMessage());
        }
    }
}