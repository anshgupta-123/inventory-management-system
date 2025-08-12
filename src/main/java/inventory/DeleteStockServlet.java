package inventory;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class DeleteStockServlet extends HttpServlet {
	@Override
	 protected void doGet(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {

	        int stockId = Integer.parseInt(request.getParameter("id"));

	        try {
	            Connection con = DBConnection.getConnection();

	            PreparedStatement ps = con.prepareStatement("DELETE FROM stock WHERE id = ?");
	            ps.setInt(1, stockId);

	            int rows = ps.executeUpdate();
	            con.close();

	            response.sendRedirect("viewStock.jsp"); // Refresh list after delete
	        } catch (Exception e) {
	            response.getWriter().println("Error deleting stock: " + e.getMessage());
	        }
	    }
}
