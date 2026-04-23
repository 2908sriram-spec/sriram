<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - IPL Player Auction Management</title>
    <style>
        body { font-family: Arial, sans-serif; }
        .login-container { width: 300px; margin: 50px auto; border: 1px solid #000; padding: 20px; }
        h2 { text-align: center; }
        .error { color: red; text-align: center; }
        input[type="text"], input[type="password"] { width: 90%; margin-bottom: 10px; }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>Admin Login</h2>
        <% 
            String error = request.getParameter("error");
            if (error != null && error.equals("1")) {
        %>
            <div class="error">Invalid username or password.</div>
        <% } else if (error != null && error.equals("2")) { %>
            <div class="error">Please login to access the application.</div>
        <% } %>
        <form action="loginProcess.jsp" method="post">
            <label for="username">Username:</label>
            <input type="text" id="username" name="username" required>
            
            <label for="password">Password:</label>
            <input type="password" id="password" name="password" required>
            
            <input type="submit" value="Login">
        </form>
    </div>
</body>
</html>
