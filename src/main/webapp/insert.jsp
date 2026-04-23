<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp?error=2");
        return;
    }
%>
<%
    String name = request.getParameter("name");
    String role = request.getParameter("role");
    String basePriceStr = request.getParameter("base_price");

    PreparedStatement pstmt = null;
    try {
        <%@ include file="db.jsp" %>
        if (conn != null) {
        
        String sql = "INSERT INTO players (name, role, base_price) VALUES (?, ?, ?)";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, name);
        pstmt.setString(2, role);
        pstmt.setDouble(3, Double.parseDouble(basePriceStr));
        pstmt.executeUpdate();
        
        response.sendRedirect("index.jsp");
        }
    } catch (Exception e) {
        out.println("<h3>Error adding player: " + e.getMessage() + "</h3>");
        out.println("<a href='index.jsp'>Go Back</a>");
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
        if (conn != null) try { conn.close(); } catch(Exception e) {}
    }
%>
