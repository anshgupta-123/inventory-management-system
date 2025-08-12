package inventory;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class UpdateUserServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE users SET username = ?, password = ? WHERE id = ?");
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setInt(3, id);

            ps.executeUpdate();

            con.close();
            res.sendRedirect("view_users.jsp");

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}
