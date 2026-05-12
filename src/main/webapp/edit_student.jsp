<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Student - Management System</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f4f4f9; padding: 40px; }
        .edit-container { background: white; max-width: 600px; margin: auto; padding: 30px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #f0f0f0; }
        label { display: block; margin-bottom: 8px; font-weight: bold; color: #2c3e50; }
        input[type="text"], input[type="number"] { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
        input[type="number"] { background-color: #fffdf0; } /* Slight highlight for marks */
        .btn-update { background: #27ae60; color: white; border: none; padding: 12px 20px; border-radius: 4px; cursor: pointer; width: 100%; font-size: 16px; font-weight: bold; margin-top: 10px; }
        .btn-update:hover { background: #219150; }
        .section-title { color: #34495e; border-left: 5px solid #3498db; padding-left: 10px; margin-top: 25px; }
    </style>
</head>
<body>

<div class="edit-container">
    <h2 style="text-align: center; color: #2c3e50;">Update Student Profile</h2>
    <%
        String id = request.getParameter("id");
        if (id == null) {
            response.sendRedirect("search_results.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_management", "root", "");
            
            // 1. Get current Student Name
            PreparedStatement pstName = con.prepareStatement("SELECT name FROM students WHERE student_id = ?");
            pstName.setString(1, id);
            ResultSet rsName = pstName.executeQuery();
            String currentName = rsName.next() ? rsName.getString("name") : "";
    %>

    <form action="UpdateDeleteServlet" method="post">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="studentId" value="<%= id %>">

        <div class="form-group">
            <label>Full Name:</label>
            <input type="text" name="newName" value="<%= currentName %>" required>
        </div>

        <h3 class="section-title">Edit Subject Marks (Max 20)</h3>
        
        <%
            // 2. Get all subject results for this specific student
            PreparedStatement pstMarks = con.prepareStatement(
                "SELECT r.subject_id, s.subject_name, r.marks FROM results r " +
                "JOIN subjects s ON r.subject_id = s.id WHERE r.student_id = ?");
            pstMarks.setString(1, id);
            ResultSet rs = pstMarks.executeQuery(); // Using 'rs' to match your requested snippet
            
            while(rs.next()) {
        %>
            <%-- Loop through the results to create input fields --%>
            <div class="form-group">
                <label>Subject: <%= rs.getString("subject_name") %></label>
                <input type="number" name="marks_<%= rs.getInt("subject_id") %>" 
                       value="<%= rs.getDouble("marks") %>" step="0.01" min="0" max="20">
            </div>
        <% 
            } 
        %>

        <button type="submit" class="btn-update">Save & Recalculate Average</button>
    </form>

    <%
            con.close();
        } catch(Exception e) { 
            out.println("<div style='color:red;'>Error loading student data: " + e.getMessage() + "</div>"); 
        }
    %>
    <div style="text-align: center; margin-top: 20px;">
        <a href="search_results.jsp" style="text-decoration: none; color: #7f8c8d; font-size: 14px;">← Cancel Changes</a>
    </div>
</div>

</body>
</html>