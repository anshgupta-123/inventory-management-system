<!-- WebContent/sellproduct.jsp -->
<%@ page import="java.sql.*, java.util.*"%>
<%@ page import="inventory.DBConnection"%>

<!DOCTYPE html>
<html>
<head>
<title>Sell Product</title>
<link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
	<div class="container">
		<h2>Sell Product</h2>
		<form action="SellProductServlet" method="post">
			<label>Customer Name:</label> <input type="text" name="customer_name"
				required> <label>Select Product:</label> <select
				name="product_id" required>
				<%
				Connection conn = null;
				PreparedStatement ps = null;
				ResultSet rs = null;
				try {
					conn = DBConnection.getConnection();
					ps = conn.prepareStatement("SELECT id, pname FROM products");
					rs = ps.executeQuery();
					while (rs.next()) {
				%>
				<option value="<%=rs.getInt("id")%>"><%=rs.getString("pname")%></option>
				<%
				}
				} catch (Exception e) {
				out.println("<option value=\"\">Error Loading Products</option>");
				e.printStackTrace();
				} finally {
				if (rs != null)
				try {
					rs.close();
				} catch (SQLException ignore) {
				}
				if (ps != null)
				try {
					ps.close();
				} catch (SQLException ignore) {
				}
				if (conn != null)
				try {
					conn.close();
				} catch (SQLException ignore) {
				}
				}
				%>
			</select> <label>Quantity:</label> <input type="number" name="quantity"
				min="1" required> <input type="submit" value="Sell Product">
		</form>

		<div class="back-dashboard">
			<a href="dashboard.jsp">Back to Dashboard</a>
		</div>

	</div>
</body>
</html>
