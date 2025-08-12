<%@ page import="java.sql.*"%>
<%@ page import="inventory.DBConnection"%>
<html>
<head>
<title>Edit Stock</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<%
	int id = Integer.parseInt(request.getParameter("id"));
	Connection con = DBConnection.getConnection();
	PreparedStatement ps = con.prepareStatement("SELECT * FROM STOCK WHERE ID = ?");
	ps.setInt(1, id);
	ResultSet rs = ps.executeQuery();
	rs.next();
	%>
	<h2>Edit Stock</h2>
	<form action="editStock" method="post">
		<input type="hidden" name="id" value="<%=id%>"> <label>Quantity:</label>
		<input type="number" name="quantity"
			value="<%=rs.getInt("QUANTITY")%>" required><br>
		<br> <input type="submit" value="Update">
	</form>

	<div class="back-dashboard">
		<a href="dashboard.jsp">Back to Dashboard</a>
	</div>

</body>
</html>
