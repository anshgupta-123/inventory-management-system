package inventory;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class AddProductServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        float price = Float.parseFloat(req.getParameter("price"));
        int quantity = Integer.parseInt(req.getParameter("quantity"));

        try {
            Connection con = DBConnection.getConnection();

            // Step 1: Insert into products and get generated ID
            CallableStatement cs = con.prepareCall(
                "BEGIN INSERT INTO products (id, pname, price, quantity, stock) " +
                "VALUES (products_seq.NEXTVAL, ?, ?, ?, ?) RETURNING id INTO ?; END;"
            );
            cs.setString(1, name);
            cs.setString(2, String.valueOf(price));  // since price is VARCHAR2(20)
            cs.setInt(3, quantity);
            cs.setInt(4, quantity); // also set initial stock in products table
            cs.registerOutParameter(5, Types.INTEGER);
            cs.execute();

            int productId = cs.getInt(5);

            // Step 2: Insert into stock table
            PreparedStatement psStock = con.prepareStatement(
                "INSERT INTO stock (id, product_id, quantity, last_updated) VALUES (stock_seq.NEXTVAL, ?, ?, SYSDATE)"
            );
            psStock.setInt(1, productId);
            psStock.setInt(2, quantity);
            psStock.executeUpdate();

            con.close();
            res.sendRedirect("view_products.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("Product Add Failed: " + e.getMessage());
        }
    }
}
