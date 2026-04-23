<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp?error=2");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Player</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .container { width: 400px; border: 1px solid #000; padding: 20px; }
        input[type="text"], input[type="number"], select { margin-bottom: 10px; display: block; }
        a { text-decoration: none; color: blue; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Edit Player</h2>
        <%
            String id = request.getParameter("id");
            String dbUrl = "jdbc:mysql://localhost:3306/ipl";
            String dbUser = "root";
            String dbPwd = ""; // Update password

            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            
            String name = "";
            String role = "";
            String base_price = "";
            
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(dbUrl, dbUser, dbPwd);
                
                String sql = "SELECT * FROM players WHERE id=?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setInt(1, Integer.parseInt(id));
                rs = pstmt.executeQuery();
                
                if (rs.next()) {
                    name = rs.getString("name");
                    role = rs.getString("role");
                    base_price = rs.getString("base_price");
                }
            } catch (Exception e) {
                out.println("<p style='color:red;'>Error loading player: " + e.getMessage() + "</p>");
            } finally {
                if (rs != null) try { rs.close(); } catch(Exception e) {}
                if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
                if (conn != null) try { conn.close(); } catch(Exception e) {}
            }
        %>
        
        <form action="update.jsp" method="post">
            <input type="hidden" name="id" value="<%= id %>">
            
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<%= name %>" required>
            
            <label for="role">Role:</label>
            <select id="role" name="role">
                <option value="Batsman" <%= "Batsman".equals(role) ? "selected" : "" %>>Batsman</option>
                <option value="Bowler" <%= "Bowler".equals(role) ? "selected" : "" %>>Bowler</option>
                <option value="All-Rounder" <%= "All-Rounder".equals(role) ? "selected" : "" %>>All-Rounder</option>
                <option value="Wicketkeeper" <%= "Wicketkeeper".equals(role) ? "selected" : "" %>>Wicketkeeper</option>
            </select>
            
            <label for="base_price">Base Price (in Crores):</label>
            <input type="number" step="0.01" id="base_price" name="base_price" value="<%= base_price %>" required>
            
            <input type="submit" value="Update Player">
        </form>
        <a href="index.jsp">&larr; Back to List</a>
    </div>
</body>
</html>
