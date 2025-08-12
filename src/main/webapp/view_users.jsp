<%@ page import="java.sql.*"%>
<html>
<head>
<title>View Users</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<h2>User List</h2>
	<table border="1">
		<tr>
			<th>ID</th>
			<th>Username</th>
			<th>Password</th>
			<th>Actions</th>
		</tr>
		<%
		try {
			Connection con = inventory.DBConnection.getConnection();
			Statement stmt = con.createStatement();
			ResultSet rs = stmt.executeQuery("SELECT * FROM users ORDER BY id");

			while (rs.next()) {
				int id = rs.getInt("id");
		%>
		<tr>
			<td><%=id%></td>
			<td><%=rs.getString("username")%></td>
			<td><%=rs.getString("password")%></td>
			<td><a href="edit_user.jsp?id=<%=id%>">Edit</a> | <a
				href="DeleteUserServlet?id=<%=id%>">Delete</a></td>
		</tr>
		<%
		}
		con.close();
		} catch (Exception e) {
		out.println(e);
		}
		%>
	</table>
	<div class="back-dashboard">
		<a href="dashboard.jsp">Back to Dashboard</a>
	</div>

</body>
</html>
