package com.app.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String searchQuery = request.getParameter("query");
        
        // List to store the results as Maps for easy transfer to JSP
        List<Map<String, Object>> studentList = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_management", "root", "");

            // SQL Query using RANK() to handle the ranking system automatically
            String sql = "SELECT s.student_id, s.name, AVG(r.marks) as average, " +
                         "RANK() OVER (ORDER BY AVG(r.marks) DESC) as ranking " +
                         "FROM students s " +
                         "LEFT JOIN results r ON s.student_id = r.student_id ";

            // If a search query is provided, filter by Name (using LIKE) or ID
            if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                sql += "WHERE s.name LIKE ? OR s.student_id = ? ";
            }

            sql += "GROUP BY s.student_id, s.name ORDER BY average DESC";

            PreparedStatement pst = con.prepareStatement(sql);
            
            if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                pst.setString(1, "%" + searchQuery + "%");
                pst.setString(2, searchQuery);
            }

            ResultSet rs = pst.executeQuery();

            while (rs.next()) {
                Map<String, Object> student = new HashMap<>();
                student.put("rank", rs.getInt("ranking"));
                student.put("id", rs.getString("student_id"));
                student.put("name", rs.getString("name"));
                student.put("average", rs.getDouble("average"));
                studentList.add(student);
            }

            con.close();
            
            
            request.setAttribute("results", studentList);
            request.getRequestDispatcher("search_results.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error occurred.");
        }
    }
}