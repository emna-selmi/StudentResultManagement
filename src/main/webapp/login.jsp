<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - Student Result Management</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f7f6;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    .login-container {
        background: #fff;
        padding: 30px;
        border-radius: 8px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        width: 350px;
    }
    .login-container h2 {
        text-align: center;
        color: #333;
        margin-bottom: 20px;
    }
    .form-group {
        margin-bottom: 15px;
    }
    .form-group label {
        display: block;
        margin-bottom: 5px;
        color: #666;
    }
    .form-group input, .form-group select {
        width: 100%;
        padding: 10px;
        border: 1px solid #ddd;
        border-radius: 4px;
        box-sizing: border-box; /* Ensures padding doesn't affect width */
    }
    .btn-login {
        width: 100%;
        padding: 10px;
        background-color: #2c3e50;
        border: none;
        color: white;
        border-radius: 4px;
        cursor: pointer;
        font-size: 16px;
    }
    .btn-login:hover {
        background-color: #34495e;
    }
    .error-msg {
        color: red;
        text-align: center;
        margin-bottom: 10px;
        font-size: 14px;
    }
</style>
</head>
<body>

<div class="login-container">
    <h2>System Login</h2>
    
    
    <% if(request.getAttribute("errorMessage") != null) { %>
        <div class="error-msg"><%= request.getAttribute("errorMessage") %></div>
    <% } %>

    <form action="AuthServlet" method="post">
        <div class="form-group">
            <label for="role">Login As:</label>
            <select name="role" id="role" required>
                <option value="student">Student</option>
                <option value="admin">Administrator</option>
            </select>
        </div>
        
        <div class="form-group">
            <label for="username">Username / Student ID:</label>
            <input type="text" name="username" id="username" required>
        </div>
        
        <div class="form-group">
            <label for="password">Password:</label>
            <input type="password" name="password" id="password" required>
        </div>
        
        <button type="submit" class="btn-login">Login</button>
    </form>
</div>

</body>
</html>