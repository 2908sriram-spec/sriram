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
    <title>IPL Player Auction Management</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .container { width: 80%; margin: 0 auto; }
        table { border-collapse: collapse; width: 100%; margin-top: 10px; }
        table, th, td { border: 1px solid black; }
        th, td { padding: 8px; text-align: left; }
        input[type="text"], input[type="number"], select { margin-bottom: 10px; }
        a { text-decoration: none; color: blue; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="container">
        <h2 style="display:inline;">IPL Player Auction Management</h2>
        <a href="logout.jsp" style="float:right;">Logout</a>
        <hr>
        <h3>Add New Player</h3>
        <form action="insert.jsp" method="post">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" required>
            
            <label for="role">Role:</label>
            <select id="role" name="role">
                <option value="Batsman">Batsman</option>
                <option value="Bowler">Bowler</option>
                <option value="All-Rounder">All-Rounder</option>
                <option value="Wicketkeeper">Wicketkeeper</option>
            </select>
            
            <label for="base_price">Base Price (in Crores):</label>
            <input type="number" step="0.01" id="base_price" name="base_price" required>
            
            <input type="submit" value="Add Player">
        </form>

        <h3>Available Players</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Role</th>
                <th>Base Price (Cr)</th>
                <th>Actions</th>
            </tr>
            <%
                // DB Credentials (change these according to your MySQL setup)
                String dbUrl = "jdbc:mysql://localhost:3306/ipl";
                String dbUser = "root";
                String dbPwd = ""; // Change to your actual root password

                Connection conn = null;
                Statement stmt = null;
                ResultSet rs = null;
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection(dbUrl, dbUser, dbPwd);
                    stmt = conn.createStatement();
                    rs = stmt.executeQuery("SELECT * FROM players ORDER BY id DESC");
                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("role") %></td>
                <td><%= rs.getDouble("base_price") %></td>
                <td class="action-links">
                    <a href="edit.jsp?id=<%= rs.getInt("id") %>">Edit</a>
                    <a href="delete.jsp?id=<%= rs.getInt("id") %>" onclick="return confirm('Are you sure you want to delete this player?')">Delete</a>
                </td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='5' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
                } finally {
                    if (rs != null) try { rs.close(); } catch(Exception e) {}
                    if (stmt != null) try { stmt.close(); } catch(Exception e) {}
                    if (conn != null) try { conn.close(); } catch(Exception e) {}
                }
            %>
        </table>
    </div>
</body>
</html>
