<!-- WebContent/viewsell.jsp -->
<%@ page import="java.sql.*, java.util.*"%>
<%@ page contentType="text/html;charset=UTF-8"%>
<html>
<head>
<title>View Sales</title>
<link rel="stylesheet" href="css/style.css">
<style>
body {
	font-family: Arial;
	padding: 20px;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 20px;
}

th, td {
	border: 1px solid #ccc;
	padding: 10px;
	text-align: center;
}

th {
	background-color: #f2f2f2;
}

a.button {
	background-color: #4CAF50;
	color: white;
	padding: 5px 10px;
	text-decoration: none;
	border-radius: 4px;
}
</style>
</head>
<body>
	<h2>All Sales Records</h2>
	<table>
		<tr>
			<th>ID</th>
			<th>Customer Name</th>
			<th>Product</th>
			<th>Quantity</th>
			<th>Total Price</th>
			<th>Date</th>
			<th>Bill</th>
		</tr>

		<%
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "ansh", "gupta");
			Statement st = con.createStatement();
			ResultSet rs = st.executeQuery("SELECT * FROM sales ORDER BY id DESC");
			while (rs.next()) {
		%>
		<tr>
			<td><%=rs.getInt("id")%></td>
			<td><%=rs.getString("customer_name")%></td>
			<td><%=rs.getString("product_id")%></td>
			<td><%=rs.getInt("quantity")%></td>
			<td><%=rs.getInt("total_price")%></td>
			<td><%=rs.getDate("sale_date")%></td>
			<td><a class="button" href="bill.jsp?id=<%=rs.getInt("id")%>">View
					Bill</a></td>
		</tr>
		<%
		}
		con.close();
		} catch (Exception e) {
		out.println("Error: " + e);
		}
		%>
	</table>
	<div class="back-dashboard">
		<a href="dashboard.jsp">Back to Dashboard</a>
	</div>

</body>
</html>
