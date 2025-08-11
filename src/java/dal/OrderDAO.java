/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.Customer;
import model.Order;
import model.Product;

/**
 * Quoc
 *
 * @author Computer
 */
public class OrderDAO extends DBContext {

    public OrderDAO() {
        super();
    }
    CustomerDAO customerDAO = new CustomerDAO();

    //Lấy hết Order
    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM [dbo].[Orders]";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int orderId = rs.getInt("OrderID");
                Customer customer = customerDAO.getCustomersByID(rs.getInt("CustomerID"));
                String deliveryAddr = rs.getString("DeliveryAddress");
                String pay = rs.getString("PaymentForm");
                Date orderDate = rs.getDate("OrderDate");
                Date deliveryDate = rs.getDate("DeliveryDate");
                String status = rs.getString("Status");

                Order order = new Order(orderId, customer, deliveryAddr, pay, orderDate, deliveryDate, status);
                list.add(order);
            }

        } catch (SQLException ex) {
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }
    
    //
    public List<Order> getAllOrdersCusByID(int cusID) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM [dbo].[Orders] where CustomerID = ?";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, cusID);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int orderId = rs.getInt("OrderID");
                Customer customer = customerDAO.getCustomersByID(rs.getInt("CustomerID"));
                String deliveryAddr = rs.getString("DeliveryAddress");
                String pay = rs.getString("PaymentForm");
                Date orderDate = rs.getDate("OrderDate");
                Date deliveryDate = rs.getDate("DeliveryDate");
                String status = rs.getString("Status");

                Order order = new Order(orderId, customer, deliveryAddr, pay, orderDate, deliveryDate, status);
                list.add(order);
            }

        } catch (SQLException ex) {
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }

    // Hàm getByID
    public Order getOrderByID(int id) {
        Order order = null;
        String sql = "SELECT *  FROM [dbo].[Orders] WHERE OrderID = " + id;

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            //ps.setInt(1, id);
            while (rs.next()) {
                CustomerDAO customerDao = new CustomerDAO();
                Customer customer = customerDao.getCustomersByID(rs.getInt("CustomerID"));

                order = new Order(rs.getInt("OrderID"), customer, rs.getString("DeliveryAddress"), rs.getString("PaymentForm"),
                        rs.getDate("OrderDate"), rs.getDate("DeliveryDate"), rs.getString("Status"));

            }
        } catch (SQLException ex) {
            Logger.getLogger(OrderDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return order;
    }

    //hàm update status
    public int updateOrderStatus(Order order, String status) {
        int n = 0;
        String sql = "UPDATE [dbo].[Orders]\n"
                + "   SET [Status] = ?\n"
                + " WHERE OrderID = ?";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, status);           // Sử dụng tham số status truyền vào
            ps.setInt(2, order.getOrderID());  // Lấy OrderID từ đối tượng Order
            n = ps.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(OrderHaveTotalDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
    
//    // Thêm một đơn hàng mới
//    public boolean insertOrder(Order order) {
//        String sql = "INSERT INTO orders (customer_id, order_date) VALUES (?, ?)";
//
//        try (PreparedStatement ps = connection.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
//            ps.setInt(1, order.getCustomer().getCustomerID());
//            ps.setDate(2, new java.sql.Date(order.getOrderDate().getTime()));
//            
//            int affectedRows = ps.executeUpdate();
//            if (affectedRows > 0) {
//                ResultSet rs = ps.getGeneratedKeys();
//                if (rs.next()) {
//                    order.setOrderID(rs.getInt(1)); // Lấy ID tự tăng
//                }
//                return true;
//            }
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//        return false;
//    }

    //Hàm add 
    public int addOrder(Order order) {
        int n = 0;
        String sql = "INSERT INTO [dbo].[Orders]\n"
                + "           ([CustomerID]\n"
                + "           ,[DeliveryAddress]\n"
                + "           ,[PaymentForm]\n"
                + "           ,[OrderDate]\n"
                + "           ,[DeliveryDate]\n"
                + "           ,[Status])\n"
                + "     VALUES\n"
                + "           (?,?,?,?,?,?)";
        CustomerDAO customerDao = new CustomerDAO();
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, order.getCustomer().getCustomerID());
            ps.setString(2, order.getDeliveryAddress());
            ps.setString(3, order.getPaymentForm());
            ps.setDate(4, (java.sql.Date) order.getOrderDate());
            ps.setDate(5, (java.sql.Date) order.getDeliveryDate());
            ps.setString(6, order.getStatus());
            n = ps.executeUpdate();

        } catch (SQLException ex) {
            Logger.getLogger(OrderDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    //Hàm lấy productID
   public List<Product> getProductDetailsByOrderID(int orderID) {
        List<Product> productDetails = new ArrayList<>();
        String sql = "SELECT od.ProductID, od.Quantity " +
                    "FROM [dbo].[Orders] o " +
                    "JOIN [dbo].[OrderDetails] od ON o.OrderID = od.OrderID " +
                    "WHERE o.OrderID = ?";
        
        try {
            PreparedStatement pre = connection.prepareStatement(sql);
            pre.setInt(1, orderID);
            ResultSet rs = pre.executeQuery();
            
            while (rs.next()) {
                Product pq = new Product();
                pq.setProductID(rs.getInt("ProductID"));
                pq.setQuantity(rs.getInt("Quantity"));
                productDetails.add(pq);
            }
            
            rs.close();
            pre.close();
            
        } catch (SQLException ex) {
            Logger.getLogger(OrderDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        return productDetails;
    }

    
    

    public static void main(String[] args) {
        OrderDAO oD = new OrderDAO();
        List<Product> list = oD.getProductDetailsByOrderID(30);
        System.out.println(list);
    }
}
