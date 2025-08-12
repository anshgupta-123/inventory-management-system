package inventory;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class UpdateProductServlet extends HttpServlet {
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		int id = Integer.parseInt(req.getParameter("id"));
		String name = req.getParameter("name");
		float price = Float.parseFloat(req.getParameter("price"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));

		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("UPDATE products SET pname = ?, price = ?, quantity = ? WHERE id = ?");
			ps.setString(1, name);
			ps.setFloat(2, price); 
			ps.setInt(3, quantity);
			ps.setInt(4, id);

			ps.executeUpdate();
			con.close();

			res.sendRedirect("view_products.jsp");

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
