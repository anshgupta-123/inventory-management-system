<%@ page import="java.sql.*"%>
<html>
<head>
<title>Product List</title>
<link rel="stylesheet" href="css/style.css">
<style>
.active {
	color: green;
	font-weight: bold;
}

.inactive {
	color: red;
	font-weight: bold;
}
</style>
</head>
<body>
	<h2>Product List</h2>
	<table>
		<tr>
			<th>ID</th>
			<th>Name</th>
			<th>Price</th>
			<th>Quantity</th>
			<th>Stock Available</th>
			<th>Status</th>
			<th>Actions</th>
		</tr>

		<%
		try {
			Connection con = inventory.DBConnection.getConnection();
			String sql = "SELECT p.id, p.pname, p.price, p.quantity, " + "NVL(s.quantity, 0) AS stock_qty "
			+ "FROM products p LEFT JOIN stock s ON p.id = s.product_id ORDER BY p.id ";
			PreparedStatement ps = con.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				int id = rs.getInt("id"); 
				String name = rs.getString("pname");
				float price = rs.getFloat("price");
				int quantity = rs.getInt("quantity");
				int stockQty = rs.getInt("stock_qty");
				String status = (stockQty > 0) ? "Active" : "Inactive";
		%>
		<tr>
			<td><%=id%></td>
			<td><%=name%></td>
			<td><%=price%></td>
			<td><%=quantity%></td>
			<td><%=stockQty%></td>
			<td class="<%=(stockQty > 0) ? "active" : "inactive"%>"><%=status%></td>
			<td><a href="edit_product.jsp?id=<%=id%>">Edit</a> | <a
				href="DeleteProductServlet?id=<%=id%>">Delete</a></td>
		</tr>
		<%
		}
		con.close();
		} catch (Exception e) {
		out.println("Error: " + e.getMessage());
		}
		%>
	</table>

	<div class="back-dashboard">
		<a href="dashboard.jsp">Back to Dashboard</a>
	</div>

</body>
</html>
