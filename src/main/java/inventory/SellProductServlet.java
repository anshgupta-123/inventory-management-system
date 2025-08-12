package inventory;

import java.io.*;
import java.sql.Connection;
import java.util.Date;
import javax.servlet.*;
import javax.servlet.http.*;
//import inventory.DBConnection; 

public class SellProductServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		String customerName = request.getParameter("customer_name");
		int productId = Integer.parseInt(request.getParameter("product_id"));
		int quantity = Integer.parseInt(request.getParameter("quantity"));

		SellProduct sp = new SellProduct();
		sp.setCustomerName(customerName);
		sp.setProductId(productId);
		sp.setQuantity(quantity);
		sp.setSaleDate(new Date());

		PrintWriter out = response.getWriter();
		response.setContentType("text/html");

		Connection conn = null;
		try {
			conn = DBConnection.getConnection();

			SellProductDAO dao = new SellProductDAO(conn);
			boolean success = dao.saveSale(sp);

			if (success) {
				out.println("<h3 style='color:green;'>Product Sold Successfully!</h3>");
				out.println("<a href='sellproduct.jsp'>Sell More</a>");
			} else {
				out.println("<h3 style='color:red;'>Sale Failed: Insufficient Stock या Product नहीं मिला।</h3>");
				out.println("<a href='sellproduct.jsp'>Back to Sell Page</a>");
			}
		} catch (Exception e) {
			e.printStackTrace();
			out.println("<h3 style='color:red;'>अंतः: कुछ गड़बड़ी हुई: " + e.getMessage() + "</h3>");
			out.println("<a href='sellproduct.jsp'>Back to Sell Page</a>");
		} finally {
			if (conn != null) {
				try {
					conn.close();
				} catch (Exception ignore) {
				}
			}
		}
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		response.sendRedirect("sellproduct.jsp");
	}
}
