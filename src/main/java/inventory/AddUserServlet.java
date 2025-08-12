package inventory;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AddUserServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		String username = req.getParameter("username");
		String password = req.getParameter("password");
		
		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("insert into users(id, username, password) values (user_seq.nextval, ?, ?)");
			ps.setString(1, username);
			ps.setString(2, password);
			
			int i = ps.executeUpdate();
			
			if(i > 0) {
				res.sendRedirect("dashboard.jsp"); 
			} else {
				res.sendRedirect("add_user.html");
			}
			con.close();
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
}
