package inventory;  

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AddStockFormServlet extends HttpServlet { 
	@Override
	public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		res.setContentType("text/html");
		PrintWriter out = res.getWriter();

		try {
			Connection con = DBConnection.getConnection();

			Statement stmt = con.createStatement();
			ResultSet rs = stmt.executeQuery("SELECT id, pname FROM products");

			out.println("<!DOCTYPE html>");
			out.println("<html>");
			out.println("<head>");
			out.println("<title>Add Stock</title>");
			out.println("<link rel='stylesheet' href='css/style.css'>");
			out.println("</head>");
			out.println("<body>");
			out.println("<h2>Add Stock</h2>");
			out.println("<form action='addStock' method='post'>");

			out.println("<label>Select Product:</label>");
			out.println("<select name='productId' required>");

			while (rs.next()) {
				int id = rs.getInt("id"); 
				String name = rs.getString("pname");
				out.println("<option value='" + id + "'>" + name + "</option>");
			}

			out.println("</select><br><br>");

			out.println("<label>Quantity:</label>");
			out.println("<input type='number' name='quantity' required><br><br>");
			out.println("<input type='submit' value='Add Stock'>");
			out.println("</form>");
			out.println("</body></html>");

			con.close();
		} catch (Exception e) {
			out.println("<p>Error: " + e.getMessage() + "</p>");
		}
	}
}
