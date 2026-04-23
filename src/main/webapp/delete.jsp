<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp?error=2");
        return;
    }
%>
<%
    String id = request.getParameter("id");

    String dbUrl = "jdbc:mysql://localhost:3306/ipl";
    String dbUser = "root";
    String dbPwd = ""; // Update password

    Connection conn = null;
    PreparedStatement pstmt = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbUrl, dbUser, dbPwd);
        
        String sql = "DELETE FROM players WHERE id=?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setInt(1, Integer.parseInt(id));
        pstmt.executeUpdate();
        
        response.sendRedirect("index.jsp");
    } catch (Exception e) {
        out.println("<h3>Error deleting player: " + e.getMessage() + "</h3>");
        out.println("<a href='index.jsp'>Go Back</a>");
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
        if (conn != null) try { conn.close(); } catch(Exception e) {}
    }
%>
