package inventory;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class LoginServlet extends HttpServlet {
	@Override
	public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		
		String username = req.getParameter("username");
		String Password = req.getParameter("password");

		try {
			Connection conn = DBConnection.getConnection();
			PreparedStatement ps = conn.prepareStatement("select * from users where username = ? and password=?");
			ps.setString(1, username);
			ps.setString(2, Password);

			ResultSet rs = ps.executeQuery();
			
			if (rs.next()) {
				
				HttpSession oldsession = req.getSession(false); 
				if(oldsession != null) {
					oldsession.invalidate();  
				}
				
				HttpSession session = req.getSession(true);
				session.setAttribute("username", username);
				session.setAttribute("password", Password);  
				
				res.sendRedirect("dashboard.jsp"); 
			} else {
				res.sendRedirect("login.html?error=Invalid username or password");
			}
			conn.close();
			
		} catch (Exception e) {
			e.printStackTrace();
			res.sendRedirect("login.html?error=Something went wrong");
		}
	}
}
