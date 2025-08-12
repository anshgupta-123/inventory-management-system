<%@ page import="java.sql.*"%>
<%
int id = Integer.parseInt(request.getParameter("id"));
String name = "";
float price = 0;
int quantity = 0;

try {
	Connection con = inventory.DBConnection.getConnection();
	PreparedStatement ps = con.prepareStatement("SELECT * FROM products WHERE id = ?");
	ps.setInt(1, id);
	ResultSet rs = ps.executeQuery();

	if (rs.next()) {
		name = rs.getString("name");
		price = rs.getFloat("price");
		quantity = rs.getInt("quantity");
	}
	con.close();
} catch (Exception e) {
	out.println(e);
}
%>
<html>
<head>
<title>Edit Product</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<h2>Edit Product</h2>
	<form action="UpdateProductServlet" method="post">
		<input type="hidden" name="id" value="<%=id%>" /> Product Name: <input
			type="text" name="name" value="<%=name%>" required><br>
		<br> Price: <input type="number" step="0.01" name="price"
			value="<%=price%>" required><br> <br> Quantity: <input
			type="number" name="quantity" value="<%=quantity%>" required><br>
		<br> <input type="submit" value="Update Product">
	</form>
	<div class="back-dashboard">
		<a href="dashboard.jsp">Back to Dashboard</a>
	</div>

</body>
</html>
