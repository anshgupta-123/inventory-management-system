<%@ page import="java.sql.*, java.util.*"%>
<%@ page import="inventory.DBConnection"%>
<html>
<head>
<title>View Stock</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<h2>All Stock Entries</h2>
	<table border="1">
		<tr>
			<th>Stock ID</th>
			<th>Product ID</th>
			<th>Quantity</th>
			<th>Last Updated</th>
			<th>Actions</th>
		</tr>
		<%
		Connection con = DBConnection.getConnection();
		Statement stmt = con.createStatement();
		ResultSet rs = stmt.executeQuery("SELECT * FROM STOCK");

		while (rs.next()) {
		%>
		<tr>
			<td><%=rs.getInt("ID")%></td>
			<td><%=rs.getInt("PRODUCT_ID")%></td>
			<td><%=rs.getInt("QUANTITY")%></td>
			<td><%=rs.getDate("LAST_UPDATED")%></td>
			<td><a href="editStock.jsp?id=<%=rs.getInt("ID")%>">Edit</a> | <a
				href="deleteStock?id=<%=rs.getInt("ID")%>"
				onclick="return confirm('Are you sure?')">Delete</a></td>
		</tr>
		<%
		}
		%>
	</table>

	<div class="back-dashboard">
		<a href="dashboard.jsp">Back to Dashboard</a> 
	</div>

</body>
</html>
