<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // SECURITY CHECK
    String role = (String) session.getAttribute("role");
    String studentId = (String) session.getAttribute("user"); // This is the ID (e.g., 101)
    
    if (role == null || !role.equals("student")) {
        response.sendRedirect("login.jsp?status=unauthorized");
        return;
    }

    String studentName = "Student"; // Default fallback

    // DATABASE CALL TO GET THE NAME
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_management", "root", "");
        
        String sql = "SELECT name FROM students WHERE student_id = ?";
        PreparedStatement pst = con.prepareStatement(sql);
        pst.setString(1, studentId);
        ResultSet rs = pst.executeQuery();
        
        if(rs.next()) {
            studentName = rs.getString("name");
        }
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Dashboard</title>
<style>
    body { font-family: 'Segoe UI', sans-serif; background-color: #f0f2f5; margin: 0; padding: 20px; }
    .container { max-width: 600px; margin: 50px auto; }
    .header { background: #34495e; color: white; padding: 20px; border-radius: 8px; display: flex; justify-content: space-between; align-items: center; }
    .card { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); text-align: center; margin-top: 20px; }
    h2 { color: #2c3e50; margin-bottom: 10px; }
    .student-name { color: #3498db; font-size: 24px; font-weight: bold; display: block; margin-bottom: 20px; }
    .btn-view { display: inline-block; background-color: #3498db; color: white; padding: 15px 30px; text-decoration: none; border-radius: 5px; font-weight: bold; transition: background 0.3s; }
    .btn-view:hover { background-color: #2980b9; }
    .btn-logout { background-color: #e74c3c; color: white; text-decoration: none; padding: 8px 15px; border-radius: 4px; font-size: 14px; }
</style>
</head>
<body>

<div class="container">
    <div class="header">
        <h1>Welcome</h1>
        <a href="logoutServlet" class="btn-logout">Logout</a>
    </div>

    <div class="card">
        <h2>Your Academic Portal</h2>
        <span class="student-name"><%= studentName %></span>
        
        <p>ID: <strong><%= studentId %></strong></p>
        <p>You can now view your full academic transcript, including grades and your current class ranking.</p>
        
        <a href="view_results.jsp?id=<%= studentId %>" class="btn-view">View My Detailed Transcript</a>
    </div>
</div>

</body>
</html>