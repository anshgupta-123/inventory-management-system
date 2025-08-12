<!-- WebContent/bill.jsp -->
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Invoice</title>
    <style>
        body { font-family: Arial; width: 600px; margin: auto; border: 1px solid #ccc; padding: 20px; }
        h2 { text-align: center; }
        .info, .footer { margin-top: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        td, th { padding: 10px; border: 1px solid #ccc; text-align: left; }
        .center { text-align: center; }
        .print { margin-top: 20px; text-align: center; }
        .print button { padding: 10px 20px; font-size: 16px; }
    </style>
</head>
<body>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "ansh", "gupta");
        PreparedStatement ps = con.prepareStatement("SELECT * FROM sales WHERE id = ?");
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
%>

<h2>INVOICE</h2>
<div class="info">
    <strong>Customer Name:</strong> <%= rs.getString("customer_name") %><br>
    <strong>Date:</strong> <%= rs.getDate("sale_date") %>
</div>

<table>
    <tr>
        <th>Product</th>
        <th>Quantity</th>
        <th>Price (₹)</th>
        <th>Total (₹)</th>
    </tr>
    <tr>
        <td><%= rs.getString("product_id") %></td>
        <td><%= rs.getInt("quantity") %></td>
        <td><%= rs.getInt("total_price") / rs.getInt("quantity") %></td>
        <td><%= rs.getInt("total_price") %></td>
    </tr>
</table>

<div class="footer">
    <strong>Total Amount:</strong> ₹<%= rs.getInt("total_price") %>
</div>

<div class="print">
    <button onclick="window.print()">Print Bill</button>
</div>

<%
        } else {
            out.println("<h3>No bill found.</h3>");
        }
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e);
    }
%>

</body>
</html>
