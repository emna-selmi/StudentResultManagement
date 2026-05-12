<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // SECURITY CHECK: Ensure only admins can see this page
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("admin")) {
        response.sendRedirect("login.jsp?status=unauthorized");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard - Management System</title>
<style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f0f2f5; margin: 0; padding: 20px; }
    .container { max-width: 900px; margin: auto; }
    .header { background: #2c3e50; color: white; padding: 20px; border-radius: 8px; margin-bottom: 20px; display: flex; justify-content: space-between; align-items: center; }
    .card { background: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); margin-bottom: 20px; }
    h2 { color: #2c3e50; margin-top: 0; border-bottom: 2px solid #eee; padding-bottom: 10px; }
    .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
    .form-group { margin-bottom: 15px; }
    label { display: block; margin-bottom: 5px; font-weight: bold; color: #555; }
    input, select { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
    .btn { padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; color: white; }
    .btn-add { background-color: #27ae60; width: 100%; }
    .btn-add:hover { background-color: #219150; }
    .btn-logout { background-color: #e74c3c; text-decoration: none; font-size: 14px; padding: 8px 15px; border-radius: 4px; color: white; }
    
    .msg-box { padding: 15px; margin-bottom: 20px; border-radius: 6px; text-align: center; font-weight: 600; border: 1px solid transparent; }
    .status-success { background-color: #d4edda; color: #155724; border-color: #c3e6cb; }
    .status-duplicate { background-color: #fff3cd; color: #856404; border-color: #ffeeba; }
    .status-error { background-color: #f8d7da; color: #721c24; border-color: #f5c6cb; }
</style>
</head>
<body>

<div class="container">
    <div class="header">
        <h1>Admin Dashboard</h1>
        <a href="logoutServlet" class="btn-logout">Logout</a>
    </div>

    <%
        String status = request.getParameter("status");
        if (status != null) {
            String displayMsg = "";
            String cssClass = "msg-box";
            if ("success".equals(status)) { displayMsg = "✔ Operation successful!"; cssClass += " status-success"; }
            else if ("duplicate".equals(status)) { displayMsg = "✖ Error: This student already has a mark for this subject!"; cssClass += " status-duplicate"; }
            else if ("error".equals(status)) { displayMsg = "⚠ An error occurred. Please check your data."; cssClass += " status-error"; }

            if (!displayMsg.isEmpty()) {
    %>
        <div class="<%= cssClass %>"><%= displayMsg %></div>
    <% } } %>

    <div class="form-grid">
        <div class="card">
            <h2>Add New Student</h2>
            <form action="AddDataServlet" method="post">
                <input type="hidden" name="action" value="addStudent">
                <div class="form-group"><label>Student ID</label><input type="text" name="studentId" required></div>
                <div class="form-group"><label>Full Name</label><input type="text" name="studentName" required></div>
                <div class="form-group"><label>Default Password</label><input type="password" name="password" required></div>
                <button type="submit" class="btn btn-add">Register Student</button>
            </form>
        </div>

        <div class="card">
            <h2>Assign Marks</h2>
            <form action="AddDataServlet" method="post">
                <input type="hidden" name="action" value="addMarks">
                <div class="form-group"><label>Student ID</label><input type="text" name="studentId" required></div>
                <div class="form-group">
                    <label>Subject</label>
                    <select name="subjectId" required>
                        <option value="1">Mathematics</option>
                        <option value="2">Java Programming</option>
                        <option value="3">Database Management</option>
                        <option value="4">Web Development</option>
                    </select>
                </div>
                <div class="form-group"><label>Marks (0-20)</label><input type="number" name="marks" step="0.01" min="0" max="20" required></div>
                <button type="submit" class="btn btn-add" style="background-color: #2980b9;">Submit Result</button>
            </form>
        </div>
    </div>

    <div class="card" style="text-align: center; border-top: 4px solid #3498db;">
        <a href="search_results.jsp" style="color: #2980b9; text-decoration: none; font-weight: bold; font-size: 18px;">
           View and Search Student Rankings
        </a>
    </div>
</div>

</body>
</html>