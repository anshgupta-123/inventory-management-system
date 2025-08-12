<%@ page import="java.sql.*"%>
<%
int id = Integer.parseInt(request.getParameter("id"));
String username = "";
String password = "";

try {
	Connection con = inventory.DBConnection.getConnection();
	PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE id = ?");
	ps.setInt(1, id);
	ResultSet rs = ps.executeQuery();

	if (rs.next()) {
		username = rs.getString("username");
		password = rs.getString("password");
	}
	con.close();
} catch (Exception e) {
	out.println(e);
}
%>
<html>
<head>
<title>Edit User</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<h2>Edit User</h2>
	<form action="UpdateUserServlet" method="post">
		<input type="hidden" name="id" value="<%=id%>" /> Username: <input
			type="text" name="username" value="<%=username%>" required><br>
		<br> Password: <input type="password" name="password"
			value="<%=password%>" required><br> <br> <input
			type="submit" value="Update User">
	</form>
	<div class="back-dashboard">
		<a href="dashboard.jsp">Back to Dashboard</a>
	</div>

</body>
</html>
