<%@ page import="javax.servlet.http.*, javax.servlet.*" %>
<%
    HttpSession mySession = request.getSession(false); 
    if (mySession == null || mySession.getAttribute("username") == null) {
        response.sendRedirect("login.html"); 
        return;
    }

    String username = (String) mySession.getAttribute("username");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <h2>Welcome, <%= username %>!</h2>
    <div class="dashboard-buttons">
        <a href="add_user.html">Add User</a> 
        <a href="add_product.html">Add Product</a> 
        <a href="view_users.jsp">View Users</a> 
        <a href="view_products.jsp">View Products</a> 
        <a href="sellproduct.jsp">Sell Product</a> 
        <a href="viewSell.jsp">View Sales</a> 
        <a href="viewStock.jsp">View Stock</a> 
        <a href="LogoutServlet">Logout</a>  
    </div>
</body>
</html>
