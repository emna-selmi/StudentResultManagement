<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Records - Management System</title>
<style>
    body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f4f9; padding: 30px; }
    .search-box { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); max-width: 900px; margin: auto; }
    .search-form { display: flex; gap: 10px; margin-bottom: 30px; }
    input[type="text"] { flex: 1; padding: 12px; border: 1px solid #ddd; border-radius: 4px; }
    .btn-search { background: #3498db; color: white; border: none; padding: 0 25px; border-radius: 4px; cursor: pointer; }
    .btn-search:hover { background: #2980b9; }
    table { width: 100%; border-collapse: collapse; background: white; }
    th, td { text-align: left; padding: 15px; border-bottom: 1px solid #eee; }
    th { background-color: #2c3e50; color: white; }
    tr:hover { background-color: #f9f9f9; }
    .rank-badge { background: #f1c40f; color: #000; padding: 3px 8px; border-radius: 12px; font-size: 12px; font-weight: bold; }
</style>
</head>
<body>

<div class="search-box">
    <h2>Search Student Records</h2>
    
    <form action="search_results.jsp" method="get" class="search-form">
        <input type="text" name="query" placeholder="Enter Student Name or ID..." value="<%= request.getParameter("query") != null ? request.getParameter("query") : "" %>">
        <button type="submit" class="btn-search">Search</button>
    </form>

    <table>
        <thead>
            <tr>
                <th>Rank</th>
                <th>Student ID</th>
                <th>Name</th>
                <th>Average Marks</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                String searchQuery = request.getParameter("query");
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_management", "root", "");
                    
               
                    int totalSystemSubjects = 0;
                    Statement stmtSub = con.createStatement();
                    ResultSet rsSub = stmtSub.executeQuery("SELECT COUNT(*) FROM subjects");
                    if(rsSub.next()) totalSystemSubjects = rsSub.getInt(1);

                   
                    String sql = "SELECT s.student_id, s.name, AVG(r.marks) as average, COUNT(r.marks) as marks_count, " +
                                 "RANK() OVER (ORDER BY AVG(r.marks) DESC) as ranking " +
                                 "FROM students s " +
                                 "LEFT JOIN results r ON s.student_id = r.student_id ";
                    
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
                    while(rs.next()) {
                        int studentMarksCount = rs.getInt("marks_count");
                        double avg = rs.getDouble("average");
                        boolean isComplete = (studentMarksCount == totalSystemSubjects && totalSystemSubjects > 0);
            %>
                <tr>
                    <td>
                        <% if(isComplete) { %>
                            <span class="rank-badge">#<%= rs.getInt("ranking") %></span>
                        <% } else { %>
                            <span style="color: #95a5a6; font-size: 11px;">Pending</span>
                        <% } %>
                    </td>
                    <td><%= rs.getString("student_id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td>
                        <% if(isComplete) { %>
                            <strong><%= String.format("%.2f", avg) %></strong>
                        <% } else { %>
                            <em style="color: #e67e22; font-size: 12px;">Incomplete (<%= studentMarksCount %>/<%= totalSystemSubjects %>)</em>
                        <% } %>
                    </td>
                    <td>
                        <a href="view_results.jsp?id=<%= rs.getString("student_id") %>" style="color: #3498db; margin-right: 10px;">View</a>
                        <a href="edit_student.jsp?id=<%= rs.getString("student_id") %>" style="color: #f39c12;">Edit</a>
                        <a href="UpdateDeleteServlet?action=delete&id=<%= rs.getString("student_id") %>" 
                            style="color: #e74c3c;" 
                            onclick="return confirm('Are you sure you want to delete this student?')">Delete</a>
                    </td>
                </tr>
            <%
                    }
                    con.close();
                } catch(Exception e) {
                    out.println("<tr><td colspan='5'>Error: " + e.getMessage() + "</td></tr>");
                }
            %>
        </tbody>
    </table>
    <br>
    <a href="admin_dashboard.jsp" style="text-decoration: none; color: #7f8c8d;">← Back to Dashboard</a>
</div>
</body>
</html>