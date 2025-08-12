package inventory;

import java.sql.*;
import inventory.*;

public class SellProductDAO {
    private Connection conn;

    public SellProductDAO(Connection conn) {
        this.conn = conn;
    }

    public boolean saveSale(SellProduct sale) {
        try {
            // 1. Get product price
            PreparedStatement psPrice = conn.prepareStatement("SELECT price FROM products WHERE id = ?");
            psPrice.setInt(1, sale.getProductId());
            ResultSet rsPrice = psPrice.executeQuery();

            float price = 0;
            if (rsPrice.next()) {
                price = Float.parseFloat(rsPrice.getString("price"));
            } else {
                return false;
            }

            float totalPrice = price * sale.getQuantity();

            // 2. Check stock
            PreparedStatement psCheck = conn.prepareStatement("SELECT quantity FROM stock WHERE product_id = ?");
            psCheck.setInt(1, sale.getProductId());
            ResultSet rs = psCheck.executeQuery();

            if (rs.next() && rs.getInt(1) >= sale.getQuantity()) {

                // 3. Insert into sales
                PreparedStatement psSale = conn.prepareStatement(
                    "INSERT INTO sales (id, customer_name, product_id, quantity, total_price, sale_date) " +
                    "VALUES (sales_seq.NEXTVAL, ?, ?, ?, ?, ?)"
                );
                psSale.setString(1, sale.getCustomerName());
                psSale.setInt(2, sale.getProductId());
                psSale.setInt(3, sale.getQuantity());
                psSale.setFloat(4, totalPrice);
                psSale.setDate(5, new java.sql.Date(sale.getSaleDate().getTime()));
                psSale.executeUpdate();

                // 4. Update stock
                PreparedStatement psUpdate = conn.prepareStatement(
                    "UPDATE stock SET quantity = quantity - ?, last_updated = SYSDATE WHERE product_id = ?"
                );
                psUpdate.setInt(1, sale.getQuantity());
                psUpdate.setInt(2, sale.getProductId());
                psUpdate.executeUpdate();

                // 5. Update stock column in products table also
                PreparedStatement psProd = conn.prepareStatement(
                    "UPDATE products SET stock = stock - ? WHERE id = ?"
                );
                psProd.setInt(1, sale.getQuantity());
                psProd.setInt(2, sale.getProductId());
                psProd.executeUpdate();

                return true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}
