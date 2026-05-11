<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Account - Student Management</title>
<style>
    body { font-family: Arial, sans-serif; background-color: #f4f7f6; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
    .container { background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); width: 350px; }
    h2 { text-align: center; color: #333; }
    .form-group { margin-bottom: 15px; }
    label { display: block; margin-bottom: 5px; color: #666; }
    input { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
    .btn { width: 100%; padding: 10px; background-color: #3498db; border: none; color: white; border-radius: 4px; cursor: pointer; }
    .btn:hover { background-color: #2980b9; }
    .footer-link { text-align: center; margin-top: 15px; font-size: 14px; }
</style>
</head>
<body>

<div class="container">
    <h2>Create Account</h2>
    <form action="RegisterServlet" method="post">
        <div class="form-group">
            <label>Student ID:</label>
            <input type="text" name="studentId"  required>
        </div>
        <div class="form-group">
            <label>Full Name:</label>
            <input type="text" name="studentName" required>
        </div>
        <div class="form-group">
            <label>Password:</label>
            <input type="password" name="password" required>
        </div>
        <button type="submit" class="btn">Register</button>
    </form>
    <div class="footer-link">
        Already have an account? <a href="login.jsp">Login here</a>
    </div>
</div>

</body>
</html>