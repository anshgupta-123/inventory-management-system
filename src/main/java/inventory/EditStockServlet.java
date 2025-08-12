package inventory;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class EditStockServlet extends HttpServlet {
	@Override
	public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		int id = Integer.parseInt(req.getParameter("id"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));

		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement ps = con
					.prepareStatement("Update stock set quantity =? , last_updated = sysdate where id = ?");

			ps.setInt(1, quantity);
			ps.setInt(2, id);

			ps.executeUpdate();
			res.sendRedirect("viewStock.jsp");
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
