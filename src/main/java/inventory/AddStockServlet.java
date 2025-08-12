package inventory;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AddStockServlet extends HttpServlet {
	@Override
	public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		int productId = Integer.parseInt(req.getParameter("productId"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));

		Connection conn;
		try {
			conn = DBConnection.getConnection();
			PreparedStatement ps = conn.prepareStatement(
					"insert into stock(id, product_id, quantity, last_updated) values (stock_seq.nextval, ?, ?, sysdate)");
			ps.setInt(1, productId);
			ps.setInt(2, quantity);
			ps.executeUpdate();
			res.sendRedirect("viewStock.jsp");

		} catch (Exception e) {
			e.printStackTrace();
			res.getWriter().println("Error: " + e.getMessage());
		}
	}
}
