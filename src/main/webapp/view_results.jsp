<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Detailed Transcript - Student Portal</title>
<style>
    body { font-family: 'Segoe UI', Arial, sans-serif; background-color: #f8f9fa; margin: 0; padding: 40px; }
    .container { max-width: 800px; margin: auto; background: white; padding: 30px; border-radius: 12px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
    .header-flex { display: flex; justify-content: space-between; align-items: center; border-bottom: 2px solid #3498db; padding-bottom: 10px; }
    h1 { color: #2c3e50; margin: 0; }
    .rank-badge { background: #f1c40f; padding: 8px 15px; border-radius: 20px; font-weight: bold; font-size: 14px; }
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th, td { padding: 12px; text-align: left; border-bottom: 1px solid #eee; }
    th { background-color: #f2f2f2; color: #333; text-transform: uppercase; font-size: 12px; }
    .summary-box { margin-top: 30px; padding: 20px; background: #2c3e50; color: white; border-radius: 8px; display: flex; justify-content: space-around; align-items: center; }
    .stat-val { font-size: 22px; font-weight: bold; display: block; color: #3498db; }
    .btn-back { display: inline-block; margin-top: 20px; text-decoration: none; color: #3498db; font-weight: bold; }
</style>
</head>
<body>

<div class="container">
    <%
        // 1. PRIORITY LOGIC: Check URL ID (for Admin) vs Session ID (for Student)
        String studentId = request.getParameter("id");
        String loggedInUser = (String) session.getAttribute("user");

        if (studentId == null || studentId.trim().isEmpty()) {
            studentId = loggedInUser;
        }

        if (studentId == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        double totalMarks = 0;
        int subjectCount = 0;
        int currentRank = 0;
        String studentName = "";
    %>

    <div class="header-flex">
        <h1>Student Transcript</h1>
        <div class="rank-badge" id="rankPlaceholder">Rank: Calculating...</div>
    </div>
    <p><strong>Viewing Record for:</strong> <%= studentId %></p>

    <table>
        <thead>
            <tr>
                <th>Subject Name</th>
                <th>Marks Obtained</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_management", "root", "");
                    
                    // Complex Query to get Results AND calculate Global Rank
                    String query = "SELECT * FROM (" +
                                   "  SELECT s.name, s.student_id, sub.subject_name, r.marks, " +
                                   "  RANK() OVER (ORDER BY (SELECT AVG(marks) FROM results WHERE student_id = s.student_id) DESC) as global_rank " +
                                   "  FROM students s " +
                                   "  JOIN results r ON s.student_id = r.student_id " +
                                   "  JOIN subjects sub ON r.subject_id = sub.id" +
                                   ") as ranked_data WHERE student_id = ?";
                    
                    PreparedStatement pst = con.prepareStatement(query);
                    pst.setString(1, studentId);
                    ResultSet rs = pst.executeQuery();
                    
                    while(rs.next()) {
                        studentName = rs.getString("name");
                        currentRank = rs.getInt("global_rank");
                        double marks = rs.getDouble("marks");
                        totalMarks += marks;
                        subjectCount++;
            %>
                <tr>
                    <td><%= rs.getString("subject_name") %></td>
                    <td><strong><%= marks %></strong> / 20</td>
                    <td>
                        <b style="color: <%= marks >= 10 ? "#27ae60" : "#e74c3c" %>">
                            <%= marks >= 10 ? "Pass" : "Fail" %>
                        </b>
                    </td>
                </tr>
            <%
                    }
                    con.close();
                } catch(Exception e) {
                    out.println("Error: " + e.getMessage());
                }
            %>
        </tbody>
    </table>

    <div class="summary-box">
        <div style="text-align: center;">
            <span style="font-size: 12px; color: #bdc3c7;">STUDENT NAME</span>
            <span class="stat-val"><%= studentName.isEmpty() ? "Not Found" : studentName %></span>
        </div>
        <div style="text-align: center;">
            <span style="font-size: 12px; color: #bdc3c7;">SUBJECTS</span>
            <span class="stat-val"><%= subjectCount %></span>
        </div>
        <div style="text-align: center;">
            <span style="font-size: 12px; color: #bdc3c7;">OVERALL AVG</span>
            <span class="stat-val"><%= (subjectCount > 0) ? String.format("%.2f", totalMarks / subjectCount) : "0.00" %></span>
        </div>
    </div>

    <script>
        document.getElementById('rankPlaceholder').innerText = "Rank: #<%= currentRank %>";
    </script>

    <a href="admin_dashboard.jsp" class="btn-back">← Back to Dashboard</a>
</div>

</body>
</html>