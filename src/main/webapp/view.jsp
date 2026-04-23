<%@ include file="db.jsp" %>
<h2>Players List</h2>

<table border="1">
<tr>
<th>ID</th><th>Name</th><th>Team</th><th>Base</th><th>Sold</th><th>Action</th>
</tr>

<%
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM players");

while(rs.next()){
%>
<tr>
<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("name")%></td>
<td><%=rs.getString("team")%></td>
<td><%=rs.getDouble("base_price")%></td>
<td><%=rs.getDouble("sold_price")%></td>

<td>
<a href="edit.jsp?id=<%=rs.getInt("id")%>">Edit</a>
<a href="delete.jsp?id=<%=rs.getInt("id")%>">Delete</a>
</td>
</tr>
<% } %>
</table>

<a href="index.jsp">Back</a>
